primitive Buffer9
  fun digit_sum(n: I64): I64 =>
    var num = n.abs()
    var sum: I64 = 0
    while num > 0 do
      sum = sum + (num % 10)
      num = num / 10
    end
    sum

  fun buffer9(n: I64): I64 =>
    var current = n
    while digit_sum(current) != 9 do
      current = current + 1
    end
    current
