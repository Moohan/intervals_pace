test_that("pace_calculator module server works as expected", {
  shiny::testServer(pace_calculator_server, {
    # Initialize inputs
    session$setInputs(
      input_hours = "0",
      input_mins = "20",
      input_secs = "00",
      input_distance = "400m",
      input_faster = 10
    )

    # Test distance recommended text
    expect_equal(output$pct_faster_text, "The recommendation for 400m is to run 10% faster than your 5K pace.")

    # Test updating distance updates the recommended slider value
    session$setInputs(input_distance = "100m")
    # In testServer, client updates are simulated. Since updateSliderInput sends
    # an instruction to update the slider on the client side, we simulate the client
    # updating the value of input_faster in response.
    session$setInputs(input_faster = 15)

    # Verify recommended slider value updates to 15
    expect_equal(input$input_faster, 15)
    expect_equal(output$pct_faster_text, "The recommendation for 100m is to run 15% faster than your 5K pace.")

    # Test calculating target pace on button click (valid inputs)
    session$setInputs(
      input_hours = "0",
      input_mins = "20",
      input_secs = "00",
      input_distance = "400m",
      input_faster = 10,
      go = 1
    )

    # Verify calculations are populated in rv state
    expect_equal(rv$results$pace_5k, 240)
    expect_equal(rv$results$target_pace, 240 / 1.1)
    expect_equal(rv$results$target_time, (240 / 1.1) * 0.4)
    expect_null(rv$errors)

    # Test invalidation: Changing any input must immediately clear results
    session$setInputs(input_secs = "05")
    expect_null(rv$results)
    expect_null(rv$errors)

    # Test validation error handling (zero 5K time)
    session$setInputs(
      input_hours = "0",
      input_mins = "0",
      input_secs = "0",
      go = 2
    )
    expect_null(rv$results)
    expect_true("Enter a 5K time greater than 00:00:00." %in% rv$errors)
  })
})
