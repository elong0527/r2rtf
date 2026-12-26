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

  Character vector of header paragraphs. Missing (`NA`) values raise an
  error. An empty vector (`character(0)`) adds no header and leaves any
  existing header unchanged.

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

- text_indent_reference:

  The reference start point of text indent. Accept `table` or
  `page_margin`

- text_hyphenation:

  Logical indicating whether to enable hyphenation. Defaults to `NULL`
  to use the RTF viewer's default.

## Value

the same data frame `tbl` with additional attributes for page header

## Details

Arguments for text take a single value or one value per paragraph.
Passing any other length raises an error.

A document, including a list of tables in
[`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md),
has one page header and one page footer. To combine tables with
different ones, use
[`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md).

Use one page-numbering style per document: `\\pagenumber` and
`\\pagefield` for pages of the document, or `\\pagenumber_hardcoding`
and `\\totalpage` for pages of each file combined by
[`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md).
With `\\pagenumber_hardcoding`, numbering restarts at 1 for each file,
and any later `\\pagenumber` continues from there. LibreOffice also
counts the blank page between two odd-numbered pages, so `\\pagefield`
can exceed the actual page count.
