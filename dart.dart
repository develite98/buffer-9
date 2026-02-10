int buffer9(int n) {
  while (_digitSum(n) != 9) n++;
  return n;
}

int _digitSum(int n) {
  int sum = 0;
  n = n.abs();
  while (n > 0) {
    sum += n % 10;
    n ~/= 10;
  }
  return sum;
}
