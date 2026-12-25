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

  Title in a character vector. Each value is a separate line. A missing
  value is an error.

- subtitle:

  Subtitle in a character vector. Each value is a separate line after
  the title. There is no title if both vectors have no values.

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

- text_hyphenation:

  A logical value to control whether display text linked with
  hyphenation.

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

## Value

the same data frame `tbl` with additional attributes for table title

## Details

All arguments for text have one value, or one value for each line of
text. Any other number of values is an error. The lines are one
paragraph. If they have different values of `text_justification`,
`text_hyphenation`, an indentation, or a space, each line is a
paragraph.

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
