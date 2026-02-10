class Buffer9 {
  static digitSum(n) {
    var sum = 0
    n = n.abs
    while (n > 0) {
      sum = sum + n % 10
      n = (n / 10).floor
    }
    return sum
  }

  static buffer9(n) {
    while (digitSum(n) != 9) {
      n = n + 1
    }
    return n
  }
}
