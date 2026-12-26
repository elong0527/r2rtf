# Add Title Attributes to Table

Add title, subtitle, and other attributes to the object

## Usage

``` r
rtf_title(
  tbl,
  title = NULL,
  subtitle = NULL,
  text_font = 1,
  text_format = NULL,
  text_font_size = 12,
  text_color = NULL,
  text_background_color = NULL,
  text_justification = "c",
  text_indent_first = 0,
  text_indent_left = 0,
  text_indent_right = 0,
  text_indent_reference = "table",
  text_space = 1,
  text_space_before = 180,
  text_space_after = 180,
  text_hyphenation = TRUE,
  text_convert = TRUE
)
```

## Arguments

- tbl:

  A data frame.

- title:

  Character vector of title lines. Missing (`NA`) values raise an error.

- subtitle:

  Character vector of subtitle lines, displayed below the title. Missing
  (`NA`) values raise an error. If both `title` and `subtitle` are
  empty, no title is added and any existing title is left unchanged.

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

- text_hyphenation:

  Logical indicating whether to enable hyphenation. Default is `TRUE`.

- text_convert:

  Logical indicating whether to convert LaTeX commands (such as
  `"\\alpha"`) and the shortcuts `^`, `_`, `>=`, and `<=`. See the "Text
  conversion" section of
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md)
  for details and escaping rules.

## Value

the same data frame `tbl` with additional attributes for table title

## Details

Arguments for text take a single value or one value per line. Passing
any other length raises an error.

Lines share one paragraph unless they differ in `text_justification`,
`text_hyphenation`, indentation, or spacing, in which case each line
becomes its own paragraph.

## Specification

The contents of this section are shown in PDF user manual only.

## Examples

``` r
library(dplyr) # required to run examples
data(r2rtf_tbl1)
r2rtf_tbl1 %>%
  rtf_title(title = "ANCOVA of Change from Baseline at Week 8") %>%
  attr("rtf_title")
#> [1] "ANCOVA of Change from Baseline at Week 8"
#> attr(,"text_font")
#> [1] 1
#> attr(,"text_font_size")
#> [1] 12
#> attr(,"text_justification")
#> [1] "c"
#> attr(,"text_space")
#> [1] 1
#> attr(,"text_space_before")
#> [1] 180
#> attr(,"text_space_after")
#> [1] 180
#> attr(,"text_indent_first")
#> [1] 0
#> attr(,"text_indent_left")
#> [1] 0
#> attr(,"text_indent_right")
#> [1] 0
#> attr(,"text_new_page")
#> [1] FALSE
#> attr(,"text_hyphenation")
#> [1] TRUE
#> attr(,"text_convert")
#> [1] TRUE
#> attr(,"use_i18n")
#> [1] FALSE
#> attr(,"strwidth")
#> [1] 3.142833
#> attr(,"use_color")
#> [1] FALSE
#> attr(,"class")
#> [1] "character" "rtf_text" 
#> attr(,"text_indent_reference")
#> [1] "table"
#> attr(,"text_indent_space")
#> [1] 0
```
