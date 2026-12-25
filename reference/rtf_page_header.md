# Add RTF Page Header Information

Add RTF Page Header Information

## Usage

``` r
rtf_page_header(
  tbl,
  text = "Page \\pagenumber of \\pagefield",
  text_font = 1,
  text_format = NULL,
  text_font_size = 12,
  text_color = NULL,
  text_background_color = NULL,
  text_justification = "r",
  text_indent_first = 0,
  text_indent_left = 0,
  text_indent_right = 0,
  text_space = 1,
  text_space_before = 15,
  text_space_after = 15,
  text_convert = TRUE,
  text_indent_reference = "page_margin",
  text_hyphenation = NULL
)
```

## Arguments

- tbl:

  A data frame.

- text:

  A character vector. Each value is a separate paragraph. A missing
  value is an error. There is no page header if the vector has no
  values. A page header of an earlier call is not removed.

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

- text_indent_reference:

  The reference start point of text indent. Accept `table` or
  `page_margin`

- text_hyphenation:

  A logical value to control whether display text linked with
  hyphenation. Default is NULL for the setting of the program that
  displays the document.

## Value

the same data frame `tbl` with additional attributes for page header

## Details

All arguments for text have one value, or one value for each paragraph.
Any other number of values is an error.

The page header and page footer are written once for a document, and
displayed on each page. `\\pagenumber_hardcoding` is a field with the
number of the page, and `\\totalpage` is the number of pages. In a
document from
[`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md),
they are the page and the pages of the file, so the numbers start again.
`\\pagenumber` in the title of this file, and in the files after it,
continues with these numbers. LibreOffice also counts a blank page
between two pages with odd numbers, so `\\pagefield` can be higher than
the number of pages. Use only one kind of numbers in the files:
`\\pagenumber` and `\\pagefield`, or `\\pagenumber_hardcoding` and
`\\totalpage`.

A list of tables in
[`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md)
has one page header and one page footer. Use
[`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md)
if the tables need different ones.
