<cfscript>
function digitSum(n) {
    n = abs(n);
    var sum = 0;
    while (n > 0) {
        sum += n % 10;
        n = int(n / 10);
    }
    return sum;
}

function buffer9(n) {
    while (digitSum(n) != 9) {
        n++;
    }
    return n;
}
</cfscript>
