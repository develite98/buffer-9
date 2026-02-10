function buffer9(n) {
    while (digitSum(n) !== 9) n++;
    return n;
}

function digitSum(n) {
    let sum = 0;
    n = Math.abs(n);
    while (n > 0) {
        sum += n % 10;
        n = Math.floor(n / 10);
    }
    return sum;
}

module.exports = { buffer9 };
