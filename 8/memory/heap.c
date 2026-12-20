#include <stdlib.h>

int main(void) {
    unsigned char *p = malloc(16);
    if (!p) return 2;
    p[24] = 7;
    free(p);
    return 0;
}
