# Changelog

## r2rtf 2.0.0

r2rtf and the Python package
[rtflite](https://github.com/pharmaverse/rtflite) now aim to produce
identical RTF for the same table. Remaining differences between the two
packages are documented in
[KNOWN_DIFFERENCES.md](https://github.com/Merck/r2rtf/blob/master/KNOWN_DIFFERENCES.md).

Read the “Breaking changes” and “Changes in output” sections before
upgrading existing projects:

- Invalid, recycled, or ignored arguments now raise an error naming the
  argument.
- Page breaks can move, because r2rtf measures text more accurately and
  keeps each page within `nrow` lines.
- Backslashes and braces in text appear literally unless they are part
  of a command or shortcut.
- A document has one page header and one page footer. Use
  [`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md)
  to combine tables with different ones.

### Breaking changes

#### Argument validation

- Arguments with the wrong number of values raise an error instead of
  being recycled or truncated. Table arguments take one value, one value
  per column, or one value per cell. Arguments for titles, sublines,
  footnotes, sources, page headers, and page footers take one value or
  one value per line.
- Abbreviated option values (such as `page_footnote = "l"`) raise an
  error instead of silently dropping footnotes or writing `NA` to the
  RTF.
- `NULL`, missing, and infinite values raise an error for arguments that
  require a value. For all rows on one page, replace `nrow = Inf` with a
  large number such as `nrow = 1e6`.
- Missing values raise an error in `page_by` and `subline_by` columns,
  and in the text of titles, sublines, footnotes, sources, page headers,
  and page footers.
- `border_first`, `border_last`, `border_color_first`,
  `border_color_last`, `cell_justification`, `cell_nrow`, `fig_width`,
  `fig_height`, and `text_indent_reference` reject invalid values. A
  `border_width` that rounds to 0 raises an error.
- `col_rel_width` must be positive. In
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md), a
  width of 0 for a `page_by` column hides its section header rows.
- [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md)
  raises an error for list, data frame, and multi-column matrix columns.
  Convert them to character first, for example with
  `vapply(tbl$x, toString, "")`.
- [`rtf_rich_text()`](https://merck.github.io/r2rtf/reference/rtf_rich_text.md)
  raises an error for a tag without a following space, an unmatched
  brace in tagged text, or an invalid `theme`. Values in a `theme` style
  must be named.

#### Encoding

- [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md)
  raises an error if the input is not a table, or if
  `doc_type = "figure"` is used with a table. `rtf_encode(NULL)` warns
  and returns an empty document.
- [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md)
  raises an error if `nrow` in
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md) is
  too small to fit one row with the title, column header, footnote, and
  source. The message states the required number of lines.
- [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md)
  raises an error if a table is no longer valid after changes made since
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md),
  for example if columns were reordered.
- [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md)
  raises an error if tables in a list have different page headers or
  page footers. Use
  [`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md)
  instead.

#### Reading, writing, and assembling files

- [`write_rtf()`](https://merck.github.io/r2rtf/reference/write_rtf.md),
  [`write_docx()`](https://merck.github.io/r2rtf/reference/write_docx.md),
  and
  [`write_html()`](https://merck.github.io/r2rtf/reference/write_html.md)
  raise an error if the input is not RTF code, for example if
  [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md)
  was not called.
- [`rtf_read_figure()`](https://merck.github.io/r2rtf/reference/rtf_read_figure.md)
  accepts only `.png`, `.jpg`, `.jpeg`, and `.emf` files, and raises an
  error for empty files.
- [`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md)
  and
  [`assemble_docx()`](https://merck.github.io/r2rtf/reference/assemble_docx.md)
  raise an error if an input file does not exist, instead of omitting it
  with a warning.
- [`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md)
  raises an error if `output` does not end in `.rtf`, if an input file
  is truncated or malformed, or if input files number their fonts
  differently.

### Changes in output

#### Pagination

- A page has at most `nrow` lines, unless one row is taller than a page
  or `rows_per_page` defines the pages. Line breaks, empty lines,
  `text_space`, and the components of each table in a list now count
  toward `nrow`.
- Text width is based on the displayed characters, so LaTeX commands,
  control words, and
  [`rtf_rich_text()`](https://merck.github.io/r2rtf/reference/rtf_rich_text.md)
  tags are no longer measured as text. Estimates are more accurate for
  words wider than their cell, for text with line breaks, for Chinese,
  Japanese, and Korean text, and for Courier New, Georgia, and Symbol.
- Text width no longer depends on the operating system, the R version,
  the locale, an open graphics device (such as the RStudio plot pane),
  or `getOption("device")`.
- `cell_height` values larger than the default of 0.15 leave less width
  for text.
- `page_by` groups labeled `"-----"` no longer use a line on the page.

#### Text encoding

- Backslashes and braces appear literally unless they are part of a
  LaTeX command, a shortcut such as `{^a}`, or a known RTF control word.
  A value such as `BMI }25` no longer removes the rest of the table. To
  display a backslash before a command name, write `"\\\\"`.
- Only complete LaTeX command names are converted, so paths such as
  `C:\summary\input.sas` display correctly. For a symbol before a
  letter, write `"{\\dagger}a"` instead of `"\\daggera"`.
- Non-ASCII characters (such as `°`, `é`, and `≥`) display correctly
  without setting `use_i18n = TRUE`. Setting `use_i18n = TRUE` now only
  adds the SimSun font to the font table.
- Non-ASCII characters are written as `\uc1\u233*` instead of
  `\uc1\u233?`.
- `>=` and `<=` no longer add a space after the symbol.
- Repeated letters in `text_format` have no effect. For example, `"bb"`
  writes `\b` once.
- [`rtf_rich_text()`](https://merck.github.io/r2rtf/reference/rtf_rich_text.md)
  writes only the attributes defined in the theme, so tagged text
  inherits the font and font size of the surrounding text instead of
  using 12 point. LaTeX conversion of rich text follows `text_convert`
  of the component that displays it.
- Color control words typed in text (such as `{\cf26 text}`) display in
  color.

#### Column headers and borders

- Column headers without `col_rel_width` inherit the column widths of
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md) if
  they have one cell per displayed column. Use `col_rel_width = 1` for
  equal widths.
- [`rtf_colheader()`](https://merck.github.io/r2rtf/reference/rtf_colheader.md)
  replaces the default column header, even when called after
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md).
  Without text, it formats the default column header.
- `border_first` in
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md)
  appears above the first row of a table without a column header, even
  when that row is a `page_by` label.
- `text_space_before`, `text_space_after`, `border_width`, and
  `cell_vertical_justification` apply to the correct columns when they
  have one value per column.
- Column positions are rounded so the last column ends at the table
  width. Positions can change by a few twips.

#### Titles, footnotes, page headers, and figures

- `rtf_footnote("")` and `rtf_source("")` no longer add an empty row or
  paragraph.
- Lines of a title, subline, footnote, or source with different formats
  become separate paragraphs or rows. The first value no longer applies
  to all lines, and lines are no longer repeated.
- Page headers and page footers are written once per document instead of
  once per page. `\pagenumber_hardcoding` is now a field in them, and
  numbering restarts at 1 for each file with this field combined by
  [`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md).
- In a list of tables, a table without a title and subline inherits them
  from the preceding table. Tables on one page that have the same title
  display it once.
- Sublines of several `subline_by` columns follow the order of the
  argument.
- With `pageby_row = "first_row"` and several `page_by` variables, each
  record appears once on a page and uses the columns of the table.
- Figures are written inside their aligned paragraph, so LibreOffice no
  longer displays them on the left.
- [`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md)
  keeps the page size, orientation, margins, page header, and page
  footer of each file.

### New features

- Add
  [`write_pdf()`](https://merck.github.io/r2rtf/reference/write_pdf.md)
  to convert encoded RTF to PDF with LibreOffice.
- Add `rows_per_page` to
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md) to
  set the number of table body rows per page. For example,
  `rows_per_page = c(5, 6)` displays the first 5 rows on page 1 and the
  next 6 rows on page 2
  ([\#290](https://github.com/Merck/r2rtf/issues/290)).
- Write `\\_` or `\\^` (for example, `"SITE\\_0011"`) to print a literal
  underscore or caret when `text_convert = TRUE`
  ([\#299](https://github.com/Merck/r2rtf/issues/299)).
- Add
  [`utf8_to_rtf()`](https://merck.github.io/r2rtf/reference/utf8_to_rtf.md)
  to replace
  [`utf8Tortf()`](https://merck.github.io/r2rtf/reference/utf8_to_rtf.md).
- Add the border types `"thick"`, `"triple"`, `"wavy"`, `"double-wavy"`,
  `"striped"`, `"embossed"`, `"engraved"`, and `"frame"`. Among these,
  LibreOffice renders only `"embossed"` and `"engraved"`. rtflite names
  such as `"dashed"` are also accepted.
- Add `fig_align` to
  [`rtf_figure()`](https://merck.github.io/r2rtf/reference/rtf_figure.md).
- Add `text_hyphenation` to
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md),
  [`rtf_footnote()`](https://merck.github.io/r2rtf/reference/rtf_footnote.md),
  [`rtf_source()`](https://merck.github.io/r2rtf/reference/rtf_source.md),
  [`rtf_page_header()`](https://merck.github.io/r2rtf/reference/rtf_page_header.md),
  and
  [`rtf_page_footer()`](https://merck.github.io/r2rtf/reference/rtf_page_footer.md),
  and `text_indent_reference` to
  [`rtf_page_header()`](https://merck.github.io/r2rtf/reference/rtf_page_header.md)
  and
  [`rtf_page_footer()`](https://merck.github.io/r2rtf/reference/rtf_page_footer.md).
- [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md)
  accepts zero-row data frames.
- [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md)
  accepts lists of tables in which several tables have multiple pages,
  or only some use `page_by`.
- `cell_nrow` in
  [`rtf_footnote()`](https://merck.github.io/r2rtf/reference/rtf_footnote.md),
  [`rtf_source()`](https://merck.github.io/r2rtf/reference/rtf_source.md),
  and
  [`rtf_colheader()`](https://merck.github.io/r2rtf/reference/rtf_colheader.md)
  sets the number of lines used for page breaks.
- `text_space` in
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md)
  and
  [`rtf_colheader()`](https://merck.github.io/r2rtf/reference/rtf_colheader.md),
  and `text_hyphenation` in
  [`rtf_colheader()`](https://merck.github.io/r2rtf/reference/rtf_colheader.md),
  now take effect.
- `col_rel_width` in
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md)
  can omit `page_by` and `subline_by` columns. The `page_by` label
  `"-----"` can be used in groups that are not adjacent.
- Text and border arguments of sublines, footnotes, and sources accept
  one value per line. Colors accept `""` for no color.
- [`rtf_rich_text()`](https://merck.github.io/r2rtf/reference/rtf_rich_text.md)
  accepts character vectors, text without tags, and nested tags. `theme`
  extends the default tags `.emph` and `.strong` instead of replacing
  them.
- Convert the LaTeX commands `\times` and `\div`.
- [`rtf_read_figure()`](https://merck.github.io/r2rtf/reference/rtf_read_figure.md)
  accepts `.jpg` files and uppercase extensions.
- [`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md)
  combines files created by rtflite.
- [`write_rtf()`](https://merck.github.io/r2rtf/reference/write_rtf.md)
  and
  [`assemble_docx()`](https://merck.github.io/r2rtf/reference/assemble_docx.md)
  create the output directory if it does not exist.
- r2rtf finds LibreOffice as `soffice` or under any version number. To
  set its path, use `options(r2rtf.libreoffice = "/path/to/soffice")`.

### Deprecated

- [`utf8Tortf()`](https://merck.github.io/r2rtf/reference/utf8_to_rtf.md)
  is deprecated. Use
  [`utf8_to_rtf()`](https://merck.github.io/r2rtf/reference/utf8_to_rtf.md).
- `last_row` in
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md)
  and `landscape` in
  [`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md)
  have no effect and now warn when set.

### Bug fixes

#### Pagination and grouping

- `page_by` section header rows always stay on the same page as their
  first data row. Making room for footnotes and sources on the last page
  no longer separates them or fails with “The page contain now table”
  ([\#298](https://github.com/Merck/r2rtf/issues/298)).
- `page_by` headers repeated on subsequent pages come from the correct
  section when `subline_by` is used, and include all levels when there
  are three or more `page_by` variables or `pageby_row = "first_row"`.
- `page_by`, `subline_by`, and `group_by` no longer merge different
  groups whose values contain a hyphen.
- `group_by` works with `pageby_row = "first_row"`, and with `page_by`
  or `subline_by` when the table displays one column. `page_by` columns
  can be named `subline`, `page`, or `nrow`.
- The `page_by` label `"-----"` hides only the row of its own variable,
  and no longer removes the first record of the group when
  `pageby_row = "first_row"`.
- `border_last` in
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md)
  appears below the last row when the footnote or source is only on the
  first page.

#### Tables and attributes

- Output no longer depends on the order in which
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md),
  [`rtf_title()`](https://merck.github.io/r2rtf/reference/rtf_title.md),
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md),
  and the other functions are called.
- Values changed after
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md)
  are displayed in tables with `page_by` or `subline_by`.
- Tables converted to a tibble or grouped with
  [`dplyr::group_by()`](https://dplyr.tidyverse.org/reference/group_by.html)
  produce the same output as a data frame.
- `border_color_first` and `border_color_last` in
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md) no
  longer write invalid RTF or remove the border colors of
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md).
  In
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md),
  they no longer require `border_color_top` and `border_color_bottom`.
- Fractional values in twips are rounded, and large numbers are no
  longer written with an exponent.
- The font family of Cambria is written as `\froman` instead of
  `\ffroman`. This changes the font table of every RTF file.

#### Text

- Text without a declared encoding (for example, from
  [`read.csv()`](https://rdrr.io/r/utils/read.table.html)) displays
  correctly in every locale.
- `\totalpage` and `\pagenumber_hardcoding` are replaced only when used
  as page-number commands, and work in documents with figures.
- Numbers and hyphens directly after a control word are displayed, as in
  `LS mean\line-0.53`.
- Shortcuts such as `^` in one line of a footnote or source no longer
  format the lines below it.
- Line breaks between two words display as a space when
  `text_convert = FALSE`.
- LaTeX accents with braces (such as `\bar{x}`) apply to the text in the
  braces, and commands that start with the name of another command (such
  as `\langle`) convert to their own symbol.
- [`utf8_to_rtf()`](https://merck.github.io/r2rtf/reference/utf8_to_rtf.md)
  returns the correct code for U+8000 and for characters after U+FFFF,
  such as emoji.

#### Files

- [`write_docx()`](https://merck.github.io/r2rtf/reference/write_docx.md)
  and
  [`write_html()`](https://merck.github.io/r2rtf/reference/write_html.md)
  support special characters in file names, run while LibreOffice is
  open, run in parallel, and raise an error if the conversion fails.
- [`write_html()`](https://merck.github.io/r2rtf/reference/write_html.md)
  embeds figures in the HTML file and keeps all lines of titles and
  footnotes.
- [`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md)
  no longer loses tables from files created with
  `rtf_page(use_i18n = TRUE)`, and displays non-ASCII characters in
  files from earlier versions.
- [`assemble_docx()`](https://merck.github.io/r2rtf/reference/assemble_docx.md)
  uses the page size of each input file instead of A4, and starts each
  file on the next page. Page orientation is still controlled by
  `landscape`.

#### Compatibility with earlier R versions

- r2rtf works with R versions before 4.4.0 again. Versions 1.2.0 to
  1.3.1 used `%||%` without defining it and failed with
  `could not find function "%||%"`.
- LaTeX commands convert to the correct character in R 3.5 and R 3.6.

## r2rtf 1.3.1

CRAN release: 2026-06-10

### What’s Changed

- Update author and contributor roles in DESCRIPTION by
  [@wangben718](https://github.com/wangben718) in
  <https://github.com/Merck/r2rtf/pull/293>

## r2rtf 1.3.0

CRAN release: 2026-01-09

### New features

- Add
  [`write_docx()`](https://merck.github.io/r2rtf/reference/write_docx.md)
  and
  [`write_html()`](https://merck.github.io/r2rtf/reference/write_html.md)
  to output encoded RTF to DOCX/HTML via LibreOffice
  ([@elong0527](https://github.com/elong0527),
  [\#281](https://github.com/Merck/r2rtf/issues/281)).
- Add `\\pagenumber_hardcoding` control word for table-relative page
  numbering in multi-page tables
  ([@wangben718](https://github.com/wangben718),
  [\#283](https://github.com/Merck/r2rtf/issues/283)).

### Bug fixes

- Remove trailing whitespace after `\\totalpage` to avoid emitting extra
  spaces and support page-aware substitution
  ([@elong0527](https://github.com/elong0527),
  [\#280](https://github.com/Merck/r2rtf/issues/280)).
- [`strwidth()`](https://rdrr.io/r/graphics/strwidth.html) and
  [`par()`](https://rdrr.io/r/graphics/par.html) calls no longer leak a
  graphics device when no device is active, preventing unwanted
  `Rplots.pdf` output ([@nanxstats](https://github.com/nanxstats),
  [\#285](https://github.com/Merck/r2rtf/issues/285)).

### Improvements

- Update vignette examples to avoid misleading footer/source labels
  ([@wangben718](https://github.com/wangben718),
  [\#286](https://github.com/Merck/r2rtf/issues/286)).

### Maintenance

- Include `tests/testthat/_snaps/` in the built package to satisfy
  testthat snapshot requirements and fix `R CMD check` with testthat \>=
  3.3.0 ([@elong0527](https://github.com/elong0527),
  [\#282](https://github.com/Merck/r2rtf/issues/282)).

## r2rtf 1.2.0

CRAN release: 2025-08-22

### New features

- Add internationalization (i18n) support with `use_i18n` parameter in
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md) to
  enable SimSun font for Chinese character support in RTF documents
  ([\#256](https://github.com/Merck/r2rtf/issues/256)).
- Add `text_hyphenation` parameter to
  [`rtf_title()`](https://merck.github.io/r2rtf/reference/rtf_title.md),
  [`rtf_colheader()`](https://merck.github.io/r2rtf/reference/rtf_colheader.md),
  and
  [`rtf_subline()`](https://merck.github.io/r2rtf/reference/rtf_subline.md)
  functions to control text hyphenation in RTF output
  ([\#235](https://github.com/Merck/r2rtf/issues/235)).

### Improvements

- Refactor font type table to use a data frame structure for better
  maintainability ([\#264](https://github.com/Merck/r2rtf/issues/264)).

## r2rtf 1.1.4

CRAN release: 2025-03-11

### Bug fixes

- Support setting text color properly when encoding figures into RTF
  ([@elong0527](https://github.com/elong0527),
  [\#252](https://github.com/Merck/r2rtf/issues/252)).

### Improvements

- Safeguard code examples and tests against a rare situation where
  officer could miss its underlying dependency systemfonts
  ([@nanxstats](https://github.com/nanxstats),
  [\#249](https://github.com/Merck/r2rtf/issues/249)).

## r2rtf 1.1.3

CRAN release: 2025-02-28

### Bug fixes

- Fix [`unlist()`](https://rdrr.io/r/base/unlist.html) usage in
  `as_rtf_footnote()` which could result in errors for downstream code
  under R \>= 4.5.0 ([@nanxstats](https://github.com/nanxstats),
  [\#245](https://github.com/Merck/r2rtf/issues/245)).

## r2rtf 1.1.2

CRAN release: 2025-02-21

### Improvements

- Fine-tune the symbol to ANSI and Unicode converter for faster, safer,
  and more robust conversion (thanks,
  [@yihui](https://github.com/yihui),
  [\#217](https://github.com/Merck/r2rtf/issues/217)).
- Use code to generate the Unicode/LaTeX mapping table, to replace the
  previous `R/sysdata.rda` solution. Now the mapping table is directly
  accessible via `r2rtf:::unicode_latex` (thanks,
  [@yihui](https://github.com/yihui),
  [\#218](https://github.com/Merck/r2rtf/issues/218)).

## r2rtf 1.1.1

CRAN release: 2023-10-25

### Bug fixes

- Fix bug when converting UTF-8 code \>= 128
  ([\#194](https://github.com/Merck/r2rtf/issues/194)).

### Improvements

- Add LibreOffice 7.6 support and improve error messages style
  ([\#198](https://github.com/Merck/r2rtf/issues/198)).
- Update `.docx` and `.html` artifacts in `vignettes/`
  ([\#206](https://github.com/Merck/r2rtf/issues/206)).

## r2rtf 1.1.0

CRAN release: 2023-07-10

### New features

- Add `r2rtf_ric_text()` to allow inline formatting
  ([\#184](https://github.com/Merck/r2rtf/issues/184)).

### Improvements

- Use the native pipe in unit testing
  ([\#179](https://github.com/Merck/r2rtf/issues/179)).

## r2rtf 1.0.4

CRAN release: 2023-06-18

### Bug fixes

- Page size of the first page is different from the other pages
  ([\#174](https://github.com/Merck/r2rtf/issues/174)).

## r2rtf 1.0.3

CRAN release: 2023-05-26

### Bug fixes

- Properly display cell height in HTML output
  ([\#66](https://github.com/Merck/r2rtf/issues/66)).
- Fix an issue when `group_by` and `page_by` are used together
  ([\#168](https://github.com/Merck/r2rtf/issues/168)).

## r2rtf 1.0.2

CRAN release: 2023-05-01

### Bug fixes

- Display proper indentation for footnote and data source
  ([\#141](https://github.com/Merck/r2rtf/issues/141)).
- Fix an issue when a column only contains missing value
  ([\#146](https://github.com/Merck/r2rtf/issues/146)).

### Improvements

- Improve grammar and style for the main vignette
  ([@howardbaek](https://github.com/howardbaek),
  [\#144](https://github.com/Merck/r2rtf/issues/144)).
- Add LibreOffice 7.4 and 7.5 support
  ([\#156](https://github.com/Merck/r2rtf/issues/156)).
- Add citation details
  ([\#155](https://github.com/Merck/r2rtf/issues/155)).

## r2rtf 1.0.1

CRAN release: 2023-02-01

### New features

- Enable vertical alignment
  ([\#136](https://github.com/Merck/r2rtf/issues/136)).

### Improvements

- Add support for LibreOffice 7.3
  ([\#92](https://github.com/Merck/r2rtf/issues/92)).

## r2rtf 1.0.0

CRAN release: 2023-01-12

### New features

- Add new functions:
  [`assemble_docx()`](https://merck.github.io/r2rtf/reference/assemble_docx.md)
  and
  [`assemble_rtf()`](https://merck.github.io/r2rtf/reference/assemble_rtf.md).

### Bug fixes

- [`rtf_encode()`](https://merck.github.io/r2rtf/reference/rtf_encode.md)
  fails when data contains `NA` and fixed-width font is used
  ([\#118](https://github.com/Merck/r2rtf/issues/118)).
- Avoid error when `cell_nrow = 1`
  ([\#108](https://github.com/Merck/r2rtf/issues/108),
  [\#109](https://github.com/Merck/r2rtf/issues/109)).

### Improvements

- Update copyright text.

## r2rtf 0.3.5

CRAN release: 2022-05-17

### Bug fixes

- Avoid warning messages on matrix dimension in R \>= 4.2.0
  ([\#101](https://github.com/Merck/r2rtf/issues/101)).
- Vectorized text justification for
  [`rtf_title()`](https://merck.github.io/r2rtf/reference/rtf_title.md),
  [`rtf_footnote()`](https://merck.github.io/r2rtf/reference/rtf_footnote.md),
  and other functions
  ([\#98](https://github.com/Merck/r2rtf/issues/98)).

## r2rtf 0.3.4

CRAN release: 2022-04-08

### Bug fixes

- [`utf8Tortf()`](https://merck.github.io/r2rtf/reference/utf8_to_rtf.md)
  provides additional “-”.

### Improvements

- Update maintainer email.

## r2rtf 0.3.3

CRAN release: 2022-03-07

### Improvements

- [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md)
  now has a new argument `use_color`.

### Bug fixes

- Convert to proper RTF code.
- `rft_encode()` does not add footnote and source to all pages for
  `doc_type = "figure"`
  ([\#90](https://github.com/Merck/r2rtf/issues/90)).

## r2rtf 0.3.2

CRAN release: 2021-12-07

### New features

- The new function
  [`rtf_read_figure()`](https://merck.github.io/r2rtf/reference/rtf_read_figure.md)
  supports `jpeg` and `emf` formats for reading figures
  ([\#65](https://github.com/Merck/r2rtf/issues/65)).

### Bug fixes

- Avoid using `as.vector` for `data.frame`
  ([\#74](https://github.com/Merck/r2rtf/issues/74)).
- Proper alignment to transfer `html`
  ([\#61](https://github.com/Merck/r2rtf/issues/61)).

### Improvements

- Avoid specific LibreOffice version
  ([\#68](https://github.com/Merck/r2rtf/issues/68)).

## r2rtf 0.3.1

CRAN release: 2021-09-09

### New features

- New argument `cell_vertical_alignment` in `rtf_*()` functions
  ([\#49](https://github.com/Merck/r2rtf/issues/49),
  [\#52](https://github.com/Merck/r2rtf/issues/52)).
- New argument `verbose` in `rtf_encode_list()` and `rtf_encode_table()`
  ([\#38](https://github.com/Merck/r2rtf/issues/38)).

### Bug fixes

- `unicode_latex` not found
  ([\#50](https://github.com/Merck/r2rtf/issues/50)).
- Vertical align column headers
  ([\#49](https://github.com/Merck/r2rtf/issues/49),
  [\#52](https://github.com/Merck/r2rtf/issues/52)).
- Vectorize text formatting arguments in
  [`rtf_page_header()`](https://merck.github.io/r2rtf/reference/rtf_page_header.md)
  and
  [`rtf_page_footer()`](https://merck.github.io/r2rtf/reference/rtf_page_footer.md)
  ([\#47](https://github.com/Merck/r2rtf/issues/47),
  [\#53](https://github.com/Merck/r2rtf/issues/53)).
- `text_format` issue with all value equal to `""`
  ([\#40](https://github.com/Merck/r2rtf/issues/40)).
- r2rtf needs to work properly with
  [`group_by()`](https://dplyr.tidyverse.org/reference/group_by.html)
  ([\#36](https://github.com/Merck/r2rtf/issues/36)).

## r2rtf 0.3.0

CRAN release: 2021-06-01

### New features

- New experimental internal function `rtf_convert_format()`.
- New argument `pageby_row` in
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md) to
  display first row instead of `page_by` variable when
  `pageby_row = "first_row"`.
- New argument `subline_by` in `rtf_body` to display subline by an
  variable.
- New argument `text_indent_reference` to allow user to control
  reference of indent from page margin or table border
  ([\#12](https://github.com/Merck/r2rtf/issues/12)).
- New internal function `rtf_subset()` to subset an RTF table object.

### Bug fixes

- `group_by` can be used when `page_by = NULL`.
- `page_by` cannot sort format style in
  [`rtf_body()`](https://merck.github.io/r2rtf/reference/rtf_body.md).
- Ensure consistent font size with blank cell
  ([\#14](https://github.com/Merck/r2rtf/issues/14)).

### Improvements

- Rename datasets with prefix `r2rtf_` to avoid conflicts with other
  namespaces.
- Enable special place holder `"-----"` in `page_by` variable to
  suppress line displayed in the `page_by` variable. See example 2 in
  `vignettes/example-pageby-groupby.Rmd`.

## r2rtf 0.2.0

CRAN release: 2020-12-04

### New features

- Add
  [`rtf_subline()`](https://merck.github.io/r2rtf/reference/rtf_subline.md),
  [`rtf_page_header()`](https://merck.github.io/r2rtf/reference/rtf_page_header.md),
  and
  [`rtf_page_footer()`](https://merck.github.io/r2rtf/reference/rtf_page_footer.md).
- Add
  [`rtf_page()`](https://merck.github.io/r2rtf/reference/rtf_page.md) to
  set page related attributes.
- Introduce argument `text_convert` to allow fixed string.
- Add argument `as_table` in
  [`rtf_footnote()`](https://merck.github.io/r2rtf/reference/rtf_footnote.md)
  and
  [`rtf_source()`](https://merck.github.io/r2rtf/reference/rtf_source.md)
  to allow footnote and data source inside or outside of a table.
- Refactor the `pageby` feature to enable the `group_by` feature. Add
  `vignettes/example-pageby.Rmd` to illustrate new `pageby` features.
- Define `obj_rtf_border` and `obj_rtf_text` objects to standardize
  border and text attributes.

### Improvements

- Add example ADaM datasets.
- Add validation tracker in `inst/` and test cases in `tests/`.

## r2rtf 0.1.1

CRAN release: 2020-04-03

- Standardize input from `gt_tbl` to `tbl`.
- Resolve UTF-8 encoding.

## r2rtf 0.1.0 (Unpublished)

- Added a `NEWS.md` file to track changes to the package.
- Initial version.
