local function digit_sum(n)
    local sum = 0
    n = math.abs(n)
    while n > 0 do
        sum = sum + n % 10
        n = math.floor(n / 10)
    end
    return sum
end

function buffer9(n)
    while digit_sum(n) ~= 9 do
        n = n + 1
    end
    return n
end

return buffer9
