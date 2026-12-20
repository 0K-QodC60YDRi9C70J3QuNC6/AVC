static int *address(void) {
    int number = 17;
    return &number;
}

int main(void) {
    int *p = address();
    return *p;
}
