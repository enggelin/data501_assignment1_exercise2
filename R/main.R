#' calculate
#'
#' Takes an array of numbers, calculates function A and function B using C++, calculates mean and variance using R, and prints all four results.
#'
#' @param x An array of numbers.
#' @return The printed values of function A, function B, mean, and variance.
#' @export
calculate <- function(x) {
  # handle errors
  if (!is.numeric(x) && !(is.data.frame(x) && ncol(x) == 1)){
    stop (paste("Input must be numeric or a single-column data frame from csv file."))
  } else if (is.data.frame(x) && ncol(x) == 1) {
    x <- as.numeric(x[[1]])
  }
  if (any(is.na(x))){
    stop(paste("Some values are not to numeric."))
  }

  # calculates function
  value_A <- function_A(x)
  value_B <- function_B(x)
  value_mean <- mean(x)
  value_var <- var(x)

  # create output
  print(paste("Function A Results: ",  value_A))
  print(paste("Function B Results: ",  value_B))
  print(paste("Mean: ",  value_mean))
  print(paste("Variance: ",  value_var))
}


#calculate(x)
