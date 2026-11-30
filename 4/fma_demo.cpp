#include <cstdio>

extern "C" __attribute__((noinline)) float mul_add(float a, float b, float c) {
    return a * b + c;
}

int main() {
    volatile float a = 1.0f + 0x1p-23f, b = 1.0f - 0x1p-23f, c = -1.0f;
    float result = mul_add(a, b, c);
    std::printf("a*b+c = %.17g (%a)\n", result, double(result));
}
