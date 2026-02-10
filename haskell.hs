module Buffer9 (buffer9) where

buffer9 :: Int -> Int
buffer9 n
  | digitSum n == 9 = n
  | otherwise       = buffer9 (n + 1)

digitSum :: Int -> Int
digitSum = sum . map (`mod` 10) . takeWhile (> 0) . iterate (`div` 10) . abs
