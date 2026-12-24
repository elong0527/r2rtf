# RTF Examples for Controlling Table Details

This vignette documents how to use
[`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md) to
customize table in details. All output tables are saved in the
`vignettes/rtf` folder.

## Border Type

[`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md)
supports 16 different types of border as listed below.

``` r

r2rtf:::border_type()$name
```

    ##  [1] ""            "single"      "double"      "dot"         "dash"       
    ##  [6] "small dash"  "dot dash"    "dot dot"     "thick"       "triple"     
    ## [11] "wavy"        "double-wavy" "striped"     "embossed"    "engraved"   
    ## [16] "frame"

The border type can be used to define the top, left, right and bottom
border types. LibreOffice, which created the PDF below, does not display
the types `"thick"`, `"triple"`, `"wavy"`, `"double-wavy"`, `"striped"`,
and `"frame"`.

This example define different top border line.

``` r

.n <- length(r2rtf:::border_type()$name)
db <- data.frame(border_type = r2rtf:::border_type()$name) %>%
  rtf_title("Summary of Border Type Using Top Border") %>%
  rtf_colheader("Border Type") %>%
  rtf_body(border_top = r2rtf:::border_type()$name)

db %>%
  rtf_encode() %>%
  write_rtf("rtf/border-type.rtf")
```

The top, left, and bottom borders are defined for each cell. The right
border is only defined for the last column. This example uses a dashed
line for the top border and a double line for the left border of each
cell, and a single line for the right border of the last column. The
first and last line of the table are double lines, which is the default
of `border_first` and `border_last` in
[`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md).

``` r

iris %>%
  head() %>%
  rtf_body(
    as_colheader = FALSE,
    border_top = "dash",
    border_left = "double",
    border_right = "single"
  ) %>%
  rtf_encode() %>%
  write_rtf("rtf/border-order.rtf")
```

This example display table with specific border type (i.e. double line
at the first and last line and blank at the middle)

``` r

rtf_db <- iris %>%
  head() %>%
  rtf_title("Border Using Double Line at First/Last Line") %>%
  rtf_colheader("Sepal Length | Sepal Width | Petal Length | Petal Width | Species") %>%
  rtf_body()


rtf_db %>%
  rtf_encode() %>%
  write_rtf("rtf/border-example.rtf")
```

- The first and last border of the whole table is controlled by
  `border_first` and `border_last` argument in
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md)

``` r

attr(rtf_db, "page")$border_first
```

    ## [1] "double"

``` r

attr(rtf_db, "border_first")
```

    ##      [,1]     [,2]     [,3]     [,4]     [,5]    
    ## [1,] "single" "single" "single" "single" "single"
    ## [2,] "single" "single" "single" "single" "single"
    ## [3,] "single" "single" "single" "single" "single"
    ## [4,] "single" "single" "single" "single" "single"
    ## [5,] "single" "single" "single" "single" "single"
    ## [6,] "single" "single" "single" "single" "single"

For other border, it is controlled by a matrix.

``` r

rtf_db %>% attr("border_top")
```

    ##      [,1] [,2] [,3] [,4] [,5]
    ## [1,] ""   ""   ""   ""   ""  
    ## [2,] ""   ""   ""   ""   ""  
    ## [3,] ""   ""   ""   ""   ""  
    ## [4,] ""   ""   ""   ""   ""  
    ## [5,] ""   ""   ""   ""   ""  
    ## [6,] ""   ""   ""   ""   ""

User can use single value, vector, and matrix to control the border
type. Specifically, a vector with one value for each column is
transferred to a matrix by row. Therefore, it is useful to set columns
type by using vector. Any other number of values is an error, unless the
vector has one value for each cell.

``` r

matrix(r2rtf:::border_type()$name[1:5], nrow = 6, ncol = 5, byrow = TRUE)
```

    ##      [,1] [,2]     [,3]     [,4]  [,5]  
    ## [1,] ""   "single" "double" "dot" "dash"
    ## [2,] ""   "single" "double" "dot" "dash"
    ## [3,] ""   "single" "double" "dot" "dash"
    ## [4,] ""   "single" "double" "dot" "dash"
    ## [5,] ""   "single" "double" "dot" "dash"
    ## [6,] ""   "single" "double" "dot" "dash"

``` r

rtf_db <- iris %>%
  head() %>%
  rtf_title("Left Border Defined by a Vector") %>%
  rtf_body(border_left = r2rtf:::border_type()$name[2:6])

rtf_db %>%
  rtf_encode() %>%
  write_rtf("rtf/border-vector.rtf")
```

## Cell Justification

The text of a table cell can be left, center, or right justified, or
justified on both sides (`"j"`). The type `"d"` is the same as `"j"`. It
does not align numbers at the decimal point.

The numeric display example keeps calculations unrounded until display.
`r2rtf:::format_fixed_ties_away()` then applies ties-away-from-zero
rounding and retains the requested number of decimal places with
fixed-point formatting.

``` r

r2rtf:::justification()[, 1:2]
```

    ##   type      name
    ## 1    l      left
    ## 2    c    center
    ## 3    r     right
    ## 4    d   decimal
    ## 5    j justified

``` r

r2rtf:::justification()[, 1:2] %>%
  rtf_body(text_justification = rep(r2rtf:::justification()$type, each = 2)) %>%
  rtf_encode() %>%
  write_rtf("rtf/justification-type.rtf")
```

``` r

db <- iris %>% mutate(Sepal.Length = r2rtf:::format_fixed_ties_away(Sepal.Length * 2, 1))

db[, rep(1, 4)] %>%
  head() %>%
  rtf_body(text_justification = c("d", "l", "c", "r")) %>%
  rtf_encode() %>%
  write_rtf("rtf/justification-number.rtf")
```

## Column Width

Column width is determined by width ratio between the row using
`col_rel_width`. The default is to have the same width for each column.
The actual width is calculated with the total width of the table, which
is the `col_width` argument in
[`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md). The
default value of `col_width` is the page width minus 2.25 inches for
portrait and 2.5 inches for landscape pages, which is 6.25 and 8.5
inches for the default page size.

