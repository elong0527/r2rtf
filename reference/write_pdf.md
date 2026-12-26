# Write an RTF Table or Figure to a PDF File

The write_pdf function writes an RTF encoding string to a .pdf file by
first writing to a temporary RTF file and then converting it to PDF
using LibreOffice.

## Usage

``` r
write_pdf(rtf, file)
```

## Arguments

- rtf:

  The RTF code from
  [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md),
  or the lines of an RTF file. Non-RTF input raises an error.

- file:

  A character string naming a file to save pdf file.

## Value

The path of the file, invisibly.

## Details

This function requires LibreOffice to be installed on the system. The
function uses the internal `rtf_convert_format()` function to perform
the conversion from RTF to PDF format. If LibreOffice is not found, set
its path with `options(r2rtf.libreoffice = "/path/to/soffice")`.

Supported on Unix, Linux, and macOS only.

## Specification

The contents of this section are shown in PDF user manual only.
