: digit-sum ( n -- sum )
    abs 0 swap
    begin dup 0 > while
        10 /mod
        rot rot + swap
    repeat
    drop ;

: buffer9 ( n -- n' )
    begin dup digit-sum 9 <> while
        1+
    repeat ;
