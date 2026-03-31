# R for Biomedical Research — Tutorial Website Plan

## Project Overview

**Stack:** Quarto + WebR (live R in browser via WebAssembly)
**Language:** English first → add Traditional Chinese later (parallel folder structure)
**Deployment:** GitHub Pages (free)
**Target audience:** Biomedical students with zero R experience
**Approach:** Each lesson mixes teaching text, static code examples, and live `{webr}` cells

---

## Curriculum Structure

### Module 1: Getting Started

#### 1.1 Why R for Biomedical Research?
- **Learning objective:** Understand why R is the tool of choice in clinical research
- **Content:**
  - R vs Excel vs SPSS vs Python for biomed
  - Real examples: FDA submissions use R, Lancet papers use R
  - What you'll be able to do by the end of this course
- **Interactive:** None (introductory text only)

#### 1.2 R Basics: Variables & Data Types
- **Learning objective:** Create variables, understand types (numeric, character, logical)
- **Content:**
  - Assignment with `<-`
  - Numeric: `age <- 65`, `bmi <- 24.3`
  - Character: `diagnosis <- "hypertension"`
  - Logical: `is_diabetic <- TRUE`
  - Checking types with `class()`
- **WebR exercises:**
  - Create patient variables (age, weight, diagnosis)
  - Use `class()` to check types
  - Simple arithmetic: BMI calculation from height and weight

#### 1.3 Vectors: Working with Multiple Values
- **Learning objective:** Create and manipulate vectors
- **Content:**
  - `c()` to combine values
  - Named vectors
  - Vector operations (element-wise math)
  - Subsetting with `[]`
  - Useful functions: `length()`, `mean()`, `sd()`, `summary()`
- **WebR exercises:**
  - Create a vector of 10 patient blood pressure readings
  - Calculate mean, sd, range
  - Subset: find patients with BP > 140

#### 1.4 Data Frames: Your Patient Table
- **Learning objective:** Create and explore data frames (the core structure for clinical data)
- **Content:**
  - `data.frame()` — rows are patients, columns are variables
  - `str()`, `head()`, `nrow()`, `ncol()`
  - Accessing columns with `$`
  - Subsetting rows and columns with `[]`
- **WebR exercises:**
  - Create a 10-patient data frame (id, age, sex, sbp, treatment_group)
  - Explore with `str()` and `summary()`
  - Filter: patients in treatment group with SBP > 140

---

### Module 2: Working with Clinical Data

#### 2.1 Reading Data into R
- **Learning objective:** Load CSV files and inspect them
- **Content:**
  - `read.csv()` basics
  - Common pitfalls: encoding, missing values, header row
  - `head()`, `tail()`, `dim()`, `names()`
- **WebR exercises:**
  - Load a pre-built clinical dataset (embedded in WebR)
  - Inspect structure and first few rows
  - Identify missing values with `is.na()` and `sum(is.na())`

#### 2.2 Cleaning & Transforming Data
- **Learning objective:** Handle missing data, recode variables, create new columns
- **Content:**
  - `is.na()`, `na.rm = TRUE`
  - `ifelse()` for recoding (e.g., BMI categories)
  - Creating new columns: `df$new_col <- ...`
  - `factor()` for categorical variables (treatment arms, sex)
- **WebR exercises:**
  - Recode continuous BMI into categories (underweight/normal/overweight/obese)
  - Create an "elderly" flag (age ≥ 65)
  - Handle missing lab values

#### 2.3 Subsetting & Filtering
- **Learning objective:** Extract subgroups from clinical data
- **Content:**
  - Logical conditions: `==`, `!=`, `>`, `<`, `&`, `|`
  - `subset()` function
  - Combining conditions
- **WebR exercises:**
  - Filter: female patients aged 50–70 in treatment group
  - Count patients meeting inclusion/exclusion criteria
  - Compare mean SBP between groups using subsetting

#### 2.4 Summary Statistics by Group
- **Learning objective:** Produce Table 1–style descriptive statistics
- **Content:**
  - `tapply()`, `aggregate()`
  - Mean, SD, median, IQR by group
  - Frequency tables with `table()` and `prop.table()`
- **WebR exercises:**
  - Calculate mean age, SBP by treatment group
  - Create a 2×2 table: treatment × outcome
  - Generate a basic "Table 1" from the dataset

---

### Module 3: Biostatistics Essentials

