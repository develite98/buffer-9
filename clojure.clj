(ns buffer9)

(defn digit-sum [n]
  (->> (Math/abs n)
       str
       (map #(Character/getNumericValue %))
       (reduce +)))

(defn buffer9 [n]
  (if (= 9 (digit-sum n))
    n
    (recur (inc n))))
