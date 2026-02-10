class Buffer9 {
    static int buffer9(int n) {
        while (digitSum(n) != 9) n++;
        return n;
    }

    private static int digitSum(int n) {
        int sum = 0;
        n = Math.abs(n);
        while (n > 0) {
            sum += n % 10;
            n /= 10;
        }
        return sum;
    }
}
