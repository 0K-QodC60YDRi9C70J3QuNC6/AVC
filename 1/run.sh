#!/bin/sh
set -eu

g++ -std=c++17 -O2 -march=x86-64 -masm=intel -S matmul.cpp -o matmul_x86_O2.s
riscv64-linux-gnu-g++ -std=c++17 -O2 -march=rv64gc -S matmul.cpp -o matmul_rv64_O2.s
g++ -std=c++17 -O3 -march=native -masm=intel -S matmul.cpp -o matmul_x86_O3.s

g++ -std=c++17 -O2 -march=x86-64 -masm=intel -S strassen.cpp -o strassen_x86_O2.s
riscv64-linux-gnu-g++ -std=c++17 -O2 -march=rv64gc -S strassen.cpp -o strassen_rv64_O2.s

g++ -std=c++17 -O2 -march=x86-64 -masm=intel -S assembly_examples.cpp -o examples_x86_O2.s
riscv64-linux-gnu-g++ -std=c++17 -O2 -march=rv64gc -S assembly_examples.cpp -o examples_rv64_O2.s

python3 bench.py
python3 plot_python.py

for level in O0 O2 O3; do
    if [ "$level" = O3 ]; then
        g++ -std=c++17 -O3 -march=native matmul.cpp -o /tmp/matmul-O3
    else
        g++ -std=c++17 "-$level" matmul.cpp -o "/tmp/matmul-$level"
    fi

    "/tmp/matmul-$level" > "matmul-$level.csv"

    if [ "$level" = O2 ]; then
        python3 plot_matmul.py "matmul-$level.csv" matmul-orders.png
    else
        python3 plot_matmul.py "matmul-$level.csv" "matmul-orders-$level.png"
    fi
done

g++ -std=c++17 -O2 strassen.cpp -o /tmp/strassen
/tmp/strassen > strassen.csv
python3 plot_strassen.py
