Red [Title: "Buffer9"]

digit-sum: func [n [integer!] return: [integer!]] [
    n: absolute n
    s: 0
    while [n > 0] [
        s: s + (n % 10)
        n: to-integer n / 10
    ]
    s
]

buffer9: func [n [integer!] return: [integer!]] [
    while [(digit-sum n) <> 9] [
        n: n + 1
    ]
    n
]
