# RTF Examples for AE Summary Count Tables

``` r

library(r2rtf)
library(dplyr)
library(tidyr)
```

## Example

This example shows how to create a simplified adverse events summary
table as below.

Clinical statistics are calculated from unrounded values. At the final
display boundary, `r2rtf:::format_fixed_ties_away()` applies
ties-away-from-zero rounding and then retains the requested number of
decimal places with fixed-point formatting.

### Step 1: Create data for RTF table

``` r

data(r2rtf_adae)
ae_t1 <- r2rtf_adae %>%
  group_by(TRTA) %>%
  mutate(n_subj = n_distinct(USUBJID)) %>%
  group_by(TRTA, AEDECOD) %>%
  summarise(
    n_ae = n_distinct(USUBJID),
    pct = n_ae / unique(n_subj) * 100
  ) %>%
  # only show AE terms with more than 5 subjects in one or more treatment groups.
  group_by(AEDECOD) %>%
  dplyr::filter(any(n_ae > 5)) %>%
  ungroup() %>%
  pivot_longer(cols = c(n_ae, pct), names_to = "var", values_to = "value") %>%
  unite(temp, TRTA, var) %>%
  pivot_wider(names_from = temp, values_from = value, values_fill = 0) %>%
  mutate(across(ends_with("_pct"), ~ r2rtf:::format_fixed_ties_away(.x, 2)))
```

    ## `summarise()` has regrouped the output.
    ## ℹ Summaries were computed grouped by TRTA and AEDECOD.
    ## ℹ Output is grouped by TRTA.
    ## ℹ Use `summarise(.groups = "drop_last")` to silence this message.
    ## ℹ Use `summarise(.by = c(TRTA, AEDECOD))` for per-operation grouping
    ##   (`?dplyr::dplyr_by`) instead.

``` r

knitr::kable(ae_t1)
```

| AEDECOD | Placebo_n_ae | Placebo_pct | Xanomeline High Dose_n_ae | Xanomeline High Dose_pct | Xanomeline Low Dose_n_ae | Xanomeline Low Dose_pct |
|:---|---:|:---|---:|:---|---:|:---|
| APPLICATION SITE DERMATITIS | 5 | 7.25 | 7 | 8.86 | 9 | 11.69 |
| APPLICATION SITE ERYTHEMA | 3 | 4.35 | 15 | 18.99 | 12 | 15.58 |
| APPLICATION SITE IRRITATION | 3 | 4.35 | 9 | 11.39 | 9 | 11.69 |
| APPLICATION SITE PRURITUS | 6 | 8.70 | 22 | 27.85 | 22 | 28.57 |
| APPLICATION SITE VESICLES | 1 | 1.45 | 6 | 7.59 | 4 | 5.19 |
| COUGH | 3 | 4.35 | 5 | 6.33 | 6 | 7.79 |
| DIARRHOEA | 9 | 13.04 | 4 | 5.06 | 5 | 6.49 |
| DIZZINESS | 2 | 2.90 | 12 | 15.19 | 8 | 10.39 |
| ERYTHEMA | 9 | 13.04 | 14 | 17.72 | 15 | 19.48 |
| HEADACHE | 7 | 10.14 | 6 | 7.59 | 3 | 3.90 |
| HYPERHIDROSIS | 2 | 2.90 | 8 | 10.13 | 4 | 5.19 |
| NASOPHARYNGITIS | 2 | 2.90 | 6 | 7.59 | 4 | 5.19 |
| NAUSEA | 3 | 4.35 | 6 | 7.59 | 3 | 3.90 |
| PRURITUS | 8 | 11.59 | 26 | 32.91 | 23 | 29.87 |
| RASH | 5 | 7.25 | 11 | 13.92 | 13 | 16.88 |
| SINUS BRADYCARDIA | 2 | 2.90 | 8 | 10.13 | 7 | 9.09 |
| SKIN IRRITATION | 3 | 4.35 | 5 | 6.33 | 6 | 7.79 |
| UPPER RESPIRATORY TRACT INFECTION | 6 | 8.70 | 3 | 3.80 | 1 | 1.30 |
| VOMITING | 3 | 4.35 | 7 | 8.86 | 3 | 3.90 |

### Step 2: Define table format

``` r

ae_tbl <- ae_t1 %>%
  rtf_title(
    "Analysis of Subjects With Specific Adverse Events",
    c(
      "(Incidence > 5 Subjects in One or More Treatment Groups)",
      "ASaT"
    )
  ) %>%
  rtf_colheader(" | Placebo | Drug High Dose | Drug Low Dose",
    col_rel_width = c(4, rep(2, 3))
  ) %>%
  rtf_colheader(" | n | (%) | n | (%) | n | (%)",
    col_rel_width = c(4, rep(1, 6)),
    border_top = c("", rep("single", 6)),
    border_left = c("single", rep(c("single", ""), 3))
  ) %>%
  rtf_body(
    col_rel_width = c(4, rep(1, 6)),
    text_justification = c("l", rep("c", 6)),
    border_left = c("single", rep(c("single", ""), 3))
  ) %>%
  rtf_footnote(c("{^\\dagger}This is footnote 1", "This is footnote 2"), ) %>%
  rtf_source("Source: xxx")
```

### Step 3: Output

``` r

# Output .rtf file
ae_tbl %>%
  rtf_encode() %>%
  write_rtf("rtf/ae_example.rtf")
```
