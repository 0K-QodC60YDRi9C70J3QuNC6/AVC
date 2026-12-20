#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
ulimit -c 0
mkdir -p build/tools results asm
export LC_ALL=C TMPDIR="$PWD/build" CPU="${CPU:-2}"
# On Ubuntu 26.04 use a private copy of missing tools, not a system installation.
export PATH="$PWD/build/tools/usr/lib/llvm-21/bin:$PWD/build/tools/usr/bin:$PATH"
export LD_LIBRARY_PATH="$PWD/build/tools/usr/lib/x86_64-linux-gnu${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
packages=()
if ! command -v clang >/dev/null || ! command -v clang++ >/dev/null; then
    packages+=(clang-21 libclang-common-21-dev libclang-rt-21-dev libclang-cpp21 libllvm21)
fi
if ! command -v llvm-symbolizer >/dev/null; then packages+=(llvm-21); fi
if ! command -v valgrind >/dev/null; then packages+=(valgrind); fi
if ((${#packages[@]})); then
    (cd build/tools && apt-get download "${packages[@]}" &&
        for package in ./*.deb; do dpkg-deb -x "$package" .; done)
fi
if [[ -x build/tools/usr/bin/valgrind ]]; then
    export VALGRIND_LIB="$PWD/build/tools/usr/libexec/valgrind"
fi
export ASAN_SYMBOLIZER_PATH=$(command -v llvm-symbolizer)
export MSAN_SYMBOLIZER_PATH=$ASAN_SYMBOLIZER_PATH TSAN_SYMBOLIZER_PATH=$ASAN_SYMBOLIZER_PATH
export UBSAN_OPTIONS=print_stacktrace=1
export DEBUGINFOD_URLS=''
for tool in gcc g++ clang clang++ valgrind llvm-symbolizer; do "$tool" --version | sed -n '1p'; done
if [[ ${1:-} = tools ]]; then exit; fi
python3 experiments.py "$@"
if [[ $# = 0 || $1 = timing ]]; then
    if python3 -c 'import matplotlib' 2>/dev/null; then
        MPLCONFIGDIR="$PWD/build/mpl" python3 plot.py
    else
        if ! docker image inspect avc7-plots >/dev/null 2>&1; then
            docker build -t avc7-plots - <<'DOCKER'
FROM debian:bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends python3-matplotlib fonts-dejavu-core
WORKDIR /work
DOCKER
        fi
        docker run --rm --network=none -u "$(id -u):$(id -g)" -e MPLCONFIGDIR=/tmp/mpl -w /work \
            -v "$PWD/plot.py:/work/plot.py:ro" -v "$PWD/results:/work/results" avc7-plots python3 plot.py
    fi
fi
