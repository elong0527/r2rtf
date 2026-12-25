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

  A data frame. The columns are displayed as text. A column that is a
  list, a data frame, or a matrix with several columns is an error.
  Convert it to text first.

- col_rel_width:

  Column relative width in a vector e.g. c(2,1,1) refers to 2:1:1. A
  single value is used for all columns. The width of columns in
  `subline_by` and `page_by` can be left out. If the width of a
  `page_by` column is 0, the row above each group with its value is not
  displayed (if `pageby_row = "column"`), and the groups do not change.
  Default is NULL for equal column width.

- as_colheader:

  A boolean value to indicate whether to add default column header to
  the table. Default is TRUE to use data frame column names as column
  header, if there is no column header from
  [`rtf_colheader()`](https://merck.github.io/r2rtf/reference/rtf_colheader.md).

- border_left:

  Left border type. To vary left border by column or by line of a
  footnote or source, use character vector with length of vector equal
  to number of columns or lines e.g. c("single","single","single"). All
  possible input can be found in `r2rtf:::border_type()$name`. The names
  "dotted", "dashed", "small-dash", "dash-dotted", and "dash-dot-dotted"
  of the Python package rtflite are also accepted. LibreOffice 24.2,
  which
  [`write_docx()`](https://merck.github.io/r2rtf/reference/write_docx.md),
  [`write_html()`](https://merck.github.io/r2rtf/reference/write_html.md),
  and
  [`write_pdf()`](https://merck.github.io/r2rtf/reference/write_pdf.md)
  use, does not display "thick", "triple", "wavy", "double-wavy",
  "striped", and "frame".

- border_right:

  Right border type. To vary right border by column or by line of a
  footnote or source, use character vector with length of vector equal
  to number of columns or lines e.g. c("single","single","single"). All
  possible input can be found in `r2rtf:::border_type()$name`.

- border_top:

  Top border type. To vary top border by column or by line of a footnote
  or source, use character vector with length of vector equal to number
  of columns or lines e.g. c("single","single","single"). If it is the
  first row in a table for this page, the top border is set to "double"
  otherwise the border is set to "single". All possible input can be
  found in `r2rtf:::border_type()$name`.

- border_bottom:

  Bottom border type. To vary bottom border by column or by line of a
  footnote or source, use character vector with length of vector equal
  to number of columns or lines e.g. c("single","single","single"). All
  possible input can be found in `r2rtf:::border_type()$name`.

- border_first:

  Top border type of the first row of the table body in each page.
  `NULL` is the same as `border_top`. If there is no column header, the
  first row of the table has `border_first` of
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md).
  All possible input can be found in `r2rtf:::border_type()$name`.

- border_last:

  Bottom border type of the last row of the table body in each page.
  `NULL` is the same as `border_bottom`. The last row of the table has
  `border_last` of
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md),
  unless a footnote or source is displayed below it as a table. All
  possible input can be found in `r2rtf:::border_type()$name`.

- border_color_left:

  Left border color type. Default is NULL for black. To vary left border
  color by column or by line of a footnote or source, use character
  vector with length of vector equal to number of columns or lines e.g.
  c("white","red","blue"). All possible input can be found in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html), or
  `""` for no color.

- border_color_right:

  Right border color type. Default is NULL for black. To vary right
  border color by column or by line of a footnote or source, use
  character vector with length of vector equal to number of columns or
  lines e.g. c("white","red","blue"). All possible input can be found in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html), or
  `""` for no color.

- border_color_top:

  Top border color type. Default is NULL for black. To vary top border
  color by column or by line of a footnote or source, use character
  vector with length of vector equal to number of columns or lines e.g.
  c("white","red","blue"). All possible input can be found in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html), or
  `""` for no color.

- border_color_bottom:

  Bottom border color type. Default is NULL for black. To vary bottom
  border color by column or by line of a footnote or source, use
  character vector with length of vector equal to number of columns or
  lines e.g. c("white","red","blue"). All possible input can be found in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html), or
  `""` for no color.

- border_color_first:

  First top border color type of the whole table. Default is NULL for
  black. All possible input can be found in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html), or
  `""` for no color.

- border_color_last:

  Last bottom border color type of the whole table. Default is NULL for
  black. All possible input can be found in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html), or
  `""` for no color.

- border_width:

  Border width in twips. Default is 15 for 0.0104 inch.

- cell_height:

  Space between the text of neighboring cells in inches, with one half
  on each side of a cell. Default is 0.15 for 0.15 inch. It is not the
  height of the row, which is defined by its text. Use
  `text_space_before` and `text_space_after` for higher rows, and
  `cell_nrow`, because page breaks do not count this space.

- cell_justification:

  Justification type for cell. All possible input are "l", "c", and "r".

- cell_vertical_justification:

  Vertical justification type for cell. All possible input can be found
  in `r2rtf:::vertical_justification()$type`. The name "center" is the
  same as "middle".

- cell_nrow:

  The number of lines of each row, or of the footnote or source, that is
  used to define page breaks. Default is NULL for the number of lines
  calculated from the width of the text. The lines of `page_by` labels
  are always calculated.

- text_font:

  Text font type. Default is 1 for Times New Roman. To vary text font
  type by column or by line of text, use numeric vector with length of
  vector equal to number of columns or lines e.g. c(1,2,3).All possible
  input can be found in `r2rtf:::font_type()$type`. The width of text,
  which is used for page breaks, is measured with Times New Roman for
  Calibri, Symbol, and SimSun, and with Arial for Helvetica, Georgia,
  and Cambria.

- text_format:

  Text format type. Default is NULL for normal. Combination of format
  type are permitted as input for e.g. "ub" for bold and underlined
  text. To vary text format by column or by line of text, use character
  vector with length of vector equal to number of columns or lines e.g.
  c("i","u","ib"). All possible input can be found in
  `r2rtf:::font_format()$type`. A letter that is repeated has no effect.

