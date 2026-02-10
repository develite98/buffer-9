digitSum = (n) ->
  sum = 0
  n = Math.abs n
  while n > 0
    sum += n % 10
    n = Math.floor n / 10
  sum

buffer9 = (n) ->
  n++ while digitSum(n) isnt 9
  n

module.exports = { buffer9 }
