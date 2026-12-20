#include <cstdio>

extern "C" int plain(int x) {
    return x / 2;
}

extern "C" int half(int x) {
    [[assume(x >= 0)]];
    return x / 2;
}

int main(int argc, char **) {
    volatile int input = -1;
    int x = input;
    if (argc > 1) {
        std::printf("plain=%d\n", plain(x));
        return 0;
    }
    std::printf("plain=%d half=%d\n", plain(x), half(x));
}
