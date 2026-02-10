<?php

function buffer9(int $n): int {
    while (array_sum(str_split((string)abs($n))) != 9) {
        $n++;
    }
    return $n;
}
