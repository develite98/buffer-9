#!/bin/bash

digit_sum() {
    local n=$1
    local sum=0
    n=${n#-}
    while [ "$n" -gt 0 ]; do
        sum=$((sum + n % 10))
        n=$((n / 10))
    done
    echo $sum
}

buffer9() {
    local n=$1
    while [ "$(digit_sum $n)" -ne 9 ]; do
        n=$((n + 1))
    done
    echo $n
}
