#include <cstdint>
#include <cstdio>
#include <cstring>
#include <limits>

void print_float(float f) {
    static_assert(std::numeric_limits<float>::is_iec559 && sizeof(f) == sizeof(std::uint32_t));
    std::uint32_t bits;
    std::memcpy(&bits, &f, sizeof bits);
    unsigned s = bits >> 31;
    unsigned e = (bits >> 23) & 0xffu;
    unsigned m = bits & 0x7fffffu;
    std::printf("%-14.9g s=%u e=%3u m=0x%06x  ", f, s, e, m);
    if (e == 255) std::puts(m == 0 ? "infinity" : "NaN");
    else if (e == 0 && m == 0) std::puts("zero");
    else if (e == 0) std::puts("subnormal, exponent=-126");
    else std::printf("normal, exponent=%d\n", int(e) - 127);
}

int main() {
    volatile float zero = 0.0f;
    print_float(1.0f);
    print_float(-6.25f);
    print_float(0.1f);
    print_float(1e-40f);
    print_float(1.0f / zero);
    print_float(zero / zero);
}
