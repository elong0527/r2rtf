# Write an RTF Table or Figure to an RTF File

The write_rtf function writes rtf encoding string to an .rtf file

## Usage

``` r
write_rtf(rtf, file)
```

## Arguments

- rtf:

  The RTF code from
  [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md),
  or the lines of an RTF file. Non-RTF input raises an error.

- file:

  A character string naming a file to save rtf file. The directory is
  created if it does not exist. As in
  [`write()`](https://rdrr.io/r/base/write.html), it can also be a
  connection, such as
  [`stdout()`](https://rdrr.io/r/base/showConnections.html), or `""` to
  write to the console.

## Value

The path of the file, invisibly.

## Specification

The contents of this section are shown in PDF user manual only.
