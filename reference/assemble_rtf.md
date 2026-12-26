# Assemble Multiple RTF Table Listing and Figure Into One RTF Document

The function assemble multiple RTF table, listing, and figures into one
document as RTF file. Each file is a section with its own page size,
orientation, margins, page header, and page footer. The files can be
from r2rtf or from the Python package rtflite.

## Usage

``` r
assemble_rtf(input, output, landscape = FALSE)
```

## Arguments

- input:

  Character vector of file path.

- output:

  Character string to the output file path, with the extension `.rtf`.

- landscape:

  Deprecated. This argument has no effect. Each file keeps its page
  orientation.

## Value

The path of the output file, invisibly.

## Specification

The contents of this section are shown in PDF user manual only.

## Examples

``` r

library(magrittr)

file <- replicate(2, tempfile(fileext = ".rtf"))
file1 <- head(iris) %>%
  rtf_body() %>%
  rtf_encode() %>%
  write_rtf(file[1])
file2 <- head(cars) %>%
  rtf_page(orientation = "landscape") %>%
  rtf_body() %>%
  rtf_encode() %>%
  write_rtf(file[2])
output <- tempfile(fileext = ".rtf")

assemble_rtf(
  input = file,
  output = output
)
```
