# Convert a UTF-8 Encoded Character String to an RTF Encoded String

Characters with a Unicode value less than 128 (including all characters
on a keyboard) are unchanged. All other characters are encoded.
`utf8Tortf()` is a deprecated alias of `utf8_to_rtf()`.

## Usage

``` r
utf8_to_rtf(text)

utf8Tortf(text)
```

## Arguments

- text:

  A string to be converted.

## Value

A character string with RTF code.

## Specification

The contents of this section are shown in PDF user manual only.

## References

Burke, S. M. (2003). RTF Pocket Guide. " O'Reilly Media, Inc.".

## Examples

``` r
utf8_to_rtf("25\u00b0C")
#> [1] "25\\uc1\\u176*C"
```
