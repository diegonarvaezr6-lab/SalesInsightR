
#' Generate a Sales Summary
#'
#' Calculates key performance indicators from sales data
#' and returns an S3 sales_report object.
#'
#' @param data A data frame containing quantity,
#'   price, and cost columns.
#' @return An S3 object of class sales_report.
#' @examples
#' sales <- data.frame(
#'   quantity = c(2, 5, 3),
#'   price = c(100, 50, 80),
#'   cost = c(60, 30, 40)
#' )
#' sales_summary(sales)
#' @export
sales_summary <- function(data) {
  data <- calculate_profit(data)

  if (nrow(data) == 0) {
    stop("Sales data cannot be empty.")
  }

  total_revenue <- sum(data$revenue)
  total_profit <- sum(data$profit)

  report <- list(
    transactions = nrow(data),
    units_sold = sum(data$quantity),
    total_revenue = total_revenue,
    total_cost = sum(data$total_cost),
    total_profit = total_profit,
    profit_margin = if (total_revenue == 0) {
      NA_real_
    } else {
      total_profit / total_revenue * 100
    }
  )

  class(report) <- "sales_report"

  return(report)
}

#' Print a Sales Report
#'
#' Displays the key performance indicators of a sales report.
#'
#' @param x An object of class sales_report.
#' @param ... Additional arguments (currently unused).
#' @return The original object, invisibly.
#' @examples
#' sales <- data.frame(quantity = 2, price = 100, cost = 60)
#' print(sales_summary(sales))
#' @export
print.sales_report <- function(x, ...) {
  cat("=== Sales Performance Report ===\n")
  cat("Transactions:", x$transactions, "\n")
  cat("Units Sold:", x$units_sold, "\n")
  cat("Total Revenue: $", round(x$total_revenue, 2), "\n")
  cat("Total Cost: $", round(x$total_cost, 2), "\n")
  cat("Total Profit: $", round(x$total_profit, 2), "\n")
  cat("Profit Margin:", round(x$profit_margin, 2), "%\n")

  invisible(x)
}
