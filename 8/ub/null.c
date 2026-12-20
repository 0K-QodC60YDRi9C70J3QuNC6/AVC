#include <stdio.h>

int read_first(const int *p) {
    int value = *p;
    if (p == NULL) return -1;
    return value;
}

int main(void) {
    printf("%d\n", read_first(NULL));
}
