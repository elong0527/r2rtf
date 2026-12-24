# Write an RTF Table or Figure to an HTML File

The write_html function writes an RTF encoding string to an .html file
by first writing to a temporary RTF file and then converting it to HTML
using LibreOffice. Figures are inside the HTML file. A PNG figure keeps
the exact picture. LibreOffice compresses a JPEG figure again, which can
reduce its quality. The page numbers are those of the page breaks in the
RTF code, so a page that is too long for the paper is one page. The page
header and page footer are displayed once, with the number of the first
page.

## Usage

``` r
write_html(rtf, file)
```

## Arguments

- rtf:

  The RTF code from
  [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md),
  or the lines of an RTF file. Other text is an error.

- file:

  A character string naming a file to save html file.

## Value

The path of the file, invisibly.

## Details

This function requires LibreOffice to be installed on the system. The
function uses the internal `rtf_convert_format()` function to perform
the conversion from RTF to HTML format. If LibreOffice is not found, set
its path with `options(r2rtf.libreoffice = )`.

Currently only Unix/Linux/macOS systems are supported.

## Specification

The contents of this section are shown in PDF user manual only.
