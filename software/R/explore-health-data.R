# Explore Children's Health Conditions Data
#
# Purpose : Load and summarize the NCHS children's health conditions dataset.
# Author  : (your name)
# Date    : (today's date)
# Input   : data/raw/Health_conditions_among_children_under_age_18,_by_selected_characteristics__United_States_20260505.csv
# Output  : Console summary (copy key numbers into your lab notes)
#
# Verification targets (run the script and confirm these match):
#   Total rows        : 2744
#   Unique conditions : 8
#   Rows with ESTIMATE: 2516

library(readr)
library(dplyr)

# ── 1. Load ──────────────────────────────────────────────────────────────────
dat <- read_csv(
  "data/raw/Health_conditions_among_children_under_age_18,_by_selected_characteristics__United_States_20260505.csv",
  show_col_types = FALSE
)

# ── 2. Basic dimensions ───────────────────────────────────────────────────────
cat("Total rows        :", nrow(dat), "\n")              # expected: 2744
cat("Total columns     :", ncol(dat), "\n")              # expected: 16

# ── 3. Column types as inferred by readr ─────────────────────────────────────
glimpse(dat)

# ── 4. Unique health conditions ───────────────────────────────────────────────
panels <- dat |> distinct(PANEL) |> arrange(PANEL)
cat("\nUnique conditions :", nrow(panels), "\n")          # expected: 8
print(panels)

# ── 5. Missing / suppressed estimates ────────────────────────────────────────
cat("\nRows with ESTIMATE:", sum(!is.na(dat$ESTIMATE)), "\n")  # expected: 2516
cat("Rows missing ESTIMATE:", sum(is.na(dat$ESTIMATE)), "\n")
cat("  of which flagged as suppressed ('...'):",
    sum(dat$FLAG == "..." & !is.na(dat$FLAG)), "\n")

# ── 6. Year range ─────────────────────────────────────────────────────────────
cat("\nYear intervals covered:\n")
dat |> distinct(YEAR) |> arrange(YEAR_NUM) |> print(n = Inf)
