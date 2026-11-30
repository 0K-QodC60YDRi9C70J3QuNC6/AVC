#include <cmath>
#include <cstdio>

constexpr int n = 10'000'000;

float pairwise(int first, int last) {
    if (first == last) return 1.0f / first;
    int mid = first + (last - first) / 2;
    return pairwise(first, mid) + pairwise(mid + 1, last);
}

template<class T>
T kahan() {
    T sum = 0, correction = 0;
    for (int i = 1; i <= n; ++i) {
        T y = T(1) / i - correction;
        T next = sum + y;
        correction = (next - sum) - y;
        sum = next;
    }
    return sum;
}

void row(const char* method, float sum, long double reference) {
    long double error = std::fabs(sum - reference) / reference;
    std::printf("%-9s %.9g   %.9Le\n", method, sum, error);
}

int main() {
    float forward = 0, backward = 0;
    for (int i = 1; i <= n; ++i) forward += 1.0f / i;
    for (int i = n; i >= 1; --i) backward += 1.0f / i;
    long double reference = kahan<long double>();
    std::printf("n=%d, reference=%.21Lg\nmethod    sum          relative_error\n", n, reference);
    row("forward", forward, reference);
    row("backward", backward, reference);
    row("pairwise", pairwise(1, n), reference);
    row("Kahan", kahan<float>(), reference);
}
