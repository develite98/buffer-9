#include <cstdlib>

static int digitSum(int n) {
    int sum = 0;
    n = std::abs(n);
    while (n > 0) {
        sum += n % 10;
        n /= 10;
    }
    return sum;
}

int buffer9(int n) {
    while (digitSum(n) != 9) n++;
    return n;
}
