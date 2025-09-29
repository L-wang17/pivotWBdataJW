test_that("pivotolong function works", {
  library(tidyverse)
  df <- tibble(
    iso = c("USA", "CAN"),
    X2000 = c(10, 20),
    X2001 = c(15, 25),
    X2002 = c(20, 30)
  )

  expected_df <- tibble(
    iso = rep(c("USA", "CAN"), each = 3),
    year = rep(2000:2002, times = 2),
    value = c(10, 15, 20, 20, 25, 30)
  )
  out <- pivotolong(df, "value")

  # Check if the result matches the expected data
  expect_equal(out, expected_df)
})
