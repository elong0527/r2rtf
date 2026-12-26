# Add Table Body Attributes to the Table

Add Table Body Attributes to the Table

## Usage

``` r
rtf_body(
  tbl,
  col_rel_width = rep(1, ncol(tbl)),
  as_colheader = TRUE,
  border_left = "single",
  border_right = "single",
  border_top = NULL,
  border_bottom = NULL,
  border_first = "single",
  border_last = "single",
  border_color_left = NULL,
  border_color_right = NULL,
  border_color_top = NULL,
  border_color_bottom = NULL,
  border_color_first = NULL,
  border_color_last = NULL,
  border_width = 15,
  cell_height = 0.15,
  cell_justification = "c",
  cell_vertical_justification = "top",
  cell_nrow = NULL,
  text_font = 1,
  text_format = NULL,
  text_font_size = 9,
  text_color = NULL,
  text_background_color = NULL,
  text_justification = NULL,
  text_indent_first = 0,
  text_indent_left = 0,
  text_indent_right = 0,
  text_space = 1,
  text_space_before = 15,
  text_space_after = 15,
  text_convert = TRUE,
  group_by = NULL,
  page_by = NULL,
  new_page = FALSE,
  pageby_header = TRUE,
  pageby_row = "column",
  subline_by = NULL,
  last_row = TRUE,
  rows_per_page = NULL,
  text_hyphenation = FALSE
)
```

## Arguments

- tbl:

  A data frame. Columns are displayed as text. List, data frame, and
  multi-column matrix columns raise an error. Convert them to character
  first.

- col_rel_width:

  Relative column widths, for example `c(2, 1, 1)` for 2:1:1. A single
  value applies to all columns. Defaults to equal widths. You can omit
  the widths of `subline_by` and `page_by` columns. If
  `pageby_row = "column"`, a width of 0 hides the section header rows of
  a `page_by` column without changing its groups.

- as_colheader:

  Logical indicating whether to use the column names as the column
  header when
  [`rtf_colheader()`](https://merck.github.io/r2rtf/reference/rtf_colheader.md)
  does not define one. Default is `TRUE`.

- border_left:

  Left border type. To vary it by column, or by line of a footnote or
  source, use a character vector with one value per column or line, for
  example `c("single", "single", "single")`. Valid values are listed in
  `r2rtf:::border_type()$name`. The rtflite names `"dotted"`,
  `"dashed"`, `"small-dash"`, `"dash-dotted"`, and `"dash-dot-dotted"`
  are also accepted. LibreOffice does not render `"thick"`, `"triple"`,
  `"wavy"`, `"double-wavy"`, `"striped"`, or `"frame"` borders
  (affecting
  [`write_docx()`](https://merck.github.io/r2rtf/reference/write_docx.md),
  [`write_html()`](https://merck.github.io/r2rtf/reference/write_html.md),
  and
  [`write_pdf()`](https://merck.github.io/r2rtf/reference/write_pdf.md)).

- border_right:

  Right border type. To vary it by column, or by line of a footnote or
  source, use a character vector with one value per column or line, for
  example `c("single", "single", "single")`. Valid values are listed in
  `r2rtf:::border_type()$name`.

- border_top:

  Top border type. To vary it by column, or by line of a footnote or
  source, use a character vector with one value per column or line, for
  example `c("single", "single", "single")`. Valid values are listed in
  `r2rtf:::border_type()$name`. If it is the first row in a table for
  this page, the top border is set to `"double"`. Otherwise, the border
  is set to `"single"`.

- border_bottom:

  Bottom border type. To vary it by column, or by line of a footnote or
  source, use a character vector with one value per column or line, for
  example `c("single", "single", "single")`. Valid values are listed in
  `r2rtf:::border_type()$name`.

- border_first:

  Top border type of the first table body row on each page. `NULL` uses
  `border_top`. Without a column header, the first row of the table uses
  `border_first` of
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md).
  Valid values are listed in `r2rtf:::border_type()$name`.

- border_last:

  Bottom border type of the last table body row on each page. `NULL`
  uses `border_bottom`. The last row of the table uses `border_last` of
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md),
  unless a footnote or source is displayed below it as a table. Valid
  values are listed in `r2rtf:::border_type()$name`.

- border_color_left:

  Left border color. Defaults to `NULL` for black. To vary it by column,
  or by line of a footnote or source, use a character vector with one
  value per column or line, for example `c("white", "red", "blue")`.
  Valid values are listed in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html). Use
  `""` for no color.

- border_color_right:

  Right border color. Defaults to `NULL` for black. To vary it by
  column, or by line of a footnote or source, use a character vector
  with one value per column or line, for example
  `c("white", "red", "blue")`. Valid values are listed in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html). Use
  `""` for no color.

- border_color_top:

  Top border color. Defaults to `NULL` for black. To vary it by column,
  or by line of a footnote or source, use a character vector with one
  value per column or line, for example `c("white", "red", "blue")`.
  Valid values are listed in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html). Use
  `""` for no color.

