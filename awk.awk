function digit_sum(n,    sum, tmp) {
    sum = 0
    tmp = (n < 0) ? -n : n
    while (tmp > 0) {
        sum += tmp % 10
        tmp = int(tmp / 10)
    }
    return sum
}

function buffer9(n) {
    while (digit_sum(n) != 9) {
        n++
    }
    return n
}
