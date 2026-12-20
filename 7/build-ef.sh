#!/bin/bash
source ./common.sh
# Use a single output name for generation and use, otherwise GCC looks for a different .gcda.
for spec in 'dispatch:1' 'aligned:64'; do
    name=${spec%:*}; boundary=${spec#*:}
    g++ "${flags[@]}" -falign-functions="$boundary" -S dispatch.cpp -o "build/$name.s"
    g++ "${flags[@]}" "build/$name.s" factory.cpp -o "build/$name"
done
g++ "${flags[@]}" -falign-functions=1 -flto dispatch.cpp factory.cpp -o build/lto
for spec in good:3 bad:4; do
    name=${spec%:*}; seq=${spec#*:}
    dir=$(mktemp -d "$TMPDIR/pgo.XXXXXX")
    g++ "${flags[@]}" -falign-functions=1 -fprofile-generate="$dir" dispatch.cpp factory.cpp -o build/train
    taskset -c "$CPU" build/train 7 "$seq" 0 > /dev/null
    g++ "${flags[@]}" -falign-functions=1 -fprofile-use="$dir" -Werror=missing-profile -save-temps=obj dispatch.cpp factory.cpp -o build/train
    cp build/train "build/$name"
    cp build/train-dispatch.s "build/$name.s"
done
for v in dispatch aligned lto good bad; do
    objdump -d -C "build/$v" > "build/$v.dump"
    nm -n -C "build/$v" | awk '$3 ~ /^(op0|by_switch|by_pointer|rare_error|main|hot_path|direct|by_virtual)([.]|$)/ {print $1,$3}'
done
