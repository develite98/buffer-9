const std = @import("std");

fn digitSum(n: i64) i64 {
    var num = if (n < 0) -n else n;
    var sum: i64 = 0;
    while (num > 0) {
        sum += @mod(num, 10);
        num = @divTrunc(num, 10);
    }
    return sum;
}

pub fn buffer9(n: i64) i64 {
    var current = n;
    while (digitSum(current) != 9) {
        current += 1;
    }
    return current;
}
