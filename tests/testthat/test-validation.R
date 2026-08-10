test_that("validate_inputs handles valid inputs correctly", {
  errs <- validate_inputs(hours = "0", minutes = "20", seconds = "00", distance = "400m", pct_faster = 10)
  expect_null(errs)
})

test_that("validate_inputs returns errors for 00:00:00 total time", {
  errs <- validate_inputs(hours = "0", minutes = "0", seconds = "0", distance = "400m", pct_faster = 10)
  expect_true("Enter a 5K time greater than 00:00:00." %in% errs)
})

test_that("validate_inputs handles non-numeric/missing inputs", {
  errs <- validate_inputs(hours = "abc", minutes = "20", seconds = "00", distance = "400m", pct_faster = 10)
  expect_true("Time components must be valid numbers." %in% errs)
})

test_that("validate_inputs rejects negative values", {
  errs <- validate_inputs(hours = "-1", minutes = "20", seconds = "00", distance = "400m", pct_faster = 10)
  expect_true("Time components cannot be negative." %in% errs)
})

test_that("validate_inputs rejects values out of bounds (> 60 minutes/seconds)", {
  errs <- validate_inputs(hours = "0", minutes = "61", seconds = "00", distance = "400m", pct_faster = 10)
  expect_true("Minutes and seconds must be between 0 and 60." %in% errs)
})

test_that("validate_inputs rejects unsupported distance", {
  errs <- validate_inputs(hours = "0", minutes = "20", seconds = "00", distance = "1500m", pct_faster = 10)
  expect_true("Unsupported interval distance selected." %in% errs)
})

test_that("validate_inputs rejects invalid percentage values", {
  errs <- validate_inputs(hours = "0", minutes = "20", seconds = "00", distance = "400m", pct_faster = -5)
  expect_true("Percentage faster must be between 0% and 100%." %in% errs)

  errs_high <- validate_inputs(hours = "0", minutes = "20", seconds = "00", distance = "400m", pct_faster = 105)
  expect_true("Percentage faster must be between 0% and 100%." %in% errs_high)
})
