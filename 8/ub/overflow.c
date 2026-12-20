#include <limits.h>
#include <stdio.h>

int f(int x) {
    return x + 1 > x;
}

int main(void) {
    printf("%d\n", f(INT_MAX));
}
