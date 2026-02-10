export function buffer9(n: number): number {
    while (digitSum(n) !== 9) n++;
    return n;
}

function digitSum(n: number): number {
    let sum = 0;
    n = Math.abs(n);
    while (n > 0) {
        sum += n % 10;
        n = Math.floor(n / 10);
    }
    return sum;
}
