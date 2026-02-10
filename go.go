package buffer9

func digitSum(n int) int {
	if n < 0 {
		n = -n
	}
	sum := 0
	for n > 0 {
		sum += n % 10
		n /= 10
	}
	return sum
}

func Buffer9(n int) int {
	for digitSum(n) != 9 {
		n++
	}
	return n
}
