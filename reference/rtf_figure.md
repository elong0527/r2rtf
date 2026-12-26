# Add Figure Attributes

Add Figure Attributes

## Usage

``` r
rtf_figure(
  tbl,
  fig_width = 5,
  fig_height = 5,
  fig_format = NULL,
  fig_align = "center"
)
```

## Arguments

- tbl:

  The figures from
  [`rtf_read_figure()`](https://merck.github.io/r2rtf/reference/rtf_read_figure.md).

- fig_width:

  Width of the figures in inches. Use one value for all figures, or one
  value per figure.

- fig_height:

  Height of the figures in inches. Use one value for all figures, or one
  value per figure.

- fig_format:

  Figure format, as listed in `r2rtf:::fig_format()`.

- fig_align:

  Alignment of all figures: `"center"` (default), `"left"`, or
  `"right"`.

## Value

the same data frame `tbl` with additional attributes for figure body

## Specification

The contents of this section are shown in PDF user manual only.

## Examples

``` r
if (FALSE) { # \dontrun{
library(dplyr) # required to run examples
file <- file.path(tempdir(), "figure1.png")
png(file)
plot(1:10)
dev.off()

# Read in PNG file in binary format
rtf_read_figure(file) %>%
  rtf_figure() %>%
  attributes()
} # }
```
