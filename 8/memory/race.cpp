#include <thread>

volatile bool ready = false, done = false;

void worker() {
    while (!ready) std::this_thread::yield();
    done = true;
}

int main() {
    std::thread other(worker);
    ready = true;
    while (!done) std::this_thread::yield();
    other.join();
}
