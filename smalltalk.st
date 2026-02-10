Object subclass: #Buffer9
    instanceVariableNames: ''
    classVariableNames: ''
    poolDictionaries: ''
    category: 'Buffer9'.

Buffer9 class >> digitSum: n
    | num sum |
    num := n abs.
    sum := 0.
    [ num > 0 ] whileTrue: [
        sum := sum + (num \\ 10).
        num := num // 10.
    ].
    ^ sum.

Buffer9 class >> buffer9: n
    | current |
    current := n.
    [ (self digitSum: current) = 9 ] whileFalse: [
        current := current + 1.
    ].
    ^ current.
