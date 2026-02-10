import ballerina/lang.'int as ints;

function digitSum(int n) returns int {
    int num = ints:abs(n);
    int sum = 0;
    while num > 0 {
        sum += num % 10;
        num /= 10;
    }
    return sum;
}

public function buffer9(int n) returns int {
    int current = n;
    while digitSum(current) != 9 {
        current += 1;
    }
    return current;
}
