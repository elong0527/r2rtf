# Text to Formatted RTF Encode

Text to Formatted RTF Encode

## Usage

``` r
rtf_rich_text(
  text,
  theme = list(.emph = list(format = "i"), .strong = list(format = "b"))
)
```

## Arguments

- text:

  A character vector. Text in braces that starts with a tag, such as
  `{.emph text}`, is formatted. Tags can be nested. Other braces are not
  changed.

- theme:

  Named list defining themes for tags. Each item is a list with any of
  `font`, `font_size`, `format`, `color`, and `background_color`. Other
  attributes are those of the text around the tag, for example of the
  table cell.

## Value

A character vector of the same length as `text`.

A character string with RTF code.

## Specification

The contents of this section are shown in PDF user manual only.

## Examples

``` r
rtf_rich_text(
  text = paste(
    "This is {.emph important}.",
    "This is {.strong relevant}.", "This is {.zebra ZEBRA}."
  ),
  theme = list(
    .emph = list(format = "i"),
    .strong = list(format = "b"),
    .zebra = list(color = "white", background_color = "black")
  )
)
#> [1] "This is {\\i important}. This is {\\b relevant}. This is {\\cf1\\chshdng0\\chcbpat24\\cb24 ZEBRA}."
```
