# Retail Sales Analysis — synthetic data only
# BDA400 Assignment 1. Base R; no external datasets.

make_retail_data <- function(n = 120L, seed = 400L) {
  stopifnot(length(n) == 1L, is.numeric(n), is.finite(n),
            n > 0, n == as.integer(n),
            length(seed) == 1L, is.numeric(seed), is.finite(seed))
  set.seed(seed)
  categories <- c("Electronics", "Home", "Office", "Grocery")
  prices <- c(Electronics = 95, Home = 40, Office = 25, Grocery = 12)
  item_category <- sample(categories, n, replace = TRUE,
                          prob = c(0.20, 0.25, 0.25, 0.30))
  item_units <- sample(1:5, n, replace = TRUE)
  # Simulated unit prices around fixed category base prices.
  item_price <- round(prices[item_category] * runif(n, 0.85, 1.15), 2)
  item_discount <- sample(c(0, 0.05, 0.10), n, replace = TRUE,
                          prob = c(0.60, 0.25, 0.15))
  data.frame(
    transaction_id = seq_len(n),
    category = item_category,
    units = item_units,
    unit_price = as.numeric(item_price),
    discount_rate = item_discount,
    net_sales = round(item_units * item_price * (1 - item_discount), 2),
    stringsAsFactors = FALSE
  )
}

summarize_retail <- function(transactions) {
  required <- c("category", "units", "net_sales")
  stopifnot(is.data.frame(transactions), all(required %in% names(transactions)),
            nrow(transactions) > 0L, all(!is.na(transactions[required])))
  summary <- aggregate(
    cbind(transactions = rep(1L, nrow(transactions)),
          units_sold = transactions$units,
          net_sales = transactions$net_sales),
    by = list(category = transactions$category),
    FUN = sum
  )
  summary <- summary[order(-summary$net_sales, summary$category), , drop = FALSE]
  rownames(summary) <- NULL
  summary
}

run_sales_analysis <- function(n = 120L, seed = 400L) {
  transactions <- make_retail_data(n, seed)
  category_summary <- summarize_retail(transactions)
  stopifnot(
    all(transactions$units > 0),
    all(transactions$net_sales >= 0),
    sum(category_summary$transactions) == nrow(transactions),
    sum(category_summary$units_sold) == sum(transactions$units),
    isTRUE(all.equal(sum(category_summary$net_sales),
                     sum(transactions$net_sales), tolerance = 1e-8))
  )
  list(data = transactions, summary = category_summary)
}