This example shows the default setting

``` r

iris %>%
  head() %>%
  rtf_body(as_colheader = FALSE) %>%
  rtf_encode() %>%
  write_rtf("rtf/column-width-default.rtf")
```

This example customizes the column width

``` r

iris %>%
  head() %>%
  rtf_body(col_rel_width = 1:ncol(iris), as_colheader = FALSE) %>%
  rtf_encode() %>%
  write_rtf("rtf/column-width-ratio.rtf")
```

## Text Appearance

The `text_format` argument in
[`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md)
allows **bold**, *italics*, ~~strikethrough~~, underline and any
combinations of them.

``` r

r2rtf:::font_format()[, 1:2]
```

    ##   type        name
    ## 1           normal
    ## 2    b        bold
    ## 3    i     italics
    ## 4    u   underline
    ## 5    s      strike
    ## 6    ^ superscript
    ## 7    _   subscript

This example considers the text format defined below

``` r

fmt <- cbind("", r2rtf:::font_format()$type)
fmt
```

    ##      [,1] [,2]
    ## [1,] ""   ""  
    ## [2,] ""   "b" 
    ## [3,] ""   "i" 
    ## [4,] ""   "u" 
    ## [5,] ""   "s" 
    ## [6,] ""   "^" 
    ## [7,] ""   "_"

``` r

r2rtf:::font_format()[, 1:2] %>%
  rtf_body(text_format = fmt) %>%
  rtf_encode() %>%
  write_rtf("rtf/text-format.rtf")
```

## Text Font Size

Font size can be defined for each cell.

``` r

iris %>%
  head() %>%
  rtf_body(text_font_size = c(7:11), as_colheader = FALSE) %>%
  rtf_encode() %>%
  write_rtf("rtf/text-font-size.rtf")
```

## Color

The text, border and background color can be set separately for each
cell. It is important to note that the cell can be defined condition by
the data. For example, one can highlight p-value \< 0.05 in gold.

This example define text color for each column

``` r

iris %>%
  head() %>%
  rtf_body(
    text_color = c("black", "red", "gold", "blue", "grey"),
    as_colheader = FALSE
  ) %>%
  rtf_encode() %>%
  write_rtf("rtf/color-text.rtf")
```

This example define left border color for each column

``` r

iris %>%
  head() %>%
  rtf_body(
    border_color_left = c("black", "red", "gold", "blue", "grey"),
    as_colheader = FALSE
  ) %>%
  rtf_encode() %>%
  write_rtf("rtf/color-border.rtf")
```

This example define background color for each column

``` r

iris %>%
  head() %>%
  rtf_body(
    text_background_color = c("white", "red", "gold", "blue", "grey"),
    text_color = "black",
    as_colheader = FALSE,
  ) %>%
  rtf_encode() %>%
  write_rtf("rtf/color-background.rtf")
```