- border_color_bottom:

  Bottom border color. Defaults to `NULL` for black. To vary it by
  column, or by line of a footnote or source, use a character vector
  with one value per column or line, for example
  `c("white", "red", "blue")`. Valid values are listed in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html). Use
  `""` for no color.

- border_color_first:

  First top border color of the whole table. Defaults to `NULL` for
  black. Valid values are listed in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html). Use
  `""` for no color.

- border_color_last:

  Last bottom border color of the whole table. Defaults to `NULL` for
  black. Valid values are listed in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html). Use
  `""` for no color.

- border_width:

  Border width in twips. Default is 15 (0.0104 inches).

- cell_height:

  Horizontal cell padding in inches (half on each side). Default is
  0.15. Row height is determined by text content. To make rows taller,
  adjust `text_space_before` and `text_space_after`, and set `cell_nrow`
  if needed for pagination.

- cell_justification:

  Justification type for cell. Valid values are `"l"`, `"c"`, and `"r"`.

- cell_vertical_justification:

  Vertical justification type for cell. Valid values are listed in
  `r2rtf:::vertical_justification()$type`. `"center"` is the same as
  `"middle"`.

- cell_nrow:

  Number of lines per row (or for the footnote or source) used for
  page-break calculations. Defaults to `NULL` to estimate line counts
  from text width. Line counts of `page_by` labels are always estimated.

- text_font:

  Text font type. Default is 1 for Times New Roman. To vary it by column
  or by line of text, use a numeric vector with one value per column or
  line, for example `c(1, 2, 3)`. Valid values are listed in
  `r2rtf:::font_type()$type`. For page-break calculations, r2rtf
  approximates text width using Times New Roman metrics for Calibri,
  Symbol, and SimSun, and Arial metrics for Helvetica, Georgia, and
  Cambria.

- text_format:

  Text format type. Defaults to `NULL` for normal text. Combine letters
  to combine formats, for example `"ub"` for bold and underlined text.
  To vary it by column or by line of text, use a character vector with
  one value per column or line, for example `c("i", "u", "ib")`. Valid
  letters are listed in `r2rtf:::font_format()$type`. Repeating a letter
  has no effect.

- text_font_size:

  Text font size. To vary it by column or by line of text, use a numeric
  vector with one value per column or line, for example `c(9, 20, 40)`.

- text_color:

  Text color. Defaults to `NULL` for black. To vary it by column or by
  line of text, use a character vector with one value per column or
  line, for example `c("white", "red", "blue")`. Valid values are listed
  in [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html).
  Use `""` for no color.

- text_background_color:

  Text background color. Defaults to `NULL` for white. To vary it by
  column or by line of text, use a character vector with one value per
  column or line, for example `c("white", "red", "blue")`. Valid values
  are listed in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html). Use
  `""` for no color.

- text_justification:

  Justification type for text. Defaults to `NULL` for left justification
  of `page_by` and `subline_by` columns and center justification of all
  other columns. To vary it by column, use a character vector with one
  value per column, for example `c("c", "l", "r")`. Valid values are
  listed in `r2rtf:::justification()$type`.

- text_indent_first:

  A value of text indent in first line. The unit is twip.

- text_indent_left:

  A value of text left indent. The unit is twip.

