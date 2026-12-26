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

  Character vector of footnote lines. Missing (`NA`) values raise an
  error. An empty vector (`character(0)`) adds no footnote and leaves
  any existing footnote unchanged.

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

  Justification type for text. To vary it by column or by line of text,
  use a character vector with one value per column or line, for example
  `c("c", "l", "r")`. Valid values are listed in
  `r2rtf:::justification()$type`. `"d"` behaves the same as `"j"`
  (justified) and does not align numbers on the decimal point.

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

  Line spacing. Valid values are 1 (single, the default), 1.5, and 2
  (double).

- text_space_before:

  Line space before a paragraph in twips.

- text_space_after:

  Line space after a paragraph in twips.

- text_convert:

  Logical indicating whether to convert LaTeX commands (such as
  `"\\alpha"`) and the shortcuts `^`, `_`, `>=`, and `<=`. See the "Text
  conversion" section of
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md)
  for details and escaping rules.

- as_table:

  A logical value to display it as a table.

- text_hyphenation:

  Logical indicating whether to enable hyphenation. Defaults to `FALSE`
  when `as_table = TRUE` and `TRUE` otherwise.

## Value

the same data frame `tbl` with additional attributes for table footnote

## Details

Arguments for text and borders take a single value or one value per
line. Passing any other length raises an error.

When `as_table = TRUE`, lines share one table cell unless they specify
an indentation or differ in any argument, in which case each line
becomes a separate row. When `as_table = FALSE`, lines form one
paragraph unless they differ in `text_justification`,
`text_hyphenation`, indentation, or spacing, in which case each line
becomes its own paragraph.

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
