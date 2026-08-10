# Running Interval Calculator

A simple, user-friendly R Shiny application to calculate target interval paces and times based on your current 5K running time.

Whether you're training for a race or looking to improve your overall running pace, this calculator helps you find the right target pace for intervals of varying distances.

## Features

- **Current 5K Time Input:** Enter your 5K time using simple dropdown controls for hours, minutes, and seconds.
- **Interval Distance Selection:** Choose from standard interval distances:
  - 100m (Recommended pace: 15% faster than 5K pace)
  - 200m (Recommended pace: 12% faster than 5K pace)
  - 400m (Recommended pace: 10% faster than 5K pace)
  - 800m (Recommended pace: 8% faster than 5K pace)
- **Customizable Target Pace (% Faster):** Adjust the slider to customize how much faster than your 5K pace you want to run the intervals. A recommended value is automatically set based on the selected distance.
- **Detailed Target Output:** Instantly calculates:
  - Your current 5K pace (mins/km).
  - Your target pace for the interval (mins/km).
  - The exact target time for completing the selected interval distance.

## How to Run Locally

To run this application locally, you need [R](https://www.r-project.org/) installed.

### 1. Restore Dependencies

This project uses `renv` to manage package dependencies. When you open the project or start an R session in this directory, `renv` will automatically boot. Restore the library with:

```R
renv::restore()
```

### 2. Run the Application

You can start the Shiny application using:

```R
shiny::runApp()
```

Or, if you are using RStudio, you can open `intervals_pace.Rproj` and click the **Run App** button in the editor.
