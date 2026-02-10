public class Buffer9 {
    public static Integer buffer9(Integer n) {
        while (digitSum(n) != 9) {
            n++;
        }
        return n;
    }

    private static Integer digitSum(Integer n) {
        Integer sum = 0;
        n = Math.abs(n);
        while (n > 0) {
            sum += Math.mod(n, 10);
            n = n / 10;
        }
        return sum;
    }
}
