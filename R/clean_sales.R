
#' Clean Sales Data
#'
#' Removes duplicate rows and rows containing missing values
#' from a sales dataset.
#'
#' @param data A data frame containing sales records.
#' @return A cleaned data frame.
#' @examples
#' sales <- data.frame(
#'   product = c("Laptop", "Phone", "Laptop", NA),
#'   revenue = c(900, 500, 900, 200)
#' )
#' clean_sales(sales)
#' @export
clean_sales <- function(data) {
  if (!is.data.frame(data)) {
    stop("Input must be a data frame.")
  }

  data <- unique(data)
  data <- data[stats::complete.cases(data), , drop = FALSE]

  return(data)
}
