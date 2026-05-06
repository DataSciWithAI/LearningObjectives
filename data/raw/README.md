# Raw Data — Children's Health Conditions

## File

`Health_conditions_among_children_under_age_18,_by_selected_characteristics__United_States_20260505.csv`

## Source

**Dataset title:** Health conditions among children under age 18, by selected characteristics — United States  
**Originating agency:** National Center for Health Statistics (NCHS), U.S. Centers for Disease Control and Prevention  
**Access URL:** <https://www.cdc.gov/nchs/hus/data-finder.htm>  
**Download date:** 2026-05-05  
**License:** U.S. Government public domain (no restrictions on use or redistribution)

## Structure

| Property | Value |
|----------|-------|
| Format | CSV (comma-separated values, all fields quoted) |
| Rows | 2,744 (excluding the header row) |
| Columns | 16 |
| Time span | Multi-year intervals from 1997–1999 through 2016–2018 |
| Geographic coverage | United States (national estimates) |

The 16 columns are documented in full in `codebook-children-health.md` (to be created in Exercise 2).

## Known issues

- **`YEAR` is stored as a text range** (e.g., `"2007-2009"`), not a numeric value. It must be parsed before numerical or chronological analysis.
- **`ESTIMATE` and `SE` are blank for 228 rows**; 108 of those rows carry `FLAG = "..."` indicating suppression for statistical reliability. The remaining blank rows have no flag and should be investigated before analysis.
- **`INDICATOR` is constant** across all rows (`"Health conditions among children under age 18"`); it can be dropped after confirming this is true for the entire file.
- **`STUB_LABEL_NUM`** contains decimal composite keys (e.g., `1.1`, `1.22`) that encode hierarchy; do not treat as continuous numbers.

## Do not modify this file

Files in `data/raw/` represent the **original, unmodified** source data. Any cleaning, recoding, or subsetting should produce a new file in `data/processed/` with a corresponding script in `software/R/` or `software/python/`.
