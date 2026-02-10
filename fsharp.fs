module Buffer9

let digitSum (n: int) =
    abs n
    |> string
    |> Seq.sumBy (fun c -> int c - int '0')

let rec buffer9 (n: int) =
    if digitSum n = 9 then n
    else buffer9 (n + 1)
