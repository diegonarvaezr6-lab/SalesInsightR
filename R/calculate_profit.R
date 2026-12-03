
#' Calculate Sales Profit
#'
#' Calculates revenue, total cost, and profit for
#' each transaction in a sales dataset.
#'
#' @param data A data frame containing quantity,
#'   price, and cost columns.
#' @return A data frame with revenue, total_cost,
#'   and profit columns.
#' @examples
#' sales <- data.frame(
#'   quantity = c(2, 5, 3),
#'   price = c(100, 50, 80),
#'   cost = c(60, 30, 40)
#' )
#' calculate_profit(sales)
#' @export
calculate_profit <- function(data) {
  required <- c("quantity", "price", "cost")

  if (!is.data.frame(data)) {
    stop("Input must be a data frame.")
  }

  if (!all(required %in% names(data))) {
    stop("Missing required columns.")
  }

  if (!all(vapply(data[required], is.numeric, logical(1)))) {
    stop("Quantity, price, and cost must be numeric.")
  }

  data$revenue <- data$quantity * data$price
  data$total_cost <- data$quantity * data$cost
  data$profit <- data$revenue - data$total_cost

  return(data)
}