#### 3.1 Comparing Two Groups: t-test & Wilcoxon
- **Learning objective:** Choose and perform the right test for continuous outcomes
- **Content:**
  - When to use t-test vs Wilcoxon (normality assumption)
  - `t.test()` — syntax, output interpretation
  - `wilcox.test()` — non-parametric alternative
  - Checking normality: `shapiro.test()`, QQ plots
  - Reading p-values and confidence intervals
- **WebR exercises:**
  - Compare SBP between treatment and control
  - Check normality assumption
  - Interpret the output: what does p = 0.03 mean?

#### 3.2 Categorical Outcomes: Chi-square & Fisher's Exact
- **Learning objective:** Test associations between categorical variables
- **Content:**
  - `chisq.test()` — when and how
  - `fisher.test()` — small sample sizes
  - Interpreting odds ratios
  - When to use which test (expected cell count rule)
- **WebR exercises:**
  - Test: is treatment group associated with adverse event? (yes/no)
  - Build the contingency table, run the test
  - Calculate and interpret odds ratio

#### 3.3 Regression: Linear & Logistic
- **Learning objective:** Build and interpret regression models for clinical data
- **Content:**
  - `lm()` — linear regression (continuous outcome)
  - `glm(family = binomial)` — logistic regression (binary outcome)
  - Reading `summary()` output: coefficients, p-values, R²
  - Adjusting for confounders (age, sex)
  - `confint()` for confidence intervals
- **WebR exercises:**
  - Linear: Does treatment reduce SBP after adjusting for age?
  - Logistic: Does treatment reduce 30-day readmission?
  - Add a confounder, see how the estimate changes

---

### Module 4: Clinical Visualizations

#### 4.1 Base R Plots & ggplot2 Basics
- **Learning objective:** Create publication-quality figures
- **Content:**
  - Base R: `plot()`, `hist()`, `boxplot()` (quick and dirty)
  - ggplot2: grammar of graphics concept
  - `ggplot() + aes() + geom_*()`
  - Histograms, boxplots, scatter plots
  - Labels, themes, colors
- **Note:** ggplot2 may or may not work in WebR — needs testing.
  If not available, use base R plots (which definitely work).
- **WebR exercises:**
  - Histogram of age distribution
  - Boxplot: SBP by treatment group
  - Scatter plot: age vs SBP, colored by group

#### 4.2 Forest Plots
- **Learning objective:** Create and read forest plots for meta-analysis results
- **Content:**
  - What a forest plot shows (effect size + CI per study)
  - Building one with base R (custom approach)
  - Reading: point estimate, CI, diamond, heterogeneity
- **WebR exercises:**
  - Given a table of study results (OR, CI), create a forest plot
  - Modify: add a pooled estimate line

#### 4.3 Kaplan-Meier Survival Curves
- **Learning objective:** Perform and visualize time-to-event analysis
- **Content:**
  - Survival data structure: time + event indicator
  - `survival::Surv()` and `survival::survfit()`
  - Plotting survival curves
  - Log-rank test: `survdiff()`
  - Reading: median survival, hazard ratios
- **Note:** `survival` package availability in WebR needs testing.
  Fallback: pre-computed results shown as static plots, with
  code provided for students to run locally.
- **WebR exercises:**
  - Fit KM curves for treatment vs control
  - Run log-rank test
  - Interpret: which group survives longer?

---

### Module 5: Putting It All Together

#### 5.1 Mini-Project: Analyze a Clinical Trial Dataset
- **Learning objective:** Apply all skills to a realistic scenario
- **Content:**
  - Provided: a simulated clinical trial dataset (200 patients)
  - Tasks:
    1. Load and inspect the data
    2. Produce Table 1 (demographics by group)
    3. Test primary outcome (t-test or chi-square)
    4. Build a regression model adjusting for confounders
    5. Create one visualization (KM curve or forest plot)
  - Guided walkthrough with hints (not full solutions)
- **WebR exercises:** Each task is a separate code cell with scaffolding

---

## Technical Architecture

### File Structure (Quarto project)
```
r-biomed-tutorial/
├── _quarto.yml          # Site config (title, nav, theme, webr)
├── index.qmd            # Home / landing page
├── module1/
│   ├── why-r.qmd
│   ├── basics.qmd
│   ├── vectors.qmd
│   └── dataframes.qmd
├── module2/
│   ├── reading-data.qmd
│   ├── cleaning.qmd
│   ├── subsetting.qmd
│   └── summary-stats.qmd
├── module3/
│   ├── t-test.qmd
│   ├── chi-square.qmd
│   └── regression.qmd
├── module4/
│   ├── ggplot-basics.qmd
│   ├── forest-plot.qmd
│   └── survival.qmd
├── module5/
│   └── mini-project.qmd
├── data/
│   └── clinical_trial.csv   # Simulated dataset used throughout
├── styles.css               # Custom theme (later)
└── _extensions/
    └── quarto-webr/         # Auto-installed by extension
```

