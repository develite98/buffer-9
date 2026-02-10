function digit_sum(int $n): int {
  $sum = 0;
  $n = \abs($n);
  while ($n > 0) {
    $sum += $n % 10;
    $n = (int)($n / 10);
  }
  return $sum;
}

function buffer9(int $n): int {
  while (digit_sum($n) !== 9) {
    $n++;
  }
  return $n;
}
