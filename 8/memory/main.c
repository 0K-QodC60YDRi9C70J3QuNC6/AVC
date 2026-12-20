#include <stdlib.h>

void set_byte(unsigned char *data, size_t index);

int main(void) {
    unsigned char *data = malloc(16);
    if (!data) return 2;
    set_byte(data, 16);
    free(data);
    return 0;
}
