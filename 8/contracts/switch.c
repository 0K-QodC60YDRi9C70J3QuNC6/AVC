#include <stdio.h>

__attribute__((noinline)) int checked(int x) {
    switch (x) {
        case 0: return 11;
        case 1: return 22;
        default: return -1;
    }
}

__attribute__((noinline)) int unchecked(int x) {
    switch (x) {
        case 0: return 11;
        case 1: return 22;
        default: __builtin_unreachable();
    }
}

int main(void) {
    volatile int input = 9;
    int x = input;
    printf("checked=%d unchecked=%d\n", checked(x), unchecked(x));
}
