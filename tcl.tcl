proc digit_sum {n} {
    set n [expr {abs($n)}]
    set sum 0
    while {$n > 0} {
        set sum [expr {$sum + $n % 10}]
        set n [expr {$n / 10}]
    }
    return $sum
}

proc buffer9 {n} {
    while {[digit_sum $n] != 9} {
        incr n
    }
    return $n
}
