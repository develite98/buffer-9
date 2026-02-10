class Buffer9 {
    static int buffer9(int n) {
        while (Math.abs(n).toString().collect { it as int }.sum() != 9) {
            n++
        }
        n
    }
}
