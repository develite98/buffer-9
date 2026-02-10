def buffer9(n)
  n += 1 until n.abs.digits.sum == 9
  n
end
