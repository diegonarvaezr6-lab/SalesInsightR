
#' Analyze Monthly Sales Trends
#'
#' Groups sales transactions by month and calculates
#' monthly revenue and profit.
#'
#' @param data A data frame containing date, quantity,
#'   price, and cost columns. Dates must use YYYY-MM-DD.
#' @return A data frame containing monthly revenue
#'   and profit in chronological order.
#' @examples
#' sales <- data.frame(
#'   date = c("2026-01-10", "2026-01-20", "2026-02-15"),
#'   quantity = c(2, 5, 3),
#'   price = c(100, 50, 80),
#'   cost = c(60, 30, 40)
#' )
#' sales_trend(sales)
#' @export
sales_trend <- function(data) {
  data <- calculate_profit(data)

  if (!"date" %in% names(data)) {
    stop("Missing date column.")
  }

  dates <- as.Date(as.character(data$date),
                   format = "%Y-%m-%d")

  if (nrow(data) == 0 || anyNA(dates)) {
    stop("Sales data must contain valid dates.")
  }

  if (any(!is.finite(data$revenue)) ||
      any(!is.finite(data$profit))) {
    stop("Revenue and profit must be valid numbers.")
  }

  data$month <- format(dates, "%Y-%m")

  result <- stats::aggregate(
    cbind(revenue, profit) ~ month,
    data = data,
    FUN = sum
  )

  result <- result[order(result$month), , drop = FALSE]
  rownames(result) <- NULL

  return(result)
}
