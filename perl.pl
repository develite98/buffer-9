sub buffer9 {
    my ($n) = @_;
    $n++ while digit_sum($n) != 9;
    return $n;
}

sub digit_sum {
    my ($n) = @_;
    my $sum = 0;
    $n = abs($n);
    while ($n > 0) {
        $sum += $n % 10;
        $n = int($n / 10);
    }
    return $sum;
}

1;
