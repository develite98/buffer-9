function buffer9([int]$n) {
    while ((digit_sum $n) -ne 9) {
        $n++
    }
    return $n
}

function digit_sum([int]$n) {
    $sum = 0
    $n = [Math]::Abs($n)
    while ($n -gt 0) {
        $sum += $n % 10
        $n = [Math]::Floor($n / 10)
    }
    return $sum
}
