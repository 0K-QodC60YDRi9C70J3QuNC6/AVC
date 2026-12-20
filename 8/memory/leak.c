#include <stdlib.h>

int main(void) {
    void *p = malloc(10);
    if (!p) return 2;
    return 0;
}
