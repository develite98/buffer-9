public int digit_sum(int n) {
    int sum = 0;
    n = n.abs();
    while (n > 0) {
        sum += n % 10;
        n /= 10;
    }
    return sum;
}

public int buffer9(int n) {
    while (digit_sum(n) != 9) n++;
    return n;
}
