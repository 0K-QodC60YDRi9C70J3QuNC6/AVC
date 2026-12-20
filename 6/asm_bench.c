#include <inttypes.h>
#include <stdio.h>
#include <stdlib.h>
#include <x86intrin.h>

#define IMUL(x) __asm__ volatile("imul %0, %0" : "+r"(x) : : "cc")
#define REP8(s) s; s; s; s; s; s; s; s
#define ROUND8() IMUL(x0); IMUL(x1); IMUL(x2); IMUL(x3); \
                 IMUL(x4); IMUL(x5); IMUL(x6); IMUL(x7)

__attribute__((noipa))
static uint64_t lat_imul(uint64_t x, long n) {
    for (long i = 0; i < n; ++i) {
        REP8(IMUL(x));
        REP8(IMUL(x));
    }
    return x;
}

__attribute__((noipa))
static uint64_t tp_imul(long n) {
    uint64_t x0 = 1, x1 = 2, x2 = 3, x3 = 4;
    uint64_t x4 = 5, x5 = 6, x6 = 7, x7 = 8;
    for (long i = 0; i < n; ++i) {
        ROUND8();
        ROUND8();
    }
    return x0 ^ x1 ^ x2 ^ x3 ^ x4 ^ x5 ^ x6 ^ x7;
}

int main(int argc, char **argv) {
    long n = argc > 1 ? atol(argv[1]) : 1000000;
    int mode = argc > 2 ? atoi(argv[2]) : 1;
    if (n < 1 || (mode != 1 && mode != 2)) return 2;

    unsigned aux;
    _mm_lfence();
    uint64_t start = __rdtsc();
    _mm_lfence();
    uint64_t result = mode == 1 ? lat_imul(3, n) : tp_imul(n);
    uint64_t end = __rdtscp(&aux);
    _mm_lfence();
    printf("%s,%ld,%" PRIu64 ",%.9f,%" PRIu64 "\n",
           mode == 1 ? "lat" : "tp", n, end - start, (end - start) / (16.0 * n), result);
}
