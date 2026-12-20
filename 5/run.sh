#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export LC_ALL=C CPU="${CPU:-2}"
image=${PERF_IMAGE:-4-benchmark:latest}

system_info() {
    mkdir -p results plots
    {
        uname -srm
        lscpu
        free -b
        gcc --version
        perf --version
        lsb_release -ds
        taskset -pc $$
        sysctl kernel.perf_event_paranoid
    } > results/system.txt
}

profile() {
    local version=$1
    mkdir -p "results/$version"
    # Use the VM's own perf, libraries and objdump. Only the measured version is mounted.
    docker run --rm -i --network=none --cap-drop ALL --cap-add PERFMON \
        -v /usr:/usr:ro -v "$PWD/versions/$version:/work:ro" -w /work \
        -e LC_ALL=C -e CPU -e HOME=/tmp "$image" /bin/bash -se <<'PERF' | tar -xf - -C "results/$version"
set -o pipefail
mkdir /tmp/profile
out=/tmp/profile
cmd=(./heat --n 2048 --steps 200)
events=task-clock,cycles,instructions,branches,branch-misses,cache-references,cache-misses,page-faults
taskset -c "$CPU" perf stat -r 5 -e "$events" "${cmd[@]}" 2>&1 >/dev/null | tee "$out/stat.txt" >&2
taskset -c "$CPU" perf record -e cpu-clock:u -F 199 -g --call-graph dwarf \
    -o /tmp/perf.data "${cmd[@]}" 2>&1 >/dev/null | tee "$out/record.txt" >&2
perf report -i /tmp/perf.data --stdio --no-children -g none -s dso,symbol --percent-limit 0.1 \
    | tee "$out/functions.txt" >&2
perf report -i /tmp/perf.data --stdio --percent-limit 0.5 > "$out/report.txt"
perf annotate -i /tmp/perf.data --stdio step > "$out/step.txt"
gzip -c /tmp/perf.data > "$out/perf.data.gz"
tar -C "$out" -cf - .
PERF
}

if [[ ${1:-} = profile ]]; then
    profile "${2:?version}"
    exit
fi

# Each comparison gets its own series; no times are pooled across experiments.
experiment() {
    local a=$1 b=$2 count=$3
    python3 measure.py build "$b"
    python3 measure.py pair "$a" "$b" "$count"
    profile "$b"
}

if [[ ${1:-} = experiment ]]; then
    experiment "$2" "$3" "$4"
    exit
fi

if (( $# )); then
    echo 'Usage: bash run.sh [profile VERSION | experiment A B ROUNDS]' >&2
    exit 2
fi

# Everything is built from the six snapshots in versions/, never from files/.
system_info
python3 measure.py build original
experiment original baseline 10
experiment baseline rows 6
experiment rows alpha 6
experiment alpha stats 8
experiment stats swap 10
python3 measure.py pair baseline swap 10
python3 plot.py
