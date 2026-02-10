let digit_sum n =
  let n = abs n in
  let rec aux n acc =
    if n = 0 then acc
    else aux (n / 10) (acc + n mod 10)
  in
  if n = 0 then 0 else aux n 0

let rec buffer9 n =
  if digit_sum n = 9 then n
  else buffer9 (n + 1)