- text_indent_right:

  A value of text right indent. The unit is twip.

- text_space:

  Line spacing. Valid values are 1 (single, the default), 1.5, and 2
  (double).

- text_space_before:

  Line space before a paragraph in twips.

- text_space_after:

  Line space after a paragraph in twips.

- text_convert:

  Logical indicating whether to convert LaTeX commands (such as
  `"\\alpha"`) and the shortcuts `^`, `_`, `>=`, and `<=`. See the "Text
  conversion" section of `rtf_body()` for details and escaping rules.

- group_by:

  A character vector of variable names in `tbl`.

- page_by:

  Column names in a character vector to group by table in sections.

- new_page:

  A boolean value to indicate whether to separate grouped table into
  pages by sections. Default is `FALSE`.

- pageby_header:

  Logical indicating whether to repeat `page_by` section header rows at
  the top of each page. Default is `TRUE`. If `FALSE`, they appear only
  on the first page of each group. The special `page_by` value `"-----"`
  hides the section header row of its group. You can use it in any
  `page_by` variable, and in groups that are not adjacent. If
  `pageby_row = "first_row"`, the first record of such a group stays in
  the table body.

- pageby_row:

  The row that starts each `page_by` section. Valid values are
  `"column"` for a row with the value of the `page_by` variable, and
  `"first_row"` for the first record of the section, with the columns of
  the table. If a record comes first for several `page_by` variables, it
  is displayed once. That row repeats on subsequent pages of the
  outermost section that it starts.

- subline_by:

  Column names in a character vector to subline by table in sections.

- last_row:

  Deprecated. This argument has no effect.

- rows_per_page:

  Number of table body rows per page. For example, `c(5, 6)` displays
  the first 5 rows on page 1 and the next 6 rows on page 2. The last
  value applies to all remaining pages. Defaults to `NULL` to define
  pages by `nrow` in
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md).
  Otherwise, `nrow` does not split pages, and r2rtf warns if any page
  exceeds `nrow` lines.

  A page also ends at the end of a section if `new_page = TRUE` or
  `subline_by` is used. Section header rows of `page_by` are not
  counted, including the first row of each section if
  `pageby_row = "first_row"`. A list of tables can use this argument
  only if one table is displayed.

- text_hyphenation:

  Logical indicating whether to enable hyphenation. Default is `FALSE`.
  To vary it by column, use a logical vector with one value per column.
  Text of `subline_by` is always hyphenated.

## Value

the same data frame `tbl` with additional attributes for table body

## Details

A zero-row data frame renders as one page with the column header, title,
footnote, and source.

Values changed after `rtf_body()`, for example with
`tbl$n[1] <- "11 (*)"`, are displayed. Add or remove rows and columns
before calling `rtf_body()`.

Arguments for text and cell borders take a single value, one value per
column of `tbl`, or one value per cell (a matrix with the dimensions of
`tbl`, or a vector in row order). Columns in `page_by`, `subline_by`,
and `group_by` also need a value. `cell_height` and `cell_justification`
take a single value or one value per row, and `text_space` takes a
single value. Passing any other length raises an error.

## Text conversion

If `text_convert = TRUE`, r2rtf converts LaTeX commands and the
shortcuts `^`, `_`, `>=`, and `<=`. If `text_convert = FALSE`, they
appear literally, and line breaks become spaces.

- Only complete command names are converted. Use braces for a symbol
  before a letter, as in `"{\\dagger}a"`. Units can follow the micro
  sign, as in `"\\mug/mL"`.

- RTF control words for characters, paragraphs, and table rows, such as
  `"\\line"`, always take effect.

- All other backslashes and braces appear literally, as in the path
  `"C:\\data"`.

- To display a backslash before a command name, control word, tilde, or
  hyphen, write `"\\\\"`, as in `"C:\\\\in"`. Otherwise, `"\\~"` is a
  non-breaking space and `"\\-"` is a soft hyphen.

- To display an underscore or caret, write `"\\_"` or `"\\^"` (for
  example, `"SITE\\_0011"`) if `text_convert = TRUE`. If
  `text_convert = FALSE`, omit the backslash, because `"\\_"` is a
  non-breaking hyphen.

