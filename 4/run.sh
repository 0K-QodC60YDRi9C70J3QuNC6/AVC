#!/bin/sh
set -eu

g++ -std=c++17 -O2 print_float.cpp -o /tmp/print_float
g++ -std=c++17 -O2 sums.cpp -o /tmp/sums
g++ -std=c++17 -O2 subnormal.cpp -o /tmp/subnormal

for build in O2 O2-mfma; do
    set -- -std=c++17 -O2 -march=x86-64
    if [ "$build" = O2-mfma ]; then set -- "$@" -mfma; fi
    g++ "$@" -S -masm=intel fma_demo.cpp -o "fma-$build.s"
    g++ "$@" fma_demo.cpp -o "/tmp/fma-$build"
done

g++ -std=gnu++17 -O2 fp_examples.cpp -o /tmp/fp_examples
g++ -std=gnu++17 -O2 -S -masm=intel fp_examples.cpp -o fp_examples-x86-64.s
riscv64-linux-gnu-g++ -std=gnu++17 -O2 -march=rv64gc -S fp_examples.cpp -o fp_examples-riscv64gc.s

{
    echo '1. Float fields'
    /tmp/print_float
    echo '2. Harmonic sum'
    /tmp/sums
    echo '3. Multiplication timings'
    /tmp/subnormal
    echo '4. FMA: -O2'
    /tmp/fma-O2
    echo '4. FMA: -O2 -mfma'
    /tmp/fma-O2-mfma
    echo '5. fp_examples'
    /tmp/fp_examples
} > output.txt
cat output.txt
