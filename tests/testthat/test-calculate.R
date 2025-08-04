test_that("The package gives helpful errors for invalid inputs", {
  expect_error(calculate("A"), "Input must be numeric or a single-column data frame from csv file.")
})
