# Format Parts of a Text

The tag in `{.tag text}` defines the format of the text in the braces.
The result can be used for all text of a table, for example for values
of the data frame, column headers, titles, and footnotes. The colors are
displayed without a color argument of the component.

## Usage

``` r
rtf_rich_text(text, theme = NULL)
```

## Arguments

- text:

  A character vector. A value without a tag is not changed, and missing
  values are allowed.

- theme:

  A named list with the styles of tags. They are added to the default
  tags `.emph` (italic) and `.strong` (bold), and replace a default tag
  with the same name. Each style is a named list with any of `font`,
  `font_size`, `format`, `color`, and `background_color`. The values are
  those of the `text_*` arguments of
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md).
  Other attributes are those of the text around the tag, for example of
  the table cell.

## Value

A character vector of the same length as `text`, with RTF control words
instead of the tags.

## Details

A tag starts with a dot and a letter, and can have letters, digits, `_`,
and `-`. There must be a space after it. Tags can be nested. If a text
has a tag, each brace must have a closing brace. Write `\\{` or `\\}` in
a string to display a brace that has none, and for braces directly after
a tag, as in `{.emph \\{1, 2\\}}`. Without the backslashes, they are a
part of the format, and are not displayed.

A tag must end in the same cell. In
[`rtf_colheader()`](https://merck.github.io/r2rtf/reference/rtf_colheader.md),
write a tag for each cell, as in `{.strong A} | {.strong B}`, and not
`{.strong A | B}`.

LaTeX commands, the shortcuts `^`, `_`, `>=`, and `<=`, and other
special characters are not changed by this function. They are converted
by the component that displays the text, see `text_convert` in
[`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md).

## Specification

The contents of this section are shown in PDF user manual only.

## Examples

``` r
library(dplyr) # required to run examples

text <- rtf_rich_text(
  text = paste(
    "This is {.emph important}.",
    "This is {.strong relevant}.", "This is {.zebra ZEBRA}."
  ),
  theme = list(
    .zebra = list(color = "white", background_color = "black")
  )
)
text
#> [1] "This is {\\i important}. This is {\\b relevant}. This is {\\cf1\\chshdng0\\chcbpat24\\cb24 ZEBRA}."

data.frame(x = text) %>%
  rtf_title(rtf_rich_text("Title with {.emph format}")) %>%
  rtf_body() %>%
  rtf_encode() %>%
  write_rtf(file.path(tempdir(), "rich-text.rtf"))
```
