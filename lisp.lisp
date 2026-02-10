(defun digit-sum (n)
  (let ((n (abs n)) (sum 0))
    (loop while (> n 0) do
      (incf sum (mod n 10))
      (setf n (floor n 10)))
    sum))

(defun buffer9 (n)
  (loop while (/= (digit-sum n) 9) do (incf n))
  n)
