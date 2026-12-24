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

  the width of figures in inch, one value or one value for each figure

- fig_height:

  the height of figures in inch, one value or one value for each figure

- fig_format:

  the figure format defined in `r2rtf:::fig_format()`

- fig_align:

  the alignment of all figures, `"left"`, `"center"`, or `"right"`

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
