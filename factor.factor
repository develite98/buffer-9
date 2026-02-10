USING: kernel math math.functions sequences ;
IN: buffer9

: digit-sum ( n -- sum )
    abs 0 swap
    [ dup 0 > ]
    [ 10 /mod rot + swap ]
    while drop ;

: buffer9 ( n -- n' )
    [ dup digit-sum 9 = not ]
    [ 1 + ]
    while ;
