# Write an RTF Table or Figure to a DOCX File

The write_docx function writes an RTF encoding string to a .docx file by
first writing to a temporary RTF file and then converting it to DOCX
using LibreOffice.

## Usage

``` r
write_docx(rtf, file)
```

## Arguments

- rtf:

  The RTF code from
  [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md),
  or the lines of an RTF file. Non-RTF input raises an error.

- file:

  A character string naming a file to save docx file.

## Value

The path of the file, invisibly.

## Details

This function requires LibreOffice to be installed on the system. The
function uses the internal `rtf_convert_format()` function to perform
the conversion from RTF to DOCX format. If LibreOffice is not found, set
its path with `options(r2rtf.libreoffice = "/path/to/soffice")`.

Supported on Unix, Linux, and macOS only.

## Specification

The contents of this section are shown in PDF user manual only.
