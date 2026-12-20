#pragma once
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
#include <vector>
#include <valgrind/cachegrind.h>

#define KEEP __attribute__((noipa))
#define BRANCH __attribute__((noipa,optimize("no-if-conversion,no-if-conversion2")))
using u32 = uint32_t;
using u64 = uint64_t;
constexpr u32 N = 1000000, seed = 12345, runs = 5;
struct Random {
    u32 s = seed;
    u32 next() { s ^= s << 13; s ^= s >> 17; s ^= s << 5; return s; }
};
inline u64 now_ns() {
    timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return u64(ts.tv_sec) * 1000000000 + ts.tv_nsec;
}
inline void require(bool ok) {
    if (!ok) { std::fputs("Result mismatch\n", stderr); std::exit(1); }
}
// Every native invocation has a warmup and five passes. Only a single pass is simulated.
template<class F>
void measure(bool simulate, u64 units, F fn) {
    if (simulate) {
        CACHEGRIND_START_INSTRUMENTATION;
        const u64 result = fn();
        CACHEGRIND_STOP_INSTRUMENTATION;
        std::printf("%llu\n", (unsigned long long)result);
        return;
    }
    const u64 ref = fn();
    std::printf("%llu", (unsigned long long)ref);
    for (u32 r = 0; r < runs; ++r) {
        asm volatile("" ::: "memory");
        const u64 start = now_ns();
        const u64 value = fn();
        asm volatile("" ::: "memory");
        const u64 elapsed = now_ns() - start;
        require(value == ref);
        std::printf(",%.7f", double(elapsed) / units);
    }
    std::puts("");
}
