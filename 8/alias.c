#include <stddef.h>
#include <stdio.h>

#ifdef RESTRICT
#define R restrict
#else
#define R
#endif

void add_arrays(int *R dst, const int *R a, const int *R b, size_t n) {
    for (size_t i = 0; i < n; ++i) dst[i] = a[i] + b[i];
}

void twice(int *R dst, const int *R src, size_t n) {
    for (size_t i = 0; i < n; ++i) dst[i] = src[i] * 2;
}

int main(void) {
    int a[9] = {1, 2, 3, 4, 5, 6, 7, 8, 9};
    int b[8] = {8, 7, 6, 5, 4, 3, 2, 1}, c[8];
    add_arrays(c, a, b, 8);
    for (int i = 0; i < 8; ++i)
        if (c[i] != 9) return 1;
    // Overlap is deliberate: this call breaks only the restrict variant's contract.
    twice(a + 1, a, 8);
    for (int i = 0; i < 9; ++i) printf("%d%c", a[i], i == 8 ? '\n' : ' ');
}
