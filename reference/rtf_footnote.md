# Add Footnote Attributes to Table

Add Footnote Attributes to Table

## Usage

``` r
rtf_footnote(
  tbl,
  footnote = "",
  border_left = "single",
  border_right = "single",
  border_top = "",
  border_bottom = "single",
  border_color_left = NULL,
  border_color_right = NULL,
  border_color_top = NULL,
  border_color_bottom = NULL,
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
  text_justification = "l",
  text_indent_first = 0,
  text_indent_left = 0,
  text_indent_right = 0,
  text_indent_reference = "table",
  text_space = 1,
  text_space_before = 15,
  text_space_after = 15,
  text_convert = TRUE,
  as_table = TRUE,
  text_hyphenation = !as_table
)
```

## Arguments

- tbl:

  A data frame.

- footnote:

  A vector of character for footnote text. Each value is a separate
  line. A missing value is an error. There is no footnote if the vector
  has no values. A footnote of an earlier call is not removed.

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

  Justification type for text. The default value is in the usage above.
  To vary text justification by column or by line of text, use character
  vector with length of vector equal to number of columns or lines e.g.
  c("c","l","r"). All possible input can be found in
  `r2rtf:::justification()$type`. The type "d" is the same as "j"
  (justified). It does not align numbers at the decimal point.

- text_indent_first:

  A value of text indent in first line. The unit is twip.

- text_indent_left:

  A value of text left indent. The unit is twip.

- text_indent_right:

  A value of text right indent. The unit is twip.

- text_indent_reference:

  The reference start point of text indent. Accept `table` or
  `page_margin`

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

- as_table:

  A logical value to display it as a table.

- text_hyphenation:

  A logical value to control whether display text linked with
  hyphenation. For a footnote or source, the default is FALSE in a
  table, and TRUE in a paragraph.

## Value

the same data frame `tbl` with additional attributes for table footnote

## Details

All arguments for text and borders have one value, or one value for each
line of the footnote. Any other number of values is an error. The lines
are displayed in one table cell. If the lines have an indentation, or
different values of an argument, each line is a row of the table. If
`as_table = FALSE`, the lines are one paragraph. If they have different
values of `text_justification`, an indentation, or a space, each line is
a paragraph.

## Specification

The contents of this section are shown in PDF user manual only.

## Examples

``` r
library(dplyr) # required to run examples
data(r2rtf_tbl1)
r2rtf_tbl1 %>%
  rtf_footnote("\\dagger Based on an ANCOVA model.") %>%
  attr("rtf_footnote")
#> [1] "\\dagger Based on an ANCOVA model."
#> attr(,"text_font")
#> [1] 1
#> attr(,"text_font_size")
#> [1] 9
#> attr(,"text_justification")
#> [1] "l"
#> attr(,"text_space")
#> [1] 1
#> attr(,"text_space_before")
#> [1] 15
#> attr(,"text_space_after")
#> [1] 15
#> attr(,"text_indent_first")
#> [1] 0
#> attr(,"text_indent_left")
#> [1] 0
#> attr(,"text_indent_right")
#> [1] 0
#> attr(,"text_new_page")
#> [1] FALSE
#> attr(,"text_hyphenation")
#> [1] FALSE
#> attr(,"text_convert")
#> [1] TRUE
#> attr(,"use_i18n")
#> [1] FALSE
#> attr(,"strwidth")
#> [1] 1.645625
#> attr(,"use_color")
#> [1] FALSE
#> attr(,"class")
#> [1] "character"  "rtf_text"   "rtf_border"
#> attr(,"border_top")
#> [1] ""
#> attr(,"border_left")
#> [1] "single"
#> attr(,"border_right")
#> [1] "single"
#> attr(,"border_bottom")
#> [1] "single"
#> attr(,"border_width")
#> [1] 15
#> attr(,"cell_height")
#> [1] 0.15
#> attr(,"cell_justification")
#> [1] "c"
#> attr(,"cell_vertical_justification")
#> [1] "top"
#> attr(,"as_table")
#> [1] TRUE
#> attr(,"default_hyphenation")
#> [1] TRUE
#> attr(,"col_rel_width")
#> [1] 1
```
