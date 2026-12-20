#include <stdlib.h>

__attribute__((noinline)) void store(void *p) {
    *(int *)p = 42;
}

__attribute__((noinline)) void promised(void *p) {
    void *q = __builtin_assume_aligned(p, 32);
    store(q);
}

int main(int argc, char **argv) {
    unsigned char *buf = aligned_alloc(32, 64);
    if (!buf) return 2;
    // Offset 4 preserves natural int alignment but still violates the promise.
    promised(buf + (argc == 1 ? 1 : 4));
    free(buf);
    return 0;
}
