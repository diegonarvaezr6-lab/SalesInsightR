
#' Sample Retail Sales Dataset
#'
#' A simulated dataset containing 500 retail sales
#' transactions from a technology store in 2026.
#'
#' @format A data frame with 500 rows and 7 variables:
#' \describe{
#'   \item{transaction_id}{Unique transaction identifier.}
#'   \item{date}{Date of the sales transaction.}
#'   \item{product}{Name of the product sold.}
#'   \item{region}{Geographic sales region.}
#'   \item{quantity}{Number of units sold.}
#'   \item{price}{Selling price per unit in US dollars.}
#'   \item{cost}{Cost per unit in US dollars.}
#' }
#' @source Synthetic data generated using R for
#' educational and demonstration purposes.
#' @examples
#' head(sales_data)
#' sales_summary(sales_data)
#' top_products(sales_data)
"sales_data"