## Specification

The contents of this section are shown in PDF user manual only.

## Examples

``` r
library(dplyr) # required to run examples
#> 
#> Attaching package: ‘dplyr’
#> The following objects are masked from ‘package:stats’:
#> 
#>     filter, lag
#> The following objects are masked from ‘package:base’:
#> 
#>     intersect, setdiff, setequal, union
data(r2rtf_tbl1)
r2rtf_tbl1 %>%
  rtf_body(
    col_rel_width = c(3, 1, 3, 1, 3, 1, 3, 5),
    text_justification = c("l", rep("c", 7))
  ) %>%
  attributes()
#> $names
#> [1] "Trt"   "N1"    "Mean1" "N2"    "Mean2" "N3"    "Mean3" "CI"   
#> 
#> $row.names
#> [1] 1 2
#> 
#> $page
#> $page$width
#> [1] 8.5
#> 
#> $page$height
#> [1] 11
#> 
#> $page$orientation
#> [1] "portrait"
#> 
#> $page$margin
#> [1] 1.25000 1.00000 1.75000 1.25000 1.75000 1.00625
#> 
#> $page$nrow
#> [1] 40
#> 
#> $page$col_width
#> [1] 6.25
#> 
#> $page$border_first
#> [1] "double"
#> 
#> $page$border_last
#> [1] "double"
#> 
#> $page$page_title
#> [1] "all"
#> 
#> $page$page_footnote
#> [1] "last"
#> 
#> $page$page_source
#> [1] "last"
#> 
#> $page$use_color
#> [1] FALSE
#> 
#> $page$use_i18n
#> [1] FALSE
#> 
#> 
#> $rtf_colheader
#> $rtf_colheader[[1]]
#>    X1 X2    X3 X4    X5 X6    X7 X8
#> 1 Trt N1 Mean1 N2 Mean2 N3 Mean3 CI
#> 
#> 
#> $class
#> [1] "data.frame" "rtf_text"   "rtf_border"
#> 
#> $text_font
#>      [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
#> [1,]    1    1    1    1    1    1    1    1
#> [2,]    1    1    1    1    1    1    1    1
#> 
#> $text_font_size
#>      [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
#> [1,]    9    9    9    9    9    9    9    9
#> [2,]    9    9    9    9    9    9    9    9
#> 
#> $text_justification
#>      [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
#> [1,] "l"  "c"  "c"  "c"  "c"  "c"  "c"  "c" 
#> [2,] "l"  "c"  "c"  "c"  "c"  "c"  "c"  "c" 
#> 
#> $text_space
#> [1] 1
#> 
#> $text_space_before
#> [1] 15
#> 
#> $text_space_after
#> [1] 15
#> 
#> $text_indent_first
#>      [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
#> [1,]    0    0    0    0    0    0    0    0
#> [2,]    0    0    0    0    0    0    0    0
#> 
#> $text_indent_left
#>      [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
#> [1,]    0    0    0    0    0    0    0    0
#> [2,]    0    0    0    0    0    0    0    0
#> 
#> $text_indent_right
#>      [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
#> [1,]    0    0    0    0    0    0    0    0
#> [2,]    0    0    0    0    0    0    0    0
#> 
#> $text_new_page
#> [1] FALSE
#> 
#> $text_hyphenation
#> [1] FALSE
#> 
#> $text_convert
#>      [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
#> [1,] TRUE TRUE TRUE TRUE TRUE TRUE TRUE TRUE
#> [2,] TRUE TRUE TRUE TRUE TRUE TRUE TRUE TRUE
#> 
#> $use_i18n
#> [1] FALSE
#> 
#> $strwidth
#>          [,1]  [,2]  [,3]  [,4]     [,5]  [,6]     [,7]     [,8]
#> [1,] 0.579875 0.125 0.552 0.125 0.531125 0.125 0.531125 0.895625
#> [2,] 0.395750 0.125 0.552 0.125 0.531125 0.125 0.531125 0.958125
#> 
#> $use_color
#> [1] FALSE
#> 
#> $border_top
#>      [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
#> [1,] ""   ""   ""   ""   ""   ""   ""   ""  
#> [2,] ""   ""   ""   ""   ""   ""   ""   ""  
#> 
#> $border_left
#>      [,1]     [,2]     [,3]     [,4]     [,5]     [,6]     [,7]     [,8]    
#> [1,] "single" "single" "single" "single" "single" "single" "single" "single"
#> [2,] "single" "single" "single" "single" "single" "single" "single" "single"
#> 
#> $border_right
#>      [,1]     [,2]     [,3]     [,4]     [,5]     [,6]     [,7]     [,8]    
#> [1,] "single" "single" "single" "single" "single" "single" "single" "single"
#> [2,] "single" "single" "single" "single" "single" "single" "single" "single"
#> 
#> $border_bottom
#>      [,1] [,2] [,3] [,4] [,5] [,6] [,7] [,8]
#> [1,] ""   ""   ""   ""   ""   ""   ""   ""  
#> [2,] ""   ""   ""   ""   ""   ""   ""   ""  
#> 
#> $border_first
#>      [,1]     [,2]     [,3]     [,4]     [,5]     [,6]     [,7]     [,8]    
#> [1,] "single" "single" "single" "single" "single" "single" "single" "single"
#> [2,] "single" "single" "single" "single" "single" "single" "single" "single"
#> 
#> $border_last
#>      [,1]     [,2]     [,3]     [,4]     [,5]     [,6]     [,7]     [,8]    
#> [1,] "single" "single" "single" "single" "single" "single" "single" "single"
#> [2,] "single" "single" "single" "single" "single" "single" "single" "single"
#> 
#> $border_width
#> [1] 15
#> 
#> $cell_height
#> [1] 0.15
#> 
#> $cell_justification
#> [1] "c"
#> 
#> $cell_vertical_justification
#> [1] "top"
#> 
#> $col_rel_width
#> [1] 3 1 3 1 3 1 3 5
#> 
#> $last_row
#> [1] TRUE
#> 
#> $rtf_by_subline
#> $rtf_by_subline$new_page
#> [1] FALSE
#> 
#> $rtf_by_subline$by_var
#> NULL
#> 
#> $rtf_by_subline$id
#> NULL
#> 
#> 
#> $rtf_pageby
#> $rtf_pageby$new_page
#> [1] FALSE
#> 
#> $rtf_pageby$by_var
#> NULL
#> 
#> $rtf_pageby$id
#> NULL
#> 
#> 
#> $rtf_body_value
#> $rtf_body_value$value
#> $rtf_body_value$value[[1]]
#> [1] "Study Drug" "Placebo"   
#> 
#> $rtf_body_value$value[[2]]
#> [1] "61" "70"
#> 
#> $rtf_body_value$value[[3]]
#> [1] "16.6 (4.41)" "18.4 (6.34)"
#> 
#> $rtf_body_value$value[[4]]
#> [1] "61" "70"
#> 
#> $rtf_body_value$value[[5]]
#> [1] "-6.6 (5.95)" "-9.0 (7.04)"
#> 
#> $rtf_body_value$value[[6]]
#> [1] "61" "70"
#> 
#> $rtf_body_value$value[[7]]
#> [1] "-7.0 (9.16)" "-8.7 (8.54)"
#> 
#> $rtf_body_value$value[[8]]
#> [1] "-7.0 (-8.58, -5.38)"  "-8.7 (-10.17, -7.18)"
#> 
#> 
#> $rtf_body_value$name
#> [1] "Trt"   "N1"    "Mean1" "N2"    "Mean2" "N3"    "Mean3" "CI"   
#> 
#> $rtf_body_value$row
#> [1] "1" "2"
#> 
#> $rtf_body_value$rows_per_page
#> NULL
#> 
#> 

# Display the first 2 rows on page 1 and the next 4 rows on page 2
r2rtf_tbl1[1:6, ] %>%
  rtf_body(rows_per_page = c(2, 4)) %>%
  rtf_encode() %>%
  write_rtf(file.path(tempdir(), "rows_per_page.rtf"))
```
