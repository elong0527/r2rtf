# File Format Conversion

## Overview

`r2rtf` provides multiple ways to convert RTF format to other formats
including PDF, DOCX, and HTML:

- User-facing functions:
  [`write_pdf()`](https://merck.github.io/r2rtf/reference/write_pdf.md),
  [`write_docx()`](https://merck.github.io/r2rtf/reference/write_docx.md),
  and
  [`write_html()`](https://merck.github.io/r2rtf/reference/write_html.md)
  convert RTF encoding to PDF, DOCX, or HTML.
- Internal function: `r2rtf:::rtf_convert_format()` converts existing
  RTF files in batches.

All conversion features require LibreOffice 7.1 or later, and support
Unix, Linux, and macOS only.

## Export to PDF, DOCX, and HTML

The
[`write_pdf()`](https://merck.github.io/r2rtf/reference/write_pdf.md),
[`write_docx()`](https://merck.github.io/r2rtf/reference/write_docx.md),
and
[`write_html()`](https://merck.github.io/r2rtf/reference/write_html.md)
functions provide a simple interface to convert RTF encoding directly to
PDF, DOCX, or HTML formats.

### Write PDF

``` r

# Create RTF encoding
rtf <- head(iris) |>
  rtf_body() |>
  rtf_encode()

# Convert to PDF
write_pdf(rtf, "output/table.pdf")
```

### Write DOCX

``` r

# Create RTF encoding
rtf <- head(iris) |>
  rtf_body() |>
  rtf_encode()

# Convert to DOCX
write_docx(rtf, "output/table.docx")
```

### Write HTML

``` r

# Create RTF encoding
rtf <- head(cars) |>
  rtf_body() |>
  rtf_encode()

# Convert to HTML
write_html(rtf, "output/table.html")
```

Figures are embedded directly in the HTML file so it is self-contained.

## Convert existing RTF files

The internal `r2rtf:::rtf_convert_format()` function provides more
control for batch processing of existing RTF files.

By default, `rtf_convert_format()` saves the PDF in the working
directory with the same base filename; pass `output_dir` to choose a
different directory.

The following example creates `ae_example.pdf` in the working directory,
not in the `rtf` directory.

``` r

r2rtf:::rtf_convert_format(input = "rtf/ae_example.rtf")
```

- Multiple files can be provided as input.

``` r

r2rtf:::rtf_convert_format(input = list.files("rtf", pattern = "*.rtf", full.names = TRUE))
```

- The `format` argument allows you to specify output format as `pdf`,
  `docx`, or `html`.

``` r

r2rtf:::rtf_convert_format(input = "rtf/ae_example.rtf", format = "html")
```

### Limitations

HTML files have one known limitation:

- The border types `"small dash"`, `"dot dash"`, `"dot dot"`, `"thick"`,
  `"triple"`, `"wavy"`, `"double-wavy"`, `"striped"`, and `"frame"` are
  not displayed.

[TABLE]

  
