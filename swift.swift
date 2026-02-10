func buffer9(_ n: Int) -> Int {
    var current = n
    while digitSum(current) != 9 {
        current += 1
    }
    return current
}

private func digitSum(_ n: Int) -> Int {
    var sum = 0
    var num = abs(n)
    while num > 0 {
        sum += num % 10
        num /= 10
    }
    return sum
}
