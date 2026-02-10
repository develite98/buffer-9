using System;

public class Buffer9
{
    public static int buffer9(int n)
    {
        while (DigitSum(n) != 9) n++;
        return n;
    }

    private static int DigitSum(int n)
    {
        int sum = 0;
        n = Math.Abs(n);
        while (n > 0)
        {
            sum += n % 10;
            n /= 10;
        }
        return sum;
    }
}
