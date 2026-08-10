# Running Interval Calculator

A modernized, modular, and user-friendly R Shiny application to calculate target running interval paces and times based on your current 5K time.

Whether you're training for a race or looking to improve your overall running pace, this calculator helps you find the right target pace for intervals of varying distances.

## Features

- **Current 5K Time Input:** Enter your 5K time using simple dropdown controls for hours, minutes, and seconds.
- **Interval Distance Selection:** Choose from standard interval distances:
  - **100m:** (Recommended pace: 15% faster than 5K pace)
  - **200m:** (Recommended pace: 12% faster than 5K pace)
  - **400m:** (Recommended pace: 10% faster than 5K pace)
  - **800m:** (Recommended pace: 8% faster than 5K pace)
- **Customizable Target Pace (% Faster):** Adjust the slider to customize how much faster than your 5K pace you want to run the intervals. A recommended value is automatically set based on the selected distance.
- **Detailed Target Output:** Instantly calculates:
  - Your current 5K pace (mins/km).
  - Your target pace for the interval (mins/km).
  - The exact target time for completing the selected interval distance.
- **Inline Error Alerting:** Built-in domain validation displaying clear, specific, and actionable error alerts when inputs are impossible or out-of-range.
- **Explicit Invalidation:** Modifying any input automatically invalidates and hides the existing results until you click the calculation button again, ensuring consistent and predictable state management.

## Project Structure

```text
intervals_pace/
├── app.R                      # Thin application entry point
├── R/                         # Application logic and UI modules
│   ├── app_ui.R               # Top-level composition UI layer
│   ├── app_server.R           # Top-level composition server layer
│   ├── mod_pace_calculator.R  # Cohesive namespaced Shiny module (UI & Server)
│   ├── pace_calculations.R    # Pure, non-reactive domain calculations
│   ├── validation.R           # Pure, non-reactive input validations
│   └── formatting.R           # Pure, non-reactive display/output formatting
├── tests/                     # Standard testthat unit & server test suites
│   ├── testthat.R             # Test entry point
│   └── testthat/
│       ├── test-pace-calculations.R # Tests for pure calculation rules
│       ├── test-validation.R        # Tests for domain validation logic
│       └── test-mod-pace-calculator.R # testServer reactive module tests
├── www/
│   └── styles.css             # Custom styles and accessibility-focused overrides
├── .github/
│   └── workflows/
│       └── shiny-deploy.yaml  # GitHub Actions CI/CD deployment workflow
├── README.md
├── renv.lock                  # R package dependency lockfile
└── intervals_pace.Rproj
```

## Pace Calculations & Assumptions

- **5K Pace (seconds/km):** Calculated as `5K time (total seconds) / 5`.
- **Target Pace (seconds/km):** Calculated as `5K pace / (1 + (percentage faster / 100))`.
- **Target Interval Time (seconds):** Calculated as `Target Pace * distance_fraction`, where:
  - `100m` -> 0.1
  - `200m` -> 0.2
  - `400m` -> 0.4
  - `800m` -> 0.8
- **Precision & Formatting Rules:**
  - Displayed 5K pace and target interval pace are formatted as `MM:SS mins/km` (rounded to the nearest whole second).
  - Target interval times **under 1 minute** are shown with **one decimal place precision** (e.g., `20.9 seconds`).
  - Target interval times **of 1 minute or longer** are rounded to the nearest whole second and formatted as `MM:SS`.

## How to Run Locally

### Prerequisites

You need [R](https://www.r-project.org/) (>= 4.0.0) installed on your system.

### 1. Restore Dependencies

This project uses `renv` to manage package dependencies. When you open the project or start an R session in this directory, `renv` will automatically initialize. Restore the package library with:

```R
renv::restore()
```

### 2. Run the Application

Start the Shiny application using:

```R
shiny::runApp()
```

Or, if you are using RStudio, open `intervals_pace.Rproj` and click the **Run App** button in the editor.

## How to Run the Tests

To run the full suite of unit and reactive server tests, execute:

```bash
Rscript tests/testthat.R
```

All 50 tests will run, verifying pace calculations, validations, formatting, and the reactive module behavior using `shiny::testServer`.

## Deployment and CI/CD

This application is set up with automated continuous integration and deployment. The workflow in `.github/workflows/shiny-deploy.yaml` does the following on a push to `main` or `master`:

1. Checks out the codebase.
2. Installs R and restores dependencies from `renv.lock`.
3. **Runs all unit and server tests** to verify correctness.
4. Installs `rsconnect` and deploys the application root directly using `rsconnect::deployApp()`.
