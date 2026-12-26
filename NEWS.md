# r2rtf 2.0.0

r2rtf and the Python package [rtflite](https://github.com/pharmaverse/rtflite) now aim to produce
identical RTF for the same table. Remaining differences between the two packages are documented in
[KNOWN_DIFFERENCES.md](https://github.com/Merck/r2rtf/blob/master/KNOWN_DIFFERENCES.md).

Read the "Breaking changes" and "Changes in output" sections before upgrading existing projects:

- Invalid, recycled, or ignored arguments now raise an error naming the argument.
- Page breaks can move, because r2rtf measures text more accurately and keeps each page within `nrow`
  lines.
- Backslashes and braces in text appear literally unless they are part of a command or shortcut.
- A document has one page header and one page footer. Use `assemble_rtf()` to combine tables with
  different ones.

## Breaking changes

### Argument validation

- Arguments with the wrong number of values raise an error instead of being recycled or truncated.
  Table arguments take one value, one value per column, or one value per cell. Arguments for titles,
  sublines, footnotes, sources, page headers, and page footers take one value or one value per line.
- Abbreviated option values (such as `page_footnote = "l"`) raise an error instead of silently dropping
  footnotes or writing `NA` to the RTF.
- `NULL`, missing, and infinite values raise an error for arguments that require a value. For all rows
  on one page, replace `nrow = Inf` with a large number such as `nrow = 1e6`.
- Missing values raise an error in `page_by` and `subline_by` columns, and in the text of titles,
  sublines, footnotes, sources, page headers, and page footers.
- `border_first`, `border_last`, `border_color_first`, `border_color_last`, `cell_justification`,
  `cell_nrow`, `fig_width`, `fig_height`, and `text_indent_reference` reject invalid values. A
  `border_width` that rounds to 0 raises an error.
- `col_rel_width` must be positive. In `rtf_body()`, a width of 0 for a `page_by` column hides its
  section header rows.
- `rtf_body()` raises an error for list, data frame, and multi-column matrix columns. Convert them to
  character first, for example with `vapply(tbl$x, toString, "")`.
- `rtf_rich_text()` raises an error for a tag without a following space, an unmatched brace in tagged
  text, or an invalid `theme`. Values in a `theme` style must be named.

### Encoding

- `rtf_encode()` raises an error if the input is not a table, or if `doc_type = "figure"` is used with a
  table. `rtf_encode(NULL)` warns and returns an empty document.
- `rtf_encode()` raises an error if `nrow` in `rtf_page()` is too small to fit one row with the title,
  column header, footnote, and source. The message states the required number of lines.
- `rtf_encode()` raises an error if a table is no longer valid after changes made since `rtf_body()`, for
  example if columns were reordered.
- `rtf_encode()` raises an error if tables in a list have different page headers or page footers. Use
  `assemble_rtf()` instead.

### Reading, writing, and assembling files

- `write_rtf()`, `write_docx()`, and `write_html()` raise an error if the input is not RTF code, for
  example if `rtf_encode()` was not called.
- `rtf_read_figure()` accepts only `.png`, `.jpg`, `.jpeg`, and `.emf` files, and raises an error for
  empty files.
- `assemble_rtf()` and `assemble_docx()` raise an error if an input file does not exist, instead of
  omitting it with a warning.
- `assemble_rtf()` raises an error if `output` does not end in `.rtf`, if an input file is truncated or
  malformed, or if input files number their fonts differently.

## Changes in output

### Pagination

- A page has at most `nrow` lines, unless one row is taller than a page or `rows_per_page` defines the
  pages. Line breaks, empty lines, `text_space`, and the components of each table in a list now count
  toward `nrow`.
- Text width is based on the displayed characters, so LaTeX commands, control words, and
  `rtf_rich_text()` tags are no longer measured as text. Estimates are more accurate for words wider than
  their cell, for text with line breaks, for Chinese, Japanese, and Korean text, and for Courier New,
  Georgia, and Symbol.
- Text width no longer depends on the operating system, the R version, the locale, an open graphics
  device (such as the RStudio plot pane), or `getOption("device")`.
- `cell_height` values larger than the default of 0.15 leave less width for text.
- `page_by` groups labeled `"-----"` no longer use a line on the page.

### Text encoding

- Backslashes and braces appear literally unless they are part of a LaTeX command, a shortcut such as
  `{^a}`, or a known RTF control word. A value such as `BMI }25` no longer removes the rest of the table.
  To display a backslash before a command name, write `"\\\\"`.
- Only complete LaTeX command names are converted, so paths such as `C:\summary\input.sas` display
  correctly. For a symbol before a letter, write `"{\\dagger}a"` instead of `"\\daggera"`.
- Non-ASCII characters (such as `°`, `é`, and `≥`) display correctly without setting `use_i18n = TRUE`.
  Setting `use_i18n = TRUE` now only adds the SimSun font to the font table.
- Non-ASCII characters are written as `\uc1\u233*` instead of `\uc1\u233?`.
- `>=` and `<=` no longer add a space after the symbol.
- Repeated letters in `text_format` have no effect. For example, `"bb"` writes `\b` once.
- `rtf_rich_text()` writes only the attributes defined in the theme, so tagged text inherits the font and
  font size of the surrounding text instead of using 12 point. LaTeX conversion of rich text follows
  `text_convert` of the component that displays it.
- Color control words typed in text (such as `{\cf26 text}`) display in color.

### Column headers and borders

- Column headers without `col_rel_width` inherit the column widths of `rtf_body()` if they have one cell
  per displayed column. Use `col_rel_width = 1` for equal widths.
- `rtf_colheader()` replaces the default column header, even when called after `rtf_body()`. Without
  text, it formats the default column header.
- `border_first` in `rtf_page()` appears above the first row of a table without a column header, even when
  that row is a `page_by` label.
- `text_space_before`, `text_space_after`, `border_width`, and `cell_vertical_justification` apply to the
  correct columns when they have one value per column.
- Column positions are rounded so the last column ends at the table width. Positions can change by a few
  twips.

### Titles, footnotes, page headers, and figures

- `rtf_footnote("")` and `rtf_source("")` no longer add an empty row or paragraph.
- Lines of a title, subline, footnote, or source with different formats become separate paragraphs or
  rows. The first value no longer applies to all lines, and lines are no longer repeated.
- Page headers and page footers are written once per document instead of once per page.
  `\pagenumber_hardcoding` is now a field in them, and numbering restarts at 1 for each file with
  this field combined by `assemble_rtf()`.
- In a list of tables, a table without a title and subline inherits them from the preceding table.
  Tables on one page that have the same title display it once.
- Sublines of several `subline_by` columns follow the order of the argument.
- With `pageby_row = "first_row"` and several `page_by` variables, each record appears once on a page and
  uses the columns of the table.
- Figures are written inside their aligned paragraph, so LibreOffice no longer displays them on the left.
- `assemble_rtf()` keeps the page size, orientation, margins, page header, and page footer of each file.

## New features

- Add `write_pdf()` to convert encoded RTF to PDF with LibreOffice.
- Add `rows_per_page` to `rtf_body()` to set the number of table body rows per page. For example,
  `rows_per_page = c(5, 6)` displays the first 5 rows on page 1 and the next 6 rows on page 2 (#290).
- Write `\\_` or `\\^` (for example, `"SITE\\_0011"`) to print a literal underscore or caret when
  `text_convert = TRUE` (#299).
- Add `utf8_to_rtf()` to replace `utf8Tortf()`.
- Add the border types `"thick"`, `"triple"`, `"wavy"`, `"double-wavy"`, `"striped"`, `"embossed"`,
  `"engraved"`, and `"frame"`. Among these, LibreOffice renders only `"embossed"` and `"engraved"`.
  rtflite names such as `"dashed"` are also accepted.
- Add `fig_align` to `rtf_figure()`.
- Add `text_hyphenation` to `rtf_body()`, `rtf_footnote()`, `rtf_source()`, `rtf_page_header()`, and
  `rtf_page_footer()`, and `text_indent_reference` to `rtf_page_header()` and `rtf_page_footer()`.
- `rtf_body()` accepts zero-row data frames.
- `rtf_encode()` accepts lists of tables in which several tables have multiple pages, or only some use
  `page_by`.
- `cell_nrow` in `rtf_footnote()`, `rtf_source()`, and `rtf_colheader()` sets the number of lines used for
  page breaks.
- `text_space` in `rtf_body()` and `rtf_colheader()`, and `text_hyphenation` in `rtf_colheader()`, now
  take effect.
- `col_rel_width` in `rtf_body()` can omit `page_by` and `subline_by` columns. The `page_by` label
  `"-----"` can be used in groups that are not adjacent.
- Text and border arguments of sublines, footnotes, and sources accept one value per line. Colors accept
  `""` for no color.
- `rtf_rich_text()` accepts character vectors, text without tags, and nested tags. `theme` extends the
  default tags `.emph` and `.strong` instead of replacing them.
- Convert the LaTeX commands `\times` and `\div`.
- `rtf_read_figure()` accepts `.jpg` files and uppercase extensions.
- `assemble_rtf()` combines files created by rtflite.
- `write_rtf()` and `assemble_docx()` create the output directory if it does not exist.
- r2rtf finds LibreOffice as `soffice` or under any version number. To set its path, use
  `options(r2rtf.libreoffice = "/path/to/soffice")`.

## Deprecated

- `utf8Tortf()` is deprecated. Use `utf8_to_rtf()`.
- `last_row` in `rtf_body()` and `landscape` in `assemble_rtf()` have no effect and now warn when set.

## Bug fixes

### Pagination and grouping

- `page_by` section header rows always stay on the same page as their first data row. Making room for
  footnotes and sources on the last page no longer separates them or fails with "The page contain now
  table" (#298).
- `page_by` headers repeated on subsequent pages come from the correct section when `subline_by` is used,
  and include all levels when there are three or more `page_by` variables or
  `pageby_row = "first_row"`.
- `page_by`, `subline_by`, and `group_by` no longer merge different groups whose values contain a hyphen.
- `group_by` works with `pageby_row = "first_row"`, and with `page_by` or `subline_by` when the table
  displays one column. `page_by` columns can be named `subline`, `page`, or `nrow`.
- The `page_by` label `"-----"` hides only the row of its own variable, and no longer removes the first
  record of the group when `pageby_row = "first_row"`.
- `border_last` in `rtf_page()` appears below the last row when the footnote or source is only on the
  first page.

### Tables and attributes

- Output no longer depends on the order in which `rtf_page()`, `rtf_title()`, `rtf_body()`, and the other
  functions are called.
- Values changed after `rtf_body()` are displayed in tables with `page_by` or `subline_by`.
- Tables converted to a tibble or grouped with `dplyr::group_by()` produce the same output as a data
  frame.
- `border_color_first` and `border_color_last` in `rtf_page()` no longer write invalid RTF or remove the
  border colors of `rtf_body()`. In `rtf_body()`, they no longer require `border_color_top` and
  `border_color_bottom`.
- Fractional values in twips are rounded, and large numbers are no longer written with an exponent.
- The font family of Cambria is written as `\froman` instead of `\ffroman`. This changes the font table of
  every RTF file.

### Text

- Text without a declared encoding (for example, from `read.csv()`) displays correctly in every locale.
- `\totalpage` and `\pagenumber_hardcoding` are replaced only when used as page-number commands, and work
  in documents with figures.
- Numbers and hyphens directly after a control word are displayed, as in `LS mean\line-0.53`.
- Shortcuts such as `^` in one line of a footnote or source no longer format the lines below it.
- Line breaks between two words display as a space when `text_convert = FALSE`.
- LaTeX accents with braces (such as `\bar{x}`) apply to the text in the braces, and commands that start
  with the name of another command (such as `\langle`) convert to their own symbol.
- `utf8_to_rtf()` returns the correct code for U+8000 and for characters after U+FFFF, such as emoji.

### Files

- `write_docx()` and `write_html()` support special characters in file names, run while LibreOffice is
  open, run in parallel, and raise an error if the conversion fails.
- `write_html()` embeds figures in the HTML file and keeps all lines of titles and footnotes.
- `assemble_rtf()` no longer loses tables from files created with `rtf_page(use_i18n = TRUE)`, and
  displays non-ASCII characters in files from earlier versions.
- `assemble_docx()` uses the page size of each input file instead of A4, and starts each file on the next
  page. Page orientation is still controlled by `landscape`.

### Compatibility with earlier R versions

- r2rtf works with R versions before 4.4.0 again. Versions 1.2.0 to 1.3.1 used `%||%` without defining it
  and failed with `could not find function "%||%"`.
- LaTeX commands convert to the correct character in R 3.5 and R 3.6.

# r2rtf 1.3.1

## What's Changed
* Update author and contributor roles in DESCRIPTION by @wangben718 in https://github.com/Merck/r2rtf/pull/293


# r2rtf 1.3.0

## New features

- Add `write_docx()` and `write_html()` to output encoded RTF to DOCX/HTML
  via LibreOffice (@elong0527, #281).
- Add `\\pagenumber_hardcoding` control word for table-relative page numbering
  in multi-page tables (@wangben718, #283).

## Bug fixes

- Remove trailing whitespace after `\\totalpage` to avoid emitting extra spaces
  and support page-aware substitution (@elong0527, #280).
- `strwidth()` and `par()` calls no longer leak a graphics device when no device
  is active, preventing unwanted `Rplots.pdf` output (@nanxstats, #285).

## Improvements

- Update vignette examples to avoid misleading footer/source labels (@wangben718, #286).

## Maintenance

- Include `tests/testthat/_snaps/` in the built package to satisfy testthat
  snapshot requirements and fix `R CMD check` with testthat >= 3.3.0
  (@elong0527, #282).

# r2rtf 1.2.0

## New features

- Add internationalization (i18n) support with `use_i18n` parameter in `rtf_page()`
  to enable SimSun font for Chinese character support in RTF documents (#256).
- Add `text_hyphenation` parameter to `rtf_title()`, `rtf_colheader()`, and
  `rtf_subline()` functions to control text hyphenation in RTF output (#235).

## Improvements

- Refactor font type table to use a data frame structure for better maintainability (#264).

# r2rtf 1.1.4

## Bug fixes

- Support setting text color properly when encoding figures into RTF
  (@elong0527, #252).

## Improvements

- Safeguard code examples and tests against a rare situation where officer
  could miss its underlying dependency systemfonts (@nanxstats, #249).

# r2rtf 1.1.3

## Bug fixes

- Fix `unlist()` usage in `as_rtf_footnote()` which could result in errors
  for downstream code under R >= 4.5.0 (@nanxstats, #245).

# r2rtf 1.1.2

## Improvements

* Fine-tune the symbol to ANSI and Unicode converter for faster, safer, and
  more robust conversion (thanks, @yihui, #217).
* Use code to generate the Unicode/LaTeX mapping table, to replace the previous
  `R/sysdata.rda` solution. Now the mapping table is directly accessible
  via `r2rtf:::unicode_latex` (thanks, @yihui, #218).

# r2rtf 1.1.1

## Bug fixes

* Fix bug when converting UTF-8 code >= 128 (#194).

## Improvements

* Add LibreOffice 7.6 support and improve error messages style (#198).
* Update `.docx` and `.html` artifacts in `vignettes/` (#206).

# r2rtf 1.1.0

## New features

* Add `r2rtf_ric_text()` to allow inline formatting (#184).

## Improvements

* Use the native pipe in unit testing (#179).

# r2rtf 1.0.4

## Bug fixes

* Page size of the first page is different from the other pages (#174).

# r2rtf 1.0.3

## Bug fixes

* Properly display cell height in HTML output (#66).
* Fix an issue when `group_by` and `page_by` are used together (#168).

# r2rtf 1.0.2

## Bug fixes

* Display proper indentation for footnote and data source (#141).
* Fix an issue when a column only contains missing value (#146).

## Improvements

* Improve grammar and style for the main vignette (@howardbaek, #144).
* Add LibreOffice 7.4 and 7.5 support (#156).
* Add citation details (#155).

# r2rtf 1.0.1

## New features

* Enable vertical alignment (#136).

## Improvements

* Add support for LibreOffice 7.3 (#92).

# r2rtf 1.0.0

## New features

* Add new functions: `assemble_docx()` and `assemble_rtf()`.

## Bug fixes

* `rtf_encode()` fails when data contains `NA` and fixed-width font is used (#118).
* Avoid error when `cell_nrow = 1` (#108, #109).

## Improvements

* Update copyright text.

# r2rtf 0.3.5

## Bug fixes

* Avoid warning messages on matrix dimension in R >= 4.2.0 (#101).
* Vectorized text justification for `rtf_title()`, `rtf_footnote()`, and other functions (#98).

# r2rtf 0.3.4

## Bug fixes

* `utf8Tortf()` provides additional "-".

## Improvements

* Update maintainer email.

# r2rtf 0.3.3

## Improvements

* `rtf_page()` now has a new argument `use_color`.

## Bug fixes

* Convert to proper RTF code.
* `rft_encode()` does not add footnote and source to all pages for `doc_type = "figure"` (#90).

# r2rtf 0.3.2

## New features

* The new function `rtf_read_figure()` supports `jpeg` and `emf` formats for reading figures (#65).

## Bug fixes

* Avoid using `as.vector` for `data.frame` (#74).
* Proper alignment to transfer `html` (#61).

## Improvements

* Avoid specific LibreOffice version (#68).

# r2rtf 0.3.1

## New features

* New argument `cell_vertical_alignment` in `rtf_*()` functions (#49, #52).
* New argument `verbose` in `rtf_encode_list()` and `rtf_encode_table()` (#38).

## Bug fixes

* `unicode_latex` not found (#50).
* Vertical align column headers (#49, #52).
* Vectorize text formatting arguments in `rtf_page_header()` and `rtf_page_footer()` (#47, #53).
* `text_format` issue with all value equal to `""` (#40).
* r2rtf needs to work properly with `group_by()` (#36).

# r2rtf 0.3.0

## New features

* New experimental internal function `rtf_convert_format()`.
* New argument `pageby_row` in `rtf_body()` to display first row instead of
  `page_by` variable when `pageby_row = "first_row"`.
* New argument `subline_by` in `rtf_body` to display subline by an variable.
* New argument `text_indent_reference` to allow user to control reference of
  indent from page margin or table border (#12).
* New internal function `rtf_subset()` to subset an RTF table object.

## Bug fixes

* `group_by` can be used when `page_by = NULL`.
* `page_by` cannot sort format style in `rtf_body()`.
* Ensure consistent font size with blank cell (#14).

## Improvements

* Rename datasets with prefix `r2rtf_` to avoid conflicts with other namespaces.
* Enable special place holder `"-----"` in `page_by` variable to suppress line
  displayed in the `page_by` variable. See example 2 in
  `vignettes/example-pageby-groupby.Rmd`.

# r2rtf 0.2.0

## New features

* Add `rtf_subline()`, `rtf_page_header()`, and `rtf_page_footer()`.
* Add `rtf_page()` to set page related attributes.
* Introduce argument `text_convert` to allow fixed string.
* Add argument `as_table` in `rtf_footnote()` and `rtf_source()` to allow
  footnote and data source inside or outside of a table.
* Refactor the `pageby` feature to enable the `group_by` feature.
  Add `vignettes/example-pageby.Rmd` to illustrate new `pageby` features.
* Define `obj_rtf_border` and `obj_rtf_text` objects to standardize
  border and text attributes.

## Improvements

* Add example ADaM datasets.
* Add validation tracker in `inst/` and test cases in `tests/`.

# r2rtf 0.1.1

* Standardize input from `gt_tbl` to `tbl`.
* Resolve UTF-8 encoding.

# r2rtf 0.1.0 (Unpublished)

* Added a `NEWS.md` file to track changes to the package.
* Initial version.
