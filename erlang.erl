-module(erlang).
-export([buffer9/1]).

buffer9(N) ->
    case digit_sum(N) of
        9 -> N;
        _ -> buffer9(N + 1)
    end.

digit_sum(N) ->
    digit_sum(abs(N), 0).

digit_sum(0, Acc) -> Acc;
digit_sum(N, Acc) ->
    digit_sum(N div 10, Acc + N rem 10).
