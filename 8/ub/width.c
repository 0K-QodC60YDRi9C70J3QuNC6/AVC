#include <stddef.h>
#include <stdio.h>

size_t h(size_t x) {
    return x << 64;
}

int main(void) {
    printf("%zu\n", h(1));
}
