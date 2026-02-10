fun buffer9(n: Int): Int {
    var current = n
    while (digitSum(current) != 9) current++
    return current
}

private fun digitSum(n: Int): Int {
    var sum = 0
    var num = Math.abs(n)
    while (num > 0) {
        sum += num % 10
        num /= 10
    }
    return sum
}
