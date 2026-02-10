proc digitSum(n: int): int {
  var num = abs(n);
  var sum = 0;
  while num > 0 {
    sum += num % 10;
    num /= 10;
  }
  return sum;
}

proc buffer9(n: int): int {
  var current = n;
  while digitSum(current) != 9 do
    current += 1;
  return current;
}
