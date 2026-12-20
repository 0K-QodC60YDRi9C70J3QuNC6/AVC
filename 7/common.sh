set -euo pipefail
cd "$(dirname "$0")"
export LC_ALL=C CPU=${CPU:-2} TMPDIR="$PWD/build"
mkdir -p build results plots asm
flags=(-std=c++20 -O2 -fno-tree-vectorize -g0)
if ! command -v valgrind >/dev/null || [[ ! -f /usr/include/valgrind/cachegrind.h ]]; then
    if [[ ! -x build/tools/usr/bin/valgrind ]]; then
        mkdir -p build/tools
        (cd build/tools && apt-get download valgrind && dpkg-deb -x ./valgrind_*.deb .)
    fi
    export PATH="$PWD/build/tools/usr/bin:$PATH" VALGRIND_LIB="$PWD/build/tools/usr/libexec/valgrind"
    flags+=(-Ibuild/tools/usr/include)
fi
