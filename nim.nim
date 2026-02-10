proc digitSum(n: int): int =
  var num = abs(n)
  result = 0
  while num > 0:
    result += num mod 10
    num = num div 10

proc buffer9*(n: int): int =
  result = n
  while digitSum(result) != 9:
    inc result
