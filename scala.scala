object Buffer9 {
  def buffer9(n: Int): Int = {
    var current = n
    while (current.abs.toString.map(_.asDigit).sum != 9) current += 1
    current
  }
}
