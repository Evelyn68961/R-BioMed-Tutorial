# ============================================================
# Generate Simulated Clinical Trial Dataset
# For: R for Biomedical Research tutorial website
# ============================================================
# Run this once in RStudio to create clinical_trial.csv
# This dataset is used across ALL tutorial modules.
# ============================================================

set.seed(42)  # Reproducibility

n <- 200

# --- Demographics ---
patient_id <- 1:n
age <- round(rnorm(n, mean = 62, sd = 10))
age <- pmax(40, pmin(85, age))  # Clamp to 40-85

sex <- sample(c("M", "F"), n, replace = TRUE, prob = c(0.52, 0.48))

bmi <- round(rnorm(n, mean = 27, sd = 4.5), 1)
bmi <- pmax(18, pmin(42, bmi))

smoking <- sample(
  c("never", "former", "current"), n,
  replace = TRUE, prob = c(0.45, 0.35, 0.20)
)

# --- Treatment assignment (1:1 randomization) ---
treatment <- rep(c("drug", "placebo"), each = n / 2)
treatment <- sample(treatment)  # Shuffle

# --- Baseline SBP ---
# Slightly higher in older patients
sbp_baseline <- round(120 + (age - 50) * 0.4 + rnorm(n, 0, 12))
sbp_baseline <- pmax(110, pmin(185, sbp_baseline))

# --- 6-month SBP (primary continuous outcome) ---
# Drug group: ~8 mmHg reduction on average
# Placebo group: ~2 mmHg reduction (regression to mean)
drug_effect <- ifelse(treatment == "drug", -8, -2)
sbp_6mo <- round(sbp_baseline + drug_effect + rnorm(n, 0, 8))

# --- Adverse event (binary outcome) ---
# Higher in drug group (10% vs 5%), modified by age
ae_prob <- ifelse(treatment == "drug", 0.10, 0.05)
ae_prob <- ae_prob + (age - 60) * 0.002  # Older = slightly more AEs
ae_prob <- pmax(0.01, pmin(0.30, ae_prob))
adverse_event <- rbinom(n, 1, ae_prob) == 1

# --- Time-to-event data (for survival analysis) ---
# Simulate Weibull survival times
shape <- 1.2
scale_control <- 36   # months
scale_drug <- 48       # months (drug delays events)

scale <- ifelse(treatment == "drug", scale_drug, scale_control)
time_to_event_raw <- rweibull(n, shape = shape, scale = scale)

# Censoring at 24 months (study duration)
max_followup <- 24
event <- time_to_event_raw <= max_followup
time_to_event <- round(pmin(time_to_event_raw, max_followup), 1)

# --- Introduce some missing values (realistic) ---
# ~5% missing in BMI and 6-month SBP (dropout/lost to follow-up)
missing_bmi <- sample(1:n, round(n * 0.05))
missing_sbp6 <- sample(1:n, round(n * 0.05))

bmi_with_na <- bmi
bmi_with_na[missing_bmi] <- NA

sbp_6mo_with_na <- sbp_6mo
sbp_6mo_with_na[missing_sbp6] <- NA

# --- Assemble data frame ---
clinical_trial <- data.frame(
  patient_id    = patient_id,
  age           = age,
  sex           = sex,
  bmi           = bmi_with_na,
  smoking       = smoking,
  treatment     = treatment,
  sbp_baseline  = sbp_baseline,
  sbp_6mo       = sbp_6mo_with_na,
  adverse_event = adverse_event,
  time_to_event = time_to_event,
  event         = event
)

# --- Save ---
write.csv(clinical_trial, "clinical_trial.csv", row.names = FALSE)

cat("Dataset created: clinical_trial.csv\n")
cat("Dimensions:", nrow(clinical_trial), "x", ncol(clinical_trial), "\n\n")

# --- Quick verification ---
cat("=== Summary ===\n")
cat("Treatment groups:", table(clinical_trial$treatment), "\n")
cat("Mean age:", round(mean(clinical_trial$age), 1), "\n")
cat("Sex (M/F):", table(clinical_trial$sex), "\n")
cat("Mean baseline SBP:", round(mean(clinical_trial$sbp_baseline), 1), "\n")
cat("Missing BMI:", sum(is.na(clinical_trial$bmi)), "\n")
cat("Missing SBP 6mo:", sum(is.na(clinical_trial$sbp_6mo)), "\n")
cat("Adverse events:", sum(clinical_trial$adverse_event), "/", n, "\n")
cat("Events (survival):", sum(clinical_trial$event), "/", n, "\n")

# --- Quick check: does the drug effect show up? ---
cat("\n=== Drug effect check ===\n")
drug_change <- with(
  clinical_trial[clinical_trial$treatment == "drug", ],
  mean(sbp_6mo - sbp_baseline, na.rm = TRUE)
)
placebo_change <- with(
  clinical_trial[clinical_trial$treatment == "placebo", ],
  mean(sbp_6mo - sbp_baseline, na.rm = TRUE)
)
cat("Drug group SBP change:", round(drug_change, 1), "mmHg\n")
cat("Placebo group SBP change:", round(placebo_change, 1), "mmHg\n")
cat("Difference:", round(drug_change - placebo_change, 1), "mmHg\n")
