
#' Visualize Monthly Sales Performance
#'
#' Creates a line chart showing monthly revenue
#' and profit from a sales dataset.
#'
#' @param data A data frame containing date, quantity,
#'   price, and cost columns.
#' @return Monthly sales trend data, returned invisibly.
#'   A line chart is displayed as a side effect.
#' @examples
#' sales <- data.frame(
#'   date = c("2026-01-10", "2026-02-15", "2026-03-20"),
#'   quantity = c(10, 15, 20),
#'   price = c(100, 100, 100),
#'   cost = c(60, 60, 60)
#' )
#' plot_sales(sales)
#' @export
plot_sales <- function(data) {
  trend <- sales_trend(data)

  x <- seq_len(nrow(trend))

  graphics::plot(
    x, trend$revenue,
    type = "o",
    col = "steelblue",
    lwd = 2,
    pch = 16,
    xaxt = "n",
    ylim = range(c(0, trend$revenue, trend$profit)),
    xlab = "Month",
    ylab = "Amount ($)",
    main = "Monthly Sales Performance"
  )

  graphics::axis(
    1, at = x, labels = trend$month
  )

  graphics::lines(
    x, trend$profit,
    type = "o",
    col = "darkgreen",
    lwd = 2,
    pch = 16
  )

  graphics::legend(
    "topleft",
    legend = c("Revenue", "Profit"),
    col = c("steelblue", "darkgreen"),
    lwd = 2,
    pch = 16,
    bty = "n"
  )

  invisible(trend)
}
