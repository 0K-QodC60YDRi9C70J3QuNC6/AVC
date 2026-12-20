#include <stdio.h>

int elements[10] = {2, 3, 5, 7, 11, 13, 17, 19, 23, 29};

int contains(int x) {
    for (int i = 0; i <= 10; ++i)
        if (elements[i] == x) return 1;
    return 0;
}

int main(void) {
    printf("%d\n", contains(42));
}
