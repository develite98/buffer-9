import gleam/int

pub fn buffer9(n: Int) -> Int {
  case digit_sum(n) {
    9 -> n
    _ -> buffer9(n + 1)
  }
}

fn digit_sum(n: Int) -> Int {
  do_digit_sum(int.absolute_value(n), 0)
}

fn do_digit_sum(n: Int, acc: Int) -> Int {
  case n {
    0 -> acc
    _ -> do_digit_sum(n / 10, acc + n % 10)
  }
}
