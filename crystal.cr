def buffer9(n : Int32) : Int32
  while n.abs.to_s.chars.map(&.to_i).sum != 9
    n += 1
  end
  n
end
