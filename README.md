# SalesInsightR

An R package for sales analytics, business intelligence,
and financial performance reporting.

## Overview

SalesInsightR provides tools for cleaning sales data,
calculating profitability, identifying top-performing
products, and visualizing monthly sales trends.

## Features

- Sales data cleaning
- Revenue, cost, and profit calculations
- Business performance indicators (KPIs)
- Product performance rankings
- Monthly sales trend analysis
- Sales performance visualization
- Built-in dataset with 500 simulated retail transactions
- Automated unit testing
- Custom S3 sales report class

## Installation

Install the development version from GitHub:

```r
install.packages("remotes")

remotes::install_github(
  "diegonarvaezr6-lab/SalesInsightR"
)
```

## Quick Start

```r
library(SalesInsightR)

data(sales_data)

cleaned_data <- clean_sales(sales_data)

calculate_profit(cleaned_data)

sales_summary(cleaned_data)

top_products(cleaned_data, n = 5)

sales_trend(cleaned_data)

plot_sales(cleaned_data)
```

## Sales Performance Visualization

Monthly revenue and profit trends based on
500 simulated retail transactions.

![Monthly Sales Performance](man/figures/sales-performance.png)
 
## Available Functions

| Function | Description |
|---|---|
| clean_sales() | Remove duplicates and missing values |
| calculate_profit() | Calculate revenue, cost, and profit |
| sales_summary() | Generate a business performance report |
| top_products() | Rank products by revenue |
| sales_trend() | Analyze monthly sales performance |
| plot_sales() | Visualize revenue and profit trends |

## Sample Dataset

The package includes a synthetic retail sales dataset
containing 500 transactions and 7 variables:

- transaction_id
- date
- product
- region
- quantity
- price
- cost

## Quality Assurance

The package includes automated unit tests using testthat.

R CMD Check results:

- 0 Errors
- 0 Warnings
- 0 Notes

## Technologies

- R
- RStudio
- Git and GitHub
- devtools
- roxygen2
- testthat
- S3 Object-Oriented Programming

## Author

Diego Narvaez

Information Science | Data Science & Analytics

University of South Florida

## License

MIT License

## AI Use Statement

ChatGPT was used as an AI-assisted development tool
throughout the creation of SalesInsightR. It provided
guidance with R programming, function development,
error handling, debugging, documentation, unit testing,
and README organization.

My contributions included defining the purpose of the
package, implementing the code in RStudio, testing
individual functions, verifying analytical results,
generating the sample dataset, and validating the
package through R CMD Check.

I also managed version control using Git, published
the package on GitHub, created the v0.1.0 release,
and verified that the package could be successfully
installed and used from GitHub.

I reviewed the AI-generated suggestions and take
responsibility for the final implementation and
functionality of SalesInsightR.
