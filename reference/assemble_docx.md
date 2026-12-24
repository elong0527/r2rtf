# Assemble Multiple RTF Table Listing and Figure Into One Word Document

The function assemble multiple RTF table, listing, and figures into one
document as Microsoft Word (i.e., `docx`). Each file is a section with
its own page size.

## Usage

``` r
assemble_docx(input, output, landscape = FALSE)
```

## Arguments

- input:

  Character vector of file path. All files must exist.

- output:

  Character string to the output file path, with the extension `.docx`.

- landscape:

  Logical vector to determine page direction, with one value or one
  value for each file. If a file has the other direction, the width and
  height of its page are swapped.

## Value

The path of the output file, invisibly.

## Specification

The contents of this section are shown in PDF user manual only.

## Examples

``` r

library(officer)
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
output <- tempfile(fileext = ".docx")

assemble_docx(
  input = file,
  output = output,
  landscape = c(FALSE, TRUE)
)
```
