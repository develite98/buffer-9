class
    BUFFER9

feature

    buffer9 (n: INTEGER): INTEGER
        local
            current: INTEGER
        do
            from
                current := n
            until
                digit_sum (current) = 9
            loop
                current := current + 1
            end
            Result := current
        end

    digit_sum (n: INTEGER): INTEGER
        local
            num: INTEGER
        do
            from
                num := n.abs
                Result := 0
            until
                num = 0
            loop
                Result := Result + num \\ 10
                num := num // 10
            end
        end

end
