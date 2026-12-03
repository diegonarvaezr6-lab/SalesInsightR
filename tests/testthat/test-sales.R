
test_that("clean_sales removes duplicates and missing values", {
  data <- data.frame(
    product = c("Laptop", "Phone", "Laptop", NA),
    revenue = c(900, 500, 900, 200)
  )

  result <- clean_sales(data)

  expect_equal(nrow(result), 2)
  expect_false(anyNA(result))
  expect_error(clean_sales(123))
})

test_that("calculate_profit calculates financial metrics", {
  data <- data.frame(
    quantity = c(2, 5, 3),
    price = c(100, 50, 80),
    cost = c(60, 30, 40)
  )

  result <- calculate_profit(data)

  expect_equal(result$revenue, c(200, 250, 240))
  expect_equal(result$total_cost, c(120, 150, 120))
  expect_equal(result$profit, c(80, 100, 120))
  expect_error(calculate_profit(data.frame(x = 1)))
})

test_that("sales_summary creates a valid S3 report", {
  data <- data.frame(
    quantity = c(2, 5, 3),
    price = c(100, 50, 80),
    cost = c(60, 30, 40)
  )

  result <- sales_summary(data)

  expect_s3_class(result, "sales_report")
  expect_equal(result$total_revenue, 690)
  expect_equal(result$total_cost, 390)
  expect_equal(result$total_profit, 300)
  expect_equal(result$units_sold, 10)
  expect_output(print(result), "Sales Performance Report")
})

test_that("top_products ranks products by revenue", {
  data <- data.frame(
    product = c("Laptop", "Phone", "Laptop"),
    quantity = c(2, 5, 1),
    price = c(900, 500, 900),
    cost = c(600, 300, 600)
  )

  result <- top_products(data, n = 1)

  expect_equal(as.character(result$product), "Laptop")
  expect_equal(result$revenue, 2700)
  expect_error(top_products(data, n = 0))
})

test_that("sales_trend aggregates monthly sales", {
  data <- data.frame(
    date = c("2026-01-10", "2026-01-20", "2026-02-15"),
    quantity = c(2, 5, 3),
    price = c(100, 50, 80),
    cost = c(60, 30, 40)
  )

  result <- sales_trend(data)

  expect_equal(result$month, c("2026-01", "2026-02"))
  expect_equal(result$revenue, c(450, 240))
  expect_equal(result$profit, c(180, 120))
})

test_that("plot_sales returns monthly trend data", {
  data <- data.frame(
    date = c("2026-01-10", "2026-02-15"),
    quantity = c(10, 15),
    price = c(100, 100),
    cost = c(60, 60)
  )

  grDevices::pdf(tempfile(fileext = ".pdf"))

  result <- tryCatch(
    plot_sales(data),
    finally = grDevices::dev.off()
  )

  expect_equal(result, sales_trend(data))
})

test_that("sample dataset has the expected structure", {
  expect_equal(dim(sales_data), c(500L, 7L))
  expect_false(anyNA(sales_data))
  expect_s3_class(sales_data$date, "Date")
})
