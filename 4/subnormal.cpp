#include <algorithm>
#include <array>
#include <chrono>
#include <cstdio>
#include <xmmintrin.h>

// Before flushing, even the last product is subnormal: each step adds one float subnormal ULP.
constexpr int iterations = 1'000'000;
volatile float sink;

// GCC must execute each call rather than reuse an earlier result across measurements.
__attribute__((noipa)) float multiply(float x, float factor) {
    for (int i = 0; i < iterations; ++i) x *= factor;
    return x;
}

void measure(const char* label, float initial) {
    using Clock = std::chrono::steady_clock;
    std::array<double, 5> times;
    for (double& time : times) {
        auto start = Clock::now();
        sink = multiply(initial, 0x1.000002p0f);
        auto end = Clock::now();
        time = std::chrono::duration<double, std::milli>(end - start).count();
    }
    std::printf("%s:", label);
    for (double time : times) std::printf(" %.3f", time);
    std::sort(times.begin(), times.end());
    std::printf(" ms; median=%.3f ms; result=%.9g\n", times[2], double(sink));
}

int main() {
    constexpr unsigned ftz_daz = (1u << 15) | (1u << 6);
    unsigned saved = _mm_getcsr();
    for (int enabled = 0; enabled <= 1; ++enabled) {
        _mm_setcsr((saved & ~ftz_daz) | (enabled ? ftz_daz : 0u));
        std::printf("FTZ/DAZ %s, MXCSR=0x%04x, iterations=%d\n",
                    enabled ? "on" : "off", _mm_getcsr(), iterations);
        measure("normal", 1.0f);
        measure("subnormal", 1e-38f);
    }
    _mm_setcsr(saved);
}
