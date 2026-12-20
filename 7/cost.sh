#!/bin/bash
source ./common.sh
# A TSC reference frequency, not the variable core clock.
g++ "${flags[@]}" -x c++ -o build/tsc - <<'CPP'
#include "bench.hpp"
#include <x86intrin.h>
int main() {
    for (int i=0; i<5; ++i) {
        timespec delay{0,100000000};
        unsigned aux;
        u64 begin=now_ns();
        _mm_lfence();
        u64 first=__rdtsc();
        _mm_lfence();
        nanosleep(&delay,nullptr);
        u64 last=__rdtscp(&aux);
        _mm_lfence();
        u64 end=now_ns();
        std::printf("%.8f\n",double(last-first)/(end-begin));
    }
}
CPP
taskset -c "$CPU" build/tsc > build/clock.txt
python3 - <<'PY'
import csv, statistics
from pathlib import Path
rates=list(map(float,Path('build/clock.txt').read_text().split()))
with open('results/branch-time.csv') as src:
    data = {int(r['P']): r for r in csv.DictReader(src)
            if r['size']=='1000000' and r['order']=='random' and r['method']=='if'}
ns=(float(data[50]['median_ns'])-float(data[0]['median_ns']))*int(data[50]['operations'])
misses=int(data[50]['cg_Bcm'])
freq=statistics.median(rates)
with open('results/cost.csv','w',newline='') as dst:
    out=csv.writer(dst)
    out.writerow([f'tsc_GHz_{i}' for i in range(1,6)]+['median_tsc_GHz','delta_ns','cg_Bcm_50','ns_per_model_miss','tsc_ticks_per_model_miss'])
    out.writerow([*rates,freq,round(ns),misses,round(ns/misses,6),round(ns*freq/misses,6)])
print(f'TSC: {freq:.5f} GHz, model only: {ns/misses:.4f} ns, {ns*freq/misses:.4f} ticks')
PY
