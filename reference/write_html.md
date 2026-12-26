# Write an RTF Table or Figure to an HTML File

The write_html function writes an RTF encoding string to an .html file
by first writing to a temporary RTF file and then converting it to HTML
using LibreOffice.

Figures are embedded directly in the HTML file. PNG images are preserved
losslessly, whereas LibreOffice recompresses JPEG images and can reduce
image quality. Page numbers follow the explicit page breaks in the RTF
code (overflowing content still counts as one page). Page headers and
footers appear once, with the number of the first page.

## Usage

``` r
write_html(rtf, file)
```

## Arguments

- rtf:

  The RTF code from
  [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md),
  or the lines of an RTF file. Non-RTF input raises an error.

- file:

  A character string naming a file to save html file.

## Value

The path of the file, invisibly.

## Details

This function requires LibreOffice to be installed on the system. The
function uses the internal `rtf_convert_format()` function to perform
the conversion from RTF to HTML format. If LibreOffice is not found, set
its path with `options(r2rtf.libreoffice = "/path/to/soffice")`.

Supported on Unix, Linux, and macOS only.

## Specification

The contents of this section are shown in PDF user manual only.
