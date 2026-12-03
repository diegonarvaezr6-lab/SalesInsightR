
#' Identify Top-Selling Products
#'
#' Ranks products according to their total sales revenue.
#'
#' @param data A data frame containing product, quantity,
#'   price, and cost columns.
#' @param n Number of top products to return.
#' @return A data frame containing products and their
#'   total revenue, sorted in descending order.
#' @examples
#' sales <- data.frame(
#'   product = c("Laptop", "Phone", "Laptop", "Tablet"),
#'   quantity = c(2, 5, 1, 3),
#'   price = c(900, 500, 900, 300),
#'   cost = c(600, 300, 600, 200)
#' )
#' top_products(sales, n = 2)
#' @export
top_products <- function(data, n = 5) {
  data <- calculate_profit(data)

  if (!"product" %in% names(data)) {
    stop("Missing product column.")
  }

  if (!is.numeric(n) || length(n) != 1 ||
      !is.finite(n) || n < 1 || n != floor(n)) {
    stop("n must be a positive integer.")
  }

  if (nrow(data) == 0 || anyNA(data$product) ||
      any(!is.finite(data$revenue))) {
    stop("Sales data must contain valid products and revenue.")
  }

  result <- stats::aggregate(
    revenue ~ product,
    data = data,
    FUN = sum
  )

  result <- result[
    order(result$revenue, decreasing = TRUE),
    , drop = FALSE
  ]

  rownames(result) <- NULL

  return(utils::head(result, n))
}
