#include <cmath>
#include <cstdio>

extern "C" {
float f2c(float fahr) {
    return (5.0f / 9.0f) * (fahr - 32.0f);
}

void sqrt_demo(int src, float* dst, int* idst) {
    float x = static_cast<float>(src);
    if (x >= 0.0f) x = __builtin_sqrtf(x);
    *dst = x;
    *idst = static_cast<int>(x);
}

double e_const(double eps) {
    double e = 1.0, term = 1.0;
    for (int n = 1; term >= eps; ++n) {
        term /= n;
        e += term;
    }
    return e;
}

long double add_ld(long double a, long double b) {
    return a + b;
}
}

int main() {
    std::printf("f2c(32)  = %.9g\n", f2c(32.0f));
    std::printf("f2c(212) = %.9g\n", f2c(212.0f));
    std::printf("f2c(-40) = %.9g\n", f2c(-40.0f));

    int vals[] = {100, 2, -1};
    for (int src : vals) {
        float dst;
        int idst;
        sqrt_demo(src, &dst, &idst);
        std::printf("sqrt_demo(%d): dst = %.9g, idst = %d\n", src, dst, idst);
    }

    double eps[] = {1e-6, 1e-12, 1e-16};
    for (double value : eps)
        std::printf("e_const(%.0e) = %.17g (M_E = %.17g)\n", value, e_const(value), M_E);
    std::printf("add_ld(1, 2) = %.21Lg\n", add_ld(1.0L, 2.0L));
}
