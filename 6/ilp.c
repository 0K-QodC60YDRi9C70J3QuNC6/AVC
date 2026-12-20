#include <math.h>
#include <stdio.h>
#include <time.h>

#ifndef N
#define N 1000000
#endif

static float a[N], x[N], y[N], y2[N], c[17];
static volatile float sink;
static const double sum_rtol = 1e-4, poly_atol = 1e-5;

static double now(void) {
    struct timespec ts;
    clock_gettime(CLOCK_MONOTONIC, &ts);
    return ts.tv_sec + ts.tv_nsec * 1e-9;
}

// Keep the measured functions separate in the listing, even for a constant N.
__attribute__((noipa))
static float sum_k1(const float *v, size_t n) {
    float s = 0;
    for (size_t i = 0; i < n; ++i) s += v[i];
    return s;
}

__attribute__((noipa))
static float sum_k2(const float *v, size_t n) {
    float s0 = 0, s1 = 0;
    size_t i = 0;
    for (; i + 1 < n; i += 2) {
        s0 += v[i]; s1 += v[i + 1];
    }
    for (; i < n; ++i) s0 += v[i];
    return s0 + s1;
}

__attribute__((noipa))
static float sum_k4(const float *v, size_t n) {
    float s0 = 0, s1 = 0, s2 = 0, s3 = 0;
    size_t i = 0;
    for (; i + 3 < n; i += 4) {
        s0 += v[i]; s1 += v[i + 1]; s2 += v[i + 2]; s3 += v[i + 3];
    }
    for (; i < n; ++i) s0 += v[i];
    return (s0 + s1) + (s2 + s3);
}

__attribute__((noipa))
static float sum_k8(const float *v, size_t n) {
    float s0 = 0, s1 = 0, s2 = 0, s3 = 0;
    float s4 = 0, s5 = 0, s6 = 0, s7 = 0;
    size_t i = 0;
    for (; i + 7 < n; i += 8) {
        s0 += v[i];     s1 += v[i + 1]; s2 += v[i + 2]; s3 += v[i + 3];
        s4 += v[i + 4]; s5 += v[i + 5]; s6 += v[i + 6]; s7 += v[i + 7];
    }
    for (; i < n; ++i) s0 += v[i];
    return ((s0 + s1) + (s2 + s3)) + ((s4 + s5) + (s6 + s7));
}

__attribute__((noipa))
static void poly_horner(const float *xx, float *yy, size_t n, const float *cc) {
    for (size_t i = 0; i < n; ++i) {
        float p = cc[16];
        for (int k = 15; k >= 0; --k) p = p * xx[i] + cc[k];
        yy[i] = p;
    }
}

__attribute__((noipa))
static void poly_estrin(const float *xx, float *yy, size_t n, const float *cc) {
    for (size_t i = 0; i < n; ++i) {
        float t = xx[i], t2 = t * t, t4 = t2 * t2, t8 = t4 * t4, t16 = t8 * t8;
        float p0 = cc[0] + cc[1] * t,   p1 = cc[2] + cc[3] * t;
        float p2 = cc[4] + cc[5] * t,   p3 = cc[6] + cc[7] * t;
        float p4 = cc[8] + cc[9] * t,   p5 = cc[10] + cc[11] * t;
        float p6 = cc[12] + cc[13] * t, p7 = cc[14] + cc[15] * t;
        float q0 = p0 + p1 * t2, q1 = p2 + p3 * t2;
        float q2 = p4 + p5 * t2, q3 = p6 + p7 * t2;
        float r0 = q0 + q1 * t4, r1 = q2 + q3 * t4;
        yy[i] = (r0 + r1 * t8) + cc[16] * t16;
    }
}

