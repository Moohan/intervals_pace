test_that("time_to_seconds converts hours, minutes, seconds correctly", {
  expect_equal(time_to_seconds(0, 20, 0), 1200)
  expect_equal(time_to_seconds("1", "05", "30"), 3930)
  expect_equal(time_to_seconds(0, 0, 0), 0)
  expect_equal(time_to_seconds(NA, NA, NA), 0)
})

test_that("calculate_pace_5k computes correct pace", {
  expect_equal(calculate_pace_5k(1200), 240) # 20 mins -> 240 sec/km (4:00/km)
  expect_equal(calculate_pace_5k(1800), 360) # 30 mins -> 360 sec/km (6:00/km)
  expect_true(is.na(calculate_pace_5k(0)))
  expect_true(is.na(calculate_pace_5k(-10)))
})

test_that("get_recommended_percentage matches specifications", {
  expect_equal(get_recommended_percentage("100m"), 15)
  expect_equal(get_recommended_percentage("200m"), 12)
  expect_equal(get_recommended_percentage("400m"), 10)
  expect_equal(get_recommended_percentage("800m"), 8)
  expect_equal(get_recommended_percentage("unknown"), 10) # default fallback
})

test_that("calculate_target_pace calculates correctly", {
  # 5K pace = 240, 10% faster -> 240 / 1.10 = 218.1818
  expect_equal(calculate_target_pace(240, 10), 240 / 1.1)
  # 5K pace = 360, 15% faster -> 360 / 1.15 = 313.0435
  expect_equal(calculate_target_pace(360, 15), 360 / 1.15)

  expect_true(is.na(calculate_target_pace(0, 10)))
  expect_true(is.na(calculate_target_pace(240, -5)))
})

test_that("calculate_target_time calculates correctly for each distance", {
  # 5K pace = 240, 15% faster, 100m -> (240 / 1.15) * 0.1 = 20.86957
  expect_equal(calculate_target_time(240, 15, "100m"), (240 / 1.15) * 0.1)

  # 5K pace = 240, 12% faster, 200m -> (240 / 1.12) * 0.2 = 42.85714
  expect_equal(calculate_target_time(240, 12, "200m"), (240 / 1.12) * 0.2)

  # 5K pace = 240, 10% faster, 400m -> (240 / 1.1) * 0.4 = 87.27273
  expect_equal(calculate_target_time(240, 10, "400m"), (240 / 1.1) * 0.4)

  # 5K pace = 240, 8% faster, 800m -> (240 / 1.08) * 0.8 = 177.7778
  expect_equal(calculate_target_time(240, 8, "800m"), (240 / 1.08) * 0.8)
})

test_that("formatting output displays correctly", {
  # format_5k_time
  expect_equal(format_5k_time(1200), "20:00")
  expect_equal(format_5k_time(3930), "01:05:30")
  expect_equal(format_5k_time(0), "")

  # format_pace
  expect_equal(format_pace(240), "04:00 mins/km")
  expect_equal(format_pace(218.1818), "03:38 mins/km") # rounds to 218 seconds (03:38)

  # format_interval_time (decimal precision for under 60 seconds)
  expect_equal(format_interval_time(20.86957), "20.9 seconds")
  expect_equal(format_interval_time(42.85714), "42.9 seconds")
  expect_equal(format_interval_time(59.94), "59.9 seconds")

  # format_interval_time (no decimal, rounded MM:SS for >= 60 seconds)
  expect_equal(format_interval_time(87.27273), "01:27")
  expect_equal(format_interval_time(177.7778), "02:58")
})
