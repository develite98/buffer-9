module buffer9

import math

fn digit_sum(n int) int {
	mut num := math.abs(n)
	mut sum := 0
	for num > 0 {
		sum += num % 10
		num /= 10
	}
	return sum
}

pub fn buffer9(n int) int {
	mut current := n
	for digit_sum(current) != 9 {
		current++
	}
	return current
}