__attribute__((noipa))
static void poly_horner4(const float *xx, float *yy, size_t n, const float *cc) {
    size_t i = 0;
    for (; i + 3 < n; i += 4) {
        float p0 = cc[16], p1 = cc[16], p2 = cc[16], p3 = cc[16];
        for (int k = 15; k >= 0; --k) {
            p0 = p0 * xx[i] + cc[k];
            p1 = p1 * xx[i + 1] + cc[k];
            p2 = p2 * xx[i + 2] + cc[k];
            p3 = p3 * xx[i + 3] + cc[k];
        }
        yy[i] = p0; yy[i + 1] = p1; yy[i + 2] = p2; yy[i + 3] = p3;
    }
    for (; i < n; ++i) {
        float p = cc[16];
        for (int k = 15; k >= 0; --k) p = p * xx[i] + cc[k];
        yy[i] = p;
    }
}

typedef float (*sum_fn)(const float *, size_t);
typedef void (*poly_fn)(const float *, float *, size_t, const float *);

static void times(const char *name, double t[5]) {
    printf("%d,%s", N, name);
    for (int i = 0; i < 5; ++i) printf(",%.6f", t[i]);
    for (int i = 0; i < 5; ++i)
        for (int j = i + 1; j < 5; ++j)
            if (t[j] < t[i]) { double z = t[i]; t[i] = t[j]; t[j] = z; }
    printf(",%.6f\n", t[2]);
}

static int bench_sum(const char *name, sum_fn f, double reference) {
    double t[5];
    sink = f(a, N);
    for (int r = 0; r < 5; ++r) {
        double start = now();
        sink = f(a, N);
        t[r] = (now() - start) * 1e9 / N;
    }
    times(name, t);
    double value = sink, error = fabs(value - reference) / reference;
    fprintf(stderr, "%s sum=%.10g relative_error=%.8g\n", name, value, error);
    return !(error <= sum_rtol);
}

static int bench_poly(const char *name, poly_fn f, float *out) {
    double t[5], max_error = 0, maxdiff = 0;
    f(x, out, N, c);
    sink = sum_k1(out, N);
    for (int r = 0; r < 5; ++r) {
        double start = now();
        f(x, out, N, c);
        t[r] = (now() - start) * 1e9 / N;
        sink = sum_k1(out, N);
    }
    times(name, t);
    for (size_t i = 0; i < N; ++i) {
        double p = c[16];
        for (int k = 15; k >= 0; --k) p = p * x[i] + c[k];
        if (!isfinite(out[i])) return 1;
        max_error = fmax(max_error, fabs(out[i] - p));
        maxdiff = fmax(maxdiff, fabs((double)out[i] - y[i]));
    }
    fprintf(stderr, "%s checksum=%.9g max_abs_error=%.8g maxdiff_horner=%.8g\n",
            name, (double)sink, max_error, maxdiff);
    return max_error > poly_atol;
}

int main(void) {
    double reference = 0;
    for (size_t i = 0; i < N; ++i) {
        a[i] = (float)(i % 1000) / 1000.0f;
        x[i] = 2.0f * (float)i / (float)N - 1.0f;
        reference += a[i];
    }
    for (int k = 0; k <= 16; ++k) c[k] = 1.0f / (float)(k + 1);
    fprintf(stderr, "N=%d reference_sum=%.12g sum_rtol=%g poly_atol=%g\n",
            N, reference, sum_rtol, poly_atol);
    int errors = bench_sum("sum_k1", sum_k1, reference);
    errors += bench_sum("sum_k2", sum_k2, reference);
    errors += bench_sum("sum_k4", sum_k4, reference);
    errors += bench_sum("sum_k8", sum_k8, reference);
    errors += bench_poly("poly_horner", poly_horner, y);
    errors += bench_poly("poly_estrin", poly_estrin, y2);
    errors += bench_poly("poly_horner4", poly_horner4, y2);
    fprintf(stderr, "sum_diff_k1_k8=%.9g status=%s\n\n",
            fabs((double)sum_k1(a, N) - sum_k8(a, N)), errors ? "FAIL" : "OK");
    return errors != 0;
}
