function result = buffer9(n)
    while digit_sum(n) ~= 9
        n = n + 1;
    end
    result = n;
end

function s = digit_sum(n)
    n = abs(n);
    s = 0;
    while n > 0
        s = s + mod(n, 10);
        n = floor(n / 10);
    end
end
