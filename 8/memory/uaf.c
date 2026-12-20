#include <stdlib.h>

int main(void) {
    int *p = malloc(4 * sizeof *p);
    if (!p) return 2;
    p[0] = 17;
    free(p);
    return p[0];
}
