def buffer9(n):
    while sum(int(d) for d in str(abs(n))) != 9:
        n += 1
    return n
