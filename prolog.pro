:- module(buffer9, [buffer9/2]).

digit_sum(0, 0) :- !.
digit_sum(N, Sum) :-
    N1 is abs(N),
    digit_sum_acc(N1, 0, Sum).

digit_sum_acc(0, Acc, Acc) :- !.
digit_sum_acc(N, Acc, Sum) :-
    D is N mod 10,
    N1 is N // 10,
    Acc1 is Acc + D,
    digit_sum_acc(N1, Acc1, Sum).

buffer9(N, N) :-
    digit_sum(N, 9), !.
buffer9(N, Result) :-
    N1 is N + 1,
    buffer9(N1, Result).
