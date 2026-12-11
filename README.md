# Running Interval Calculator

A Shiny app that turns a recent 5K time into a target pace and time for 100 m, 200 m, 400 m or 800 m intervals. [Open the hosted calculator](https://jamesmcmahon.shinyapps.io/interval_pace/).

Enter your 5K time, choose an interval distance, then select **Work out target pace**. The app suggests a speed increase of 15%, 12%, 10% or 8%, respectively; adjust it to suit the session. For example, a 25:00 5K and the default 10% increase for 400 m give a target pace of about 4:33/km, or 1:49 for the interval.

The percentage applies to **speed**: target seconds per kilometre = 5K seconds per kilometre ÷ (1 + percentage / 100).

## Run locally

From the project root in R:

```r
renv::restore()
shiny::runApp()
```

Run the tests from the project root with `Rscript tests/testthat.R`. [app.R](app.R) loads the app and [R/pace_calculations.R](R/pace_calculations.R) contains the calculation functions.

## Licence

[MIT](LICENSE).
