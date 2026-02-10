function buffer9(n::Int)::Int
    while sum(digits(abs(n))) != 9
        n += 1
    end
    n
end