- text_font_size:

  Text font size. To vary text font size by column or by line of text,
  use numeric vector with length of vector equal to number of columns or
  lines e.g. c(9,20,40).

- text_color:

  Text color type. Default is NULL for black. To vary text color by
  column or by line of text, use character vector with length of vector
  equal to number of columns or lines e.g. c("white","red","blue"). All
  possible input can be found in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html), or
  `""` for no color.

- text_background_color:

  Text background color type. Default is NULL for white. To vary text
  color by column or by line of text, use character vector with length
  of vector equal to number of columns or lines e.g.
  c("white","red","blue"). All possible input can be found in
  [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html), or
  `""` for no color.

- text_justification:

  Justification type for text. Default is NULL for center justification,
  and left justification for the columns in `page_by` and `subline_by`.
  To vary text justification by column, use character vector with length
  of vector equal to number of columns e.g. c("c","l","r"). All possible
  input can be found in `r2rtf:::justification()$type`.

- text_indent_first:

  A value of text indent in first line. The unit is twip.

- text_indent_left:

  A value of text left indent. The unit is twip.

- text_indent_right:

  A value of text right indent. The unit is twip.

- text_space:

  Line space. All possible input are 1 (single, the default), 1.5, and 2
  (double).

- text_space_before:

  Line space before a paragraph in twips.

- text_space_after:

  Line space after a paragraph in twips.

- text_convert:

  A logical value to convert LaTeX commands, such as `"\\alpha"` and
  `"\\bar{x}"`, and the shortcuts `^`, `_`, `>=`, and `<=`. If it is
  `FALSE`, a line break is displayed as a space. Only complete names of
  commands are converted, so write `"{\\dagger}a"` for a symbol before a
  letter. Units can follow the micro sign, as in `"\\mug/mL"`. RTF
  control words for characters, paragraphs, and table rows, such as
  `"\\line"`, are always used. Other backslashes and braces are
  displayed as they are, for example in the path `"C:\\data"`. Write
  `"\\\\"` in a string for a backslash before the name of a command or
  control word, as in `"C:\\\\in"`, or before a tilde or hyphen, because
  `"\\~"` and `"\\-"` are the RTF code of a space without line break and
  of an optional hyphen. If `text_convert` is `TRUE`, write `"\\_"` or
  `"\\^"` (for example, `"SITE\\_0011"`) for a literal underscore or
  caret. If it is `FALSE`, write them without a backslash, because
  `"\\_"` is the RTF code of a hyphen without line break then. The path
  `C:\_macros` is `"C:\\\\_macros"` in this case.

- group_by:

  A character vector of variable names in `tbl`.

- page_by:

  Column names in a character vector to group by table in sections.

- new_page:

  A boolean value to indicate whether to separate grouped table into
  pages by sections. Default is FALSE.

- pageby_header:

  A boolean value to display `pageby` header at the beginning of each
  page. Default is `TRUE`. If the value is `FALSE`, the `pageby` header
  is displayed in the first page of the `pageby` group. The special
  `pageby` value `"-----"` is to avoid displaying a `pageby` header for
  this group. It can be used in each variable of `page_by`, and in
  groups that are not next to each other. If `pageby_row = "first_row"`,
  the first record of the group stays in the table body.

- pageby_row:

  The row that starts each section of `page_by`. Possible input are
  `"column"` for a row with the value of the `page_by` variable, or
  `"first_row"` for the first record of the section, with the columns of
  the table. If a record is the first one for several `page_by`
  variables, it is displayed once. It is repeated in the next pages of
  the outermost section that it starts.

- subline_by:

  Column names in a character vector to subline by table in sections.

- last_row:

  Deprecated, this argument has no effect. A boolean value to indicate
  whether the table contains the last row of the final table.

- rows_per_page:

  A numeric vector of the number of table body rows in each page. For
  example, `c(5, 6)` displays the first 5 rows in page 1 and the next 6
  rows in page 2. The last value is used for all remaining pages. A page
  also ends at the end of a section if `new_page = TRUE` or `subline_by`
  is used. Section rows of `page_by` are not counted, including the
  first row of each section if `pageby_row = "first_row"`. Default is
  NULL to define pages by `nrow` in
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md).
  If the value is not NULL, `nrow` does not split pages, and there is a
  warning for pages with more lines than `nrow`. In a list of tables, it
  can only be used if one table is displayed. Tables without rows and
  column header are not displayed.

- text_hyphenation:

  A logical value to control whether display text linked with
  hyphenation. Default is FALSE. To vary it by column, use a logical
  vector with one value for each column. The text of `subline_by` always
  has hyphenation.

## Value

the same data frame `tbl` with additional attributes for table body

## Details

A table without rows has one page with the column header, title,
footnote, and source.

Values that are changed after `rtf_body()`, for example with
`tbl$n[1] <- "11 (*)"`, are displayed. Add or remove rows and columns
before `rtf_body()`.

All arguments for text and borders of cells have one value, one value
for each column of `tbl`, or one value for each cell. The values for
each cell are a matrix with the dimension of `tbl`, or a vector in the
order of the rows. The columns in `page_by`, `subline_by`, and
`group_by` also need a value. `cell_height` and `cell_justification`
have one value, or one value for each row, and `text_space` has one
value. Any other number of values is an error.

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

# Display the first 2 rows in page 1 and the next 4 rows in page 2
r2rtf_tbl1[1:6, ] %>%
  rtf_body(rows_per_page = c(2, 4)) %>%
  rtf_encode() %>%
  write_rtf(file.path(tempdir(), "rows_per_page.rtf"))
```
