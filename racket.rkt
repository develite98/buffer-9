#lang racket

(define (digit-sum n)
  (let loop ([n (abs n)] [sum 0])
    (if (= n 0)
        sum
        (loop (quotient n 10) (+ sum (remainder n 10))))))

(define (buffer9 n)
  (if (= (digit-sum n) 9)
      n
      (buffer9 (+ n 1))))

(provide buffer9)
