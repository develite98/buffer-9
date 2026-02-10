sub buffer9(Int $n is copy --> Int) {
    $n++ until $n.abs.comb.sum == 9;
    $n;
}
