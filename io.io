digitSum := method(n,
    n = n abs
    sum := 0
    while(n > 0,
        sum = sum + n % 10
        n = (n / 10) floor
    )
    sum
)

buffer9 := method(n,
    while(digitSum(n) != 9,
        n = n + 1
    )
    n
)
