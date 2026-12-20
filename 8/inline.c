#define _POSIX_C_SOURCE 200809L
#include <inttypes.h>
#include <stdio.h>
#include <time.h>
#include <x86intrin.h>

static inline long add_asm(long a, long b) {
    __asm__("{addq %1, %0|add %0, %1}" : "+r"(a) : "r"(b) : "cc");
    return a;
}

static inline long add_intrinsic(long a, long b) {
    unsigned long long result;
    _addcarry_u64(0, (unsigned long long)a, (unsigned long long)b, &result);
    return (long)result;
}

long plain_sum(long a, long b) { return a + b; }
long asm_sum(long a, long b) { return add_asm(a, b); }
long intrinsic_sum(long a, long b) { return add_intrinsic(a, b); }
long plain_const(void) { return 17L + 25L; }
long asm_const(void) { return add_asm(17, 25); }
long intrinsic_const(void) { return add_intrinsic(17, 25); }

static inline uint64_t relaxed(void) {
    unsigned lo, hi;
    __asm__("rdtsc" : "=a"(lo), "=d"(hi));
    return ((uint64_t)hi << 32) | lo;
}

static inline uint64_t ordered(void) {
    unsigned lo, hi;
    __asm__ volatile("rdtsc" : "=a"(lo), "=d"(hi));
    return ((uint64_t)hi << 32) | lo;
}

uint64_t plain_pair(void) {
    uint64_t t = relaxed();
    return relaxed() - t;
}
uint64_t volatile_pair(void) {
    uint64_t t = ordered();
    return ordered() - t;
}
unsigned without_memory(unsigned *p) {
    unsigned old = *p;
    (void)ordered();
    return *p - old;
}
unsigned with_memory(unsigned *p) {
    unsigned lo, hi, old = *p;
    __asm__ volatile("rdtsc" : "=a"(lo), "=d"(hi) : : "memory");
    return *p - old;
}

static inline uint64_t start(void) {
    unsigned lo, hi;
    __asm__ volatile("lfence\n\trdtsc\n\tlfence" : "=a"(lo), "=d"(hi) : : "memory");
    return ((uint64_t)hi << 32) | lo;
}
static inline uint64_t stop(void) {
    unsigned lo, hi;
    __asm__ volatile("rdtscp\n\tlfence" : "=a"(lo), "=d"(hi) : : "rcx", "memory");
    return ((uint64_t)hi << 32) | lo;
}
static uint64_t now_ns(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return (uint64_t)ts.tv_sec * 1000000000 + ts.tv_nsec;
}

enum { SIZE = 8192, N = 10000000 };
static unsigned next[SIZE];
static volatile unsigned sink;

__attribute__((noinline)) unsigned empty(unsigned n) {
    for (unsigned i = 0; i < n; ++i) __asm__ volatile("");
    return 0;
}
__attribute__((noinline)) unsigned dependent(unsigned n) {
    unsigned k = 0;
    for (unsigned i = 0; i < n; ++i) k = next[k];
    return k;
}

int main(void) {
    const long pairs[][2] = {{17, 25}, {-12, 7}, {8, -3}, {-12, -5}, {0, 0}};
    for (unsigned i = 0; i < sizeof pairs / sizeof pairs[0]; ++i) {
        long a = pairs[i][0], b = pairs[i][1];
        long c = plain_sum(a, b), d = asm_sum(a, b), e = intrinsic_sum(a, b);
        printf("%ld %ld: C=%ld asm=%ld intrinsic=%ld\n", a, b, c, d, e);
        if (c != d || c != e) return 1;
    }
    for (unsigned i = 0; i < SIZE; ++i) next[i] = (i + 2053) % SIZE;
    unsigned (*work[])(unsigned) = {empty, dependent};
    for (int m = 0; m < 2; ++m) {
        sink = work[m](N);
        for (int r = 0; r < 5; ++r) {
            uint64_t t0 = now_ns();
            _mm_lfence();
            uint64_t i0 = __rdtsc();
            _mm_lfence();
            uint64_t a0 = start();
            sink = work[m](N);
            uint64_t a1 = stop();
            _mm_lfence();
            uint64_t i1 = __rdtsc();
            _mm_lfence();
            uint64_t t1 = now_ns();
            printf("%s,%d,%" PRIu64 ",%" PRIu64 ",%" PRIu64 "\n",
                   m ? "dependent" : "empty", r+1, t1-t0, a1-a0, i1-i0);
        }
    }
}
