pub fn buffer9(mut n: i64) -> i64 {
    while digit_sum(n) != 9 {
        n += 1;
    }
    n
}

fn digit_sum(n: i64) -> i64 {
    let mut sum = 0;
    let mut n = n.abs();
    while n > 0 {
        sum += n % 10;
        n /= 10;
    }
    sum
}
