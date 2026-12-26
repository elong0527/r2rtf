# Known differences between r2rtf and rtflite

[rtflite](https://github.com/pharmaverse/rtflite) is the Python version
of r2rtf. Both packages aim to produce identical RTF for the same table.
This file lists the intended differences between r2rtf 2.0.0 and rtflite
2.7.0. Any other difference is a bug in one of the packages.

rtflite describes the differences for its users in the article [Coming
from
r2rtf](https://github.com/pharmaverse/rtflite/blob/main/docs/articles/r2rtf.md).
Its tests compare the RTF of both packages, and read the differences in
the output from
[`known_differences.py`](https://github.com/pharmaverse/rtflite/blob/main/tests/known_differences.py).

## Functions and arguments

The following table lists functions and arguments that have different
names or are available in only one package.

| Topic | r2rtf | rtflite | Reason |
|----|----|----|----|
| Names of the functions | [`rtf_title()`](https://merck.github.io/r2rtf/reference/rtf_title.md), [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md), and others | `RTFTitle`, `RTFBody`, and others. The article has a table of all names | A document is an object in rtflite |
| Names of the first arguments | `title`, `colheader`, `footnote`, `source`, `file`, `input`, `output` | `text`, `file_path` (`file_paths` of [`rtf_read_figure()`](https://merck.github.io/r2rtf/reference/rtf_read_figure.md)), `input_files`, `output_file` | Each rtflite component has the same names |
| RTF code as an argument | `rtf` of [`write_rtf()`](https://merck.github.io/r2rtf/reference/write_rtf.md), [`write_docx()`](https://merck.github.io/r2rtf/reference/write_docx.md), [`write_html()`](https://merck.github.io/r2rtf/reference/write_html.md), and [`write_pdf()`](https://merck.github.io/r2rtf/reference/write_pdf.md) | Not needed | These functions are methods of the document |
| [`utf8_to_rtf()`](https://merck.github.io/r2rtf/reference/utf8_to_rtf.md) and its deprecated alias [`utf8Tortf()`](https://merck.github.io/r2rtf/reference/utf8_to_rtf.md) | Available | Not available | rtflite converts all text automatically. r2rtf keeps the function for packages that use it |
| `get_string_width()` | Not available | Available | r2rtf measures text width with an internal helper only |
| Location of titles, footnotes, and sources | `page_title`, `page_footnote`, and `page_source` of [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md) | The same names in `RTFPage` | A document is an object in rtflite |
| `doc_type` and `verbose` of [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md), `fig_format` of [`rtf_figure()`](https://merck.github.io/r2rtf/reference/rtf_figure.md), `use_i18n` of [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md) | Available | Not needed | r2rtf keeps these arguments for backward compatibility. rtflite infers the document type, figure format, and fonts automatically |
| `landscape` of [`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md), `last_row` of [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md) | Deprecated, has no effect | `last_row` has no effect | Each file keeps its page orientation |
| Title in several arguments | `title` and `subtitle` | One list of lines | The text of each rtflite component is one list |
| Path of LibreOffice | `options(r2rtf.libreoffice = "/path/to/soffice")` | The argument `converter` | Each package follows the convention of its language |
| `concatenate_docx()` | Not available | Available | It joins DOCX files without Word fields |
| Search for LibreOffice | Names with a version, such as `libreoffice24.8`, before `libreoffice` and `soffice`. The version is not checked for the path in the option | Names with a version after `soffice` and `libreoffice`. The version is always checked | Behavior of earlier versions |
| Time limit of a conversion | No limit | 120 seconds. `LibreOfficeConverter(timeout=None)` has no limit | rtflite raises an error if a conversion hangs or times out |
| File of [`write_rtf()`](https://merck.github.io/r2rtf/reference/write_rtf.md) | The path of a file, a connection, or `""` for the console | The path of a file | Each package follows the convention of its language |
| Figures | [`rtf_figure()`](https://merck.github.io/r2rtf/reference/rtf_figure.md) accepts binary content from [`rtf_read_figure()`](https://merck.github.io/r2rtf/reference/rtf_read_figure.md) | `RTFFigure` stores file paths and reads files during encoding | A document is an object in rtflite |

## Values of arguments

The following table lists arguments that accept different values in each
package.

| Topic | r2rtf | rtflite | Reason |
|----|----|----|----|
| Values for each column of a table with `page_by` or `subline_by` | One value for each column of the data. Only `col_rel_width` can omit the columns that are not displayed. A column header with text has one value for each of its cells | One value for each column of the data, or for each displayed column | Vectors in r2rtf are matched to the columns of the data frame ([\#298](https://github.com/pharmaverse/rtflite/issues/298)) |
| Text of a column header | One string with `\|` between the cells. A vector raises an error | One string, or a list with one value for each cell. Values in a list can contain `\|` | Interface of earlier versions |
| `NULL` in R, `None` in Python | Depends on the argument, as described below the table | The default value | `None` means that a value is not set in rtflite |
| Several values for `cell_nrow`, `cell_height`, and `cell_justification` | One value for each row of the body. For the lines of a footnote or source, `cell_height` and `cell_justification` only | One value for each row, or for each cell if the values of a row are the same. `cell_nrow` can have different values in a row, and the largest one is used | These arguments belong to a row in r2rtf ([\#351](https://github.com/pharmaverse/rtflite/issues/351)) |
| `text_space` of a table | One value | One value, or one value for each column, row, or cell | All cells of a row have the same height |
| Spaces, indentations, `border_width`, and `nrow` with a fraction, such as 100.5 | Accepted, and rounded in the RTF code | Raises an error | Numbers in R are not integers by default |
| `""` for `text_justification`, `cell_justification`, and `cell_vertical_justification` | Raises an error | Accepted, and writes no RTF code | rtflite can write a paragraph or cell without this control word |
| `text_indent_reference = "page"` | Raises an error | The same as `"page_margin"` | Earlier name in rtflite |
| Text and border attributes of a table, with a value for each row or cell | A matrix, or a vector with the values of all cells, row by row. There is no form with one value for each row | A list for each row, or a tuple with one value for each row | Python has lists and tuples |
| No `text` in [`rtf_page_footer()`](https://merck.github.io/r2rtf/reference/rtf_page_footer.md) and [`rtf_subline()`](https://merck.github.io/r2rtf/reference/rtf_subline.md) | Raises an error | `RTFPageFooter()` and `RTFSubline()` display nothing | `None` means that a value is not set in rtflite |
| No table | `rtf_encode(NULL)` returns an empty document with a warning. `NULL` in a list, or as a figure, raises an error | `RTFDocument()` without `df` and `rtf_figure` raises an error | r2rtf keeps this behavior for packages whose tests rely on it |
| Two columns of the data with the same name | Displayed | Raises an error | Columns of polars data frames have different names |

In r2rtf, the effect of `NULL` depends on the argument:

- Raises an error: sizes, indentations, `text_space_before`,
  `text_space_after`, `text_space` of a table, and other arguments that
  need a value, such as `text_font`.
- Writes no RTF code: `text_justification` (except in
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md)),
  `cell_justification`, `cell_vertical_justification`, border types such
  as `border_left`, and `text_hyphenation` of a paragraph.
- Keeps the border of the first or last row: `border_first` and
  `border_last`. Use `""` to remove the border.
- Uses the default value: all other arguments.

## Text

The following table lists data values that each package converts to
different text.

| Topic | r2rtf | rtflite | Reason |
|----|----|----|----|
| Logical values | `TRUE`, `FALSE` | `True`, `False` | Text of the language |
| `NaN` and infinite numbers | `NaN`, `Inf` | An empty cell, `inf` | Text of the language |
| Large numbers | `1e+05` | `100000` | Text of the language. Format numbers before [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md) |
| Small numbers | `1e-04` | `0.0001` | Text of the language |
| Floating-point numbers with more than 18 digits | An exponent or all digits, such as `1234567890123456768` | Always an exponent, such as `1.23456789012346e+18` | rtflite writes 15 digits of these numbers |
| Durations | A number without its unit, such as `1.5` | `1:30:00` | Text of the language |

## Output

The following table lists differences in the RTF code and in converted
files.

| Topic | r2rtf | rtflite | Reason |
|----|----|----|----|
| Color table | All colors of [`grDevices::colors()`](https://rdrr.io/r/grDevices/colors.html), if the document has a color other than black, or with `rtf_page(use_color = TRUE)` | The colors of the document, even if it only has black. All colors with `RTFPage(use_color=True)` | r2rtf writes all 657 colors to keep `\cf` indices fixed. rtflite writes only the colors in use to reduce file size |
| List of tables: page setup | Written for each table of a page | Written once for each page | Each table of r2rtf has its own page attributes |
| List of tables: title, subline, footnote, and source | Each table can have its own title and subline. The title is on all pages, the footnote and source are on the last page, and other locations raise an error | One title, subline, footnote, and source for the document, in all locations | The components belong to the table in r2rtf, and to the document in rtflite |
| Footnote and source of a figure with `as_table = TRUE` | A paragraph for the footnote, and a table row for the source | Raises an error | `as_table = TRUE` is the default of [`rtf_footnote()`](https://merck.github.io/r2rtf/reference/rtf_footnote.md) |
| [`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md) | The page settings are before each page | The page settings are once for each file | The files are displayed in the same way |
| [`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md) of files with different numbers for the same font, such as files of r2rtf and files saved in LibreOffice | Raises an error | The fonts have new numbers | r2rtf does not change the numbers of fonts |
| [`assemble_docx()`](https://merck.github.io/r2rtf/reference/assemble_docx.md) | The path `/a/b.rtf` is `\\a\\b.rtf` in the Word field. The page margins are 2.5 cm | The path is `/a/b.rtf`. The page margins are 1 inch, and 1.25 inch at the left and right | Path of earlier versions, and margins of the officer and python-docx packages |
| [`rtf_colheader()`](https://merck.github.io/r2rtf/reference/rtf_colheader.md) and `rtf_colheader("")` | The header with the names of the columns, if the table has no other header | `RTFColumnHeader()` is this header, even below another one. `RTFColumnHeader(text="")` displays no header | `rtf_body(as_colheader = FALSE)` displays no header in r2rtf |
| `rtf_colheader(character(0))` | The header with the names of the columns, if the table has no other header | `RTFColumnHeader(text=[])` displays no header | `rtf_body(as_colheader = FALSE)` displays no header in r2rtf |
| [`write_html()`](https://merck.github.io/r2rtf/reference/write_html.md) | Titles, footnotes, page headers, and other paragraphs are rows of a table, and the height of lines is removed | The output of LibreOffice is not changed | Behavior of earlier versions |
| Font width metrics for page breaks (Calibri, Georgia, Cambria) | Calibri is measured with Times New Roman, the others with Arial | Measured with fonts of the same width | R does not have the widths of these fonts |
| Symbol width metrics for page breaks (for example, `≥`) | The width of “n” | The width in the font, if it has the symbol | The width in r2rtf does not depend on the R version |

## Update this list

Add a row, with a link to an issue, in the pull request that creates the
difference. Remove the row when the packages behave the same again. The
pull request template includes a checklist item for updating this file.
