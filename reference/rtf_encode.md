# Render to RTF Encoding

This function extracts table/figure attributes and render to RTF
encoding that is ready to save to an RTF file.

## Usage

``` r
rtf_encode(
  tbl,
  doc_type = "table",
  page_title = "all",
  page_footnote = "last",
  page_source = "last",
  verbose = FALSE
)
```

## Arguments

- tbl:

  A data frame for a table, a list of data frames for stacked tables, or
  a list of binary strings for figures. In a list of data frames, a
  table without a title and subline inherits them from the preceding
  table. The title and subline appear on each page, and above each table
  with a different title or subline. Passing `NULL` emits a warning and
  returns an empty RTF document.

- doc_type:

  The doc_type of input, default is table.

- page_title:

  Pages that display the title: `"all"` (default), `"first"`, or
  `"last"`.

- page_footnote:

  Pages that display the footnote: `"last"` (default), `"first"`, or
  `"all"`.

- page_source:

  Pages that display the data source: `"last"` (default), `"first"`, or
  `"all"`.

- verbose:

  a boolean value to return more details of RTF encoding.

## Value

A list of character strings with RTF code: `start`, `body`, and `end`.
For a table with `verbose = TRUE`, the list has more items for the parts
of the document.

## Specification

The contents of this section are shown in PDF user manual only.

## Examples

``` r

library(dplyr) # required to run examples

# Example 1
head(iris) %>%
  rtf_body() %>%
  rtf_encode() %>%
  write_rtf(file = file.path(tempdir(), "table1.rtf"))

# Example 2
if (FALSE) { # \dontrun{
library(dplyr) # required to run examples
file <- file.path(tempdir(), "figure1.png")
png(file)
plot(1:10)
dev.off()

# Read in PNG file in binary format
rtf_read_figure(file) %>%
  rtf_figure() %>%
  rtf_encode(doc_type = "figure") %>%
  write_rtf(file = file.path(tempdir(), "figure1.rtf"))
} # }
# Example 3

## convert tbl_1 to the table body. Add title, subtitle, two table
## headers, and footnotes to the table body.
data(r2rtf_tbl2)
## convert r2rtf_tbl2 to the table body. Add a table column header to table body.
t2 <- r2rtf_tbl2 %>%
  rtf_colheader(
    colheader = "Pairwise Comparison |
                   Difference in LS Mean(95% CI)\\dagger | p-Value",
    text_justification = c("l", "c", "c")
  ) %>%
  rtf_body(
    col_rel_width = c(8, 7, 5),
    text_justification = c("l", "c", "c")
  )
# concatenate a list of table and save to an RTF file
t2 %>%
  rtf_encode() %>%
  write_rtf(file.path(tempdir(), "table2.rtf"))
```