### WebR Configuration (_quarto.yml)
```yaml
project:
  type: website

website:
  title: "R for Biomedical Research"
  navbar:
    left:
      - text: "Getting Started"
        menu:
          - module1/why-r.qmd
          - module1/basics.qmd
          - module1/vectors.qmd
          - module1/dataframes.qmd
      - text: "Clinical Data"
        menu:
          - module2/reading-data.qmd
          - module2/cleaning.qmd
          - module2/subsetting.qmd
          - module2/summary-stats.qmd
      - text: "Biostatistics"
        menu:
          - module3/t-test.qmd
          - module3/chi-square.qmd
          - module3/regression.qmd
      - text: "Visualizations"
        menu:
          - module4/ggplot-basics.qmd
          - module4/forest-plot.qmd
          - module4/survival.qmd
      - text: "Mini-Project"
        href: module5/mini-project.qmd

format:
  html:
    theme: cosmo           # Clean default; swap later
    toc: true
    toc-depth: 3

filters:
  - webr
webr:
  show-startup-message: false
```

### Simulated Dataset Design

A single dataset used across all modules — students get familiar with it:

| Column | Type | Description |
|--------|------|-------------|
| patient_id | int | 1–200 |
| age | numeric | 40–85, slightly right-skewed |
| sex | factor | "M" / "F" (roughly 50/50) |
| bmi | numeric | 18–40 |
| smoking | factor | "never" / "former" / "current" |
| sbp_baseline | numeric | 110–180 |
| sbp_6mo | numeric | treatment effect + noise |
| treatment | factor | "drug" / "placebo" |
| adverse_event | logical | TRUE/FALSE |
| time_to_event | numeric | months, censored |
| event | logical | TRUE = event occurred |

This gives enough variables for every exercise:
- Continuous outcomes (SBP change) → t-test, linear regression
- Binary outcomes (adverse event) → chi-square, logistic regression
- Time-to-event (survival) → KM curves, log-rank test
- Confounders (age, sex, smoking, BMI) → regression adjustment

---

## Bilingual Strategy (Phase 2)

After English version is complete:
```
r-biomed-tutorial/
├── en/                  # English (move all .qmd files here)
│   ├── module1/
│   ├── module2/
│   └── ...
├── zh/                  # Traditional Chinese (translated copies)
│   ├── module1/
│   ├── module2/
│   └── ...
├── _quarto.yml          # Add language switcher to navbar
└── index.qmd            # Landing page with language selector
```

Translation notes:
- Drug names, statistical terms, R function names stay in English
- Explanatory text, learning objectives, exercise instructions → Traditional Chinese
- Variable names in code stay English (standard practice)

---

## Package Availability in WebR (To Verify)

| Package | Needed for | Status |
|---------|-----------|--------|
| base R | Everything | ✅ Works |
| stats | t.test, lm, glm | ✅ Works |
| graphics | base plots | ✅ Works |
| ggplot2 | Module 4 | ⚠️ Test needed |
| survival | Module 4.3 | ⚠️ Test needed |
| dplyr/tidyr | Optional enrichment | ⚠️ Test needed |

**Fallback plan:** If a package doesn't work in WebR, that lesson uses static code blocks with pre-rendered output, plus instructions for students to run locally in RStudio.

---

## Build Order

| Phase | What | Effort |
|-------|------|--------|
| 1 | Install Quarto + scaffold project | 15 min |
| 2 | Add WebR extension, build one demo page | 30 min |
| 3 | Create simulated dataset | 30 min |
| 4 | Module 1 (4 lessons) | 1–2 days |
| 5 | Module 2 (4 lessons) | 1–2 days |
| 6 | Module 3 (3 lessons) | 1–2 days |
| 7 | Module 4 (3 lessons) — test WebR packages | 2–3 days |
| 8 | Module 5 mini-project | 1 day |
| 9 | Custom theme + polish | 1 day |
| 10 | Deploy to GitHub Pages | 30 min |
| 11 | Phase 2: Chinese translation | 3–5 days |
