#define _POSIX_C_SOURCE 200809L
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <time.h>

#define N 1000000
static int32_t a[N], b[N], c[N];
static volatile int32_t sink;

__attribute__((noinline))
void add_arrays(int32_t *x, const int32_t *y, const int32_t *z, size_t n) {
    for (size_t i = 0; i < n; ++i) x[i] = y[i] + z[i];
}

static int64_t now_ns(void) {
    struct timespec t;
    clock_gettime(CLOCK_MONOTONIC, &t);
    return (int64_t)t.tv_sec * 1000000000 + t.tv_nsec;
}

int main(void) {
    uint32_t state = 12345;
    for (size_t i = 0; i < N; ++i) {
        state ^= state << 13; state ^= state >> 17; state ^= state << 5;
        b[i] = state & 1023;
        state ^= state << 13; state ^= state >> 17; state ^= state << 5;
        c[i] = state & 1023;
    }
    double t[5];
    for (int r = -1; r < 5; ++r) {
        int64_t begin = now_ns();
        add_arrays(a, b, c, N);
        int64_t elapsed = now_ns() - begin;
        sink = a[N - 1];
        if (r >= 0) t[r] = (double)elapsed / N;
    }
    for (size_t i = 0; i < N; ++i)
        if (a[i] != b[i] + c[i]) return 1;
    printf("%" PRId32, sink);
    for (int i = 0; i < 5; ++i) printf(",%.6f", t[i]);
    for (int i = 0; i < 5; ++i) {
        for (int j = i + 1; j < 5; ++j) {
            if (t[j] < t[i]) { double tmp = t[i]; t[i] = t[j]; t[j] = tmp; }
        }
    }
    printf(",%.6f\n", t[2]);
}
