buffer9 <- function(n) {
  while (sum(as.integer(strsplit(as.character(abs(n)), "")[[1]])) != 9) {
    n <- n + 1
  }
  n
}
