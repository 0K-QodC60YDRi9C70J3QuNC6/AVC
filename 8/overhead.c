#define _POSIX_C_SOURCE 200809L
#include <stdint.h>
#include <inttypes.h>
#include <stdio.h>
#include <time.h>

// 10 000 values stay hot, 10 000 passes give 100 million additions.
static uint32_t data[10000];
__attribute__((noipa)) static uint64_t sum(const uint32_t *v, size_t n) {
    uint64_t total = 0;
    for (size_t i = 0; i < n; ++i) total += v[i];
    return total;
}

int main(void) {
    struct timespec t0, t1;
    for (size_t i = 0; i < 10000; ++i) data[i] = i;
    uint64_t total = sum(data, 10000);  // untimed warmup
    clock_gettime(CLOCK_MONOTONIC, &t0);
    for (int i = 0; i < 10000; ++i) total += sum(data, 10000);
    clock_gettime(CLOCK_MONOTONIC, &t1);
    double ms = (t1.tv_sec - t0.tv_sec) * 1e3 + (t1.tv_nsec - t0.tv_nsec) * 1e-6;
    printf("%.6f,%" PRIu64 "\n", ms, total);
    return total != UINT64_C(49995000) * 10001;
}
