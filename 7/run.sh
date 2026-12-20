#!/bin/bash
source "$(dirname "$0")/common.sh"
for v in branches search; do
    g++ "${flags[@]}" -S "$v.cpp" -o "build/$v.s"
    g++ "build/$v.s" -o "build/$v"
done
bash build-ef.sh
python3 excerpts.py
python3 measure.py ABC
bash cost.sh
python3 measure.py D
python3 measure.py EF
bash graphs.sh
