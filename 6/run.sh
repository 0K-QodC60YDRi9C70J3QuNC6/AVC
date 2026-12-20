#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
export LC_ALL=C
cpu=${CPU:-2}
n=1000000
mkdir -p build results
export TMPDIR="$PWD/build"

# Use the system tool when possible. On this Ubuntu VM libLLVM 21 is already installed.
mca=${MCA:-}
if [[ -z $mca ]]; then
    for tool in llvm-mca llvm-mca-22 llvm-mca-21 build/llvm-mca; do
        if command -v "$tool" >/dev/null; then mca=$tool; break; fi
    done
fi
if [[ -z $mca ]]; then
    (cd build && apt-get download llvm-21 && dpkg-deb --fsys-tarfile ./llvm-21_*.deb |
        tar -xf - --strip-components=5 ./usr/lib/llvm-21/bin/llvm-mca)
    mca=build/llvm-mca
fi
{
    uname -srm
    lscpu | sed -n '/^Model name:/p; /^Hypervisor vendor:/p; /^CPU(s):/p'
    gcc -dumpfullversion
    perf --version
    "$mca" --version | head -n 4
    echo "cpu=$cpu n=$n repeats=5"
} > results/system.txt

gcc -O2 -S asm_bench.c -o results/asm_bench.s
gcc results/asm_bench.s -o build/asm_bench
for mode in 1 2; do
    # PERFMON permits the event request, but the VM may not expose a PMU.
    if docker image inspect 4-benchmark:latest >/dev/null 2>&1; then
        runner=(docker run --rm --network=none --cap-drop ALL --cap-add PERFMON
                -v /usr:/usr:ro -v "$PWD/build/asm_bench:/work/asm_bench:ro" -w /work
                -e LC_ALL=C 4-benchmark:latest)
        exe=./asm_bench
    else
        runner=()
        exe=./build/asm_bench
    fi
    status=0
    "${runner[@]}" taskset -c "$cpu" perf stat -r 5 -e cycles "$exe" "$n" "$mode" \
        > "results/perf-$mode.txt" 2>&1 || status=$?
    printf 'perf mode %d: exit %d, see results/perf-%d.txt\n' "$mode" "$status" "$mode"
done

# Alternate modes to reduce the effect of clock drift. The warmup is not counted.
bench() { taskset -c "$cpu" ./build/asm_bench "$n" "$1"; }
bench 1 >/dev/null
bench 2 >/dev/null
{
    echo 'mode,n,tsc_ticks,ticks_per_imul,checksum'
    for i in 1 2 3 4 5; do
        if ((i % 2)); then bench 1; bench 2; else bench 2; bench 1; fi
    done
} > results/imul.csv

# The VM exposes AVX2 and FMA but not AVX512. Keep the course build separate.
for target in generic znver5; do
    flags=(-O2 -fno-tree-vectorize)
    if [[ $target = znver5 ]]; then flags+=(-march=znver5 -mno-avx512f); fi
    echo 'N,function,ns1_per_el,ns2_per_el,ns3_per_el,ns4_per_el,ns5_per_el,median_ns_per_el' > "results/$target.csv"
    for size in 8192 1000000; do
        asm="results/ilp-$target-$size.s"
        gcc "${flags[@]}" -DN="$size" -S ilp.c -o "$asm"
        gcc "$asm" -lm -o "build/ilp-$target-$size"
        taskset -c "$cpu" "build/ilp-$target-$size" >> "results/$target.csv" 2> "results/check-$target-$size.txt"
    done
done

# Analyze just the first back edge in each sum, not setup, tail or other functions.
python3 - "$mca" <<'PY'
from pathlib import Path
from statistics import median
import csv, re, subprocess, sys

out = Path('results')
with (out / 'imul.csv').open() as f:
    measurements = list(csv.DictReader(f))
lat, tp = [median(float(row['ticks_per_imul']) for row in measurements if row['mode'] == mode)
           for mode in ('lat', 'tp')]
print(f'L={lat:.6f} r={tp:.6f} ticks/imul; L/r={lat/tp:.3f}')
with (out / 'znver5.csv').open() as f:
    times = {(int(row['N']), row['function']): float(row['median_ns_per_el'])
             for row in csv.DictReader(f)}

with (out / 'model.csv').open('w', newline='') as f:
    writer = csv.writer(f)
    writer.writerow(['function', 'elements_per_loop', 'cycles_100_loops', 'cycles_per_el',
                     'model_speedup', 'measured_speedup_8192', 'measured_speedup_1000000'])
    assembly = (out / 'ilp-znver5-8192.s').read_text()
    for k in (1, 2, 4, 8):
        name = 'sum_k' + str(k)
        fn = assembly.split('\n' + name + ':', 1)[1].split('.size', 1)[0]
        match = re.search(r'^(\.L\d+):\n(?:\t[^\n]*\n)*?\tjne\s+\1\s*$', fn, re.M)
        if not match:
            raise SystemExit(f'Cannot identify the inner loop of {name}')
        loop = match.group().strip() + '\n'
        count = loop.count('vaddss')
        if not count or count % k:
            raise SystemExit('Check the accumulator count in ' + name)
        (out / (name + '.s')).write_text(loop)
        model = subprocess.check_output([sys.argv[1], '-mcpu=znver5', '-iterations=100'],
                                        input=loop, text=True)
        (out / (name + '-mca.txt')).write_text(model)
        cycles = int(re.search(r'Total Cycles:\s+(\d+)', model)[1])
        cost = cycles / (100 * count)
        if k == 1:
            base = cost
        measured = [times[n, 'sum_k1'] / times[n, name] for n in (8192, 1000000)]
        row = [name, count, cycles, cost, round(base / cost, 4), *(round(x, 4) for x in measured)]
        writer.writerow(row)
        print(*row)
PY
