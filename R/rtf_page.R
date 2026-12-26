#    Copyright (c) 2022 Merck & Co., Inc., Rahway, NJ, USA and its affiliates. All rights reserved.
#
#    This file is part of the r2rtf program.
#
#    r2rtf is free software: you can redistribute it and/or modify
#    it under the terms of the GNU General Public License as published by
#    the Free Software Foundation, either version 3 of the License, or
#    (at your option) any later version.
#
#    This program is distributed in the hope that it will be useful,
#    but WITHOUT ANY WARRANTY; without even the implied warranty of
#    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
#    GNU General Public License for more details.
#
#    You should have received a copy of the GNU General Public License
#    along with this program.  If not, see <http://www.gnu.org/licenses/>.

#' Add RTF File Page Information
#'
#' @param tbl A data frame.
#' @param orientation Orientation in 'portrait' or 'landscape'.
#' @param width A numeric value of page width in inches.
#' @param height A numeric value of page height in inches.
#' @param margin A numeric vector of length 6 for page margins in inches, in the order left, right, top,
#'   bottom, header, and footer. A margin can be 0. The default depends on the page orientation and is
#'   set by `r2rtf:::set_margin("wma", orientation)`.
#' @param nrow Number of lines per page, including title, column header, footnote, and source. To control
#'   the number of table body rows per page, use `rows_per_page` in `rtf_body()`. When set,
#'   `rows_per_page` overrides `nrow` for page breaks, and r2rtf warns if any page exceeds `nrow` lines.
#' @param border_first First top border type of the whole table. Valid values are listed in
#'   `r2rtf:::border_type()$name`. `NULL` keeps the top border of the first row, and `""` removes it.
#' @param border_last Last bottom border type of the whole table. Valid values are listed in
#'   `r2rtf:::border_type()$name`. `NULL` keeps the bottom border of the last row, and `""` removes it.
#' @param border_color_first First top border color of the whole table. Defaults to `NULL` for black. Valid
#'   values are listed in `grDevices::colors()`. Use `""` for no color.
#' @param border_color_last Last bottom border color of the whole table. Defaults to `NULL` for black. Valid
#'   values are listed in `grDevices::colors()`. Use `""` for no color.
#' @param col_width A numeric value of total column width in inches. Default is
#'   `width - ifelse(orientation == "portrait", 2.25, 2.5)`.
#' @param use_color A logical value to use color in the output.
#' @param use_i18n A logical value to enable internationalization fonts (for example, SimSun for Chinese).
#'   Default is `FALSE`.
#'
#' @section Specification:
#' \if{latex}{
#'  \itemize{
#'
#'    \item Check if all argument types and values are valid inputs.
#'    \item Add attributes to `tbl` based on the inputs.
#'    \item Register the use of color in page attributes.
#'    \item Return to `tbl` with page attributes.
#'  }
#'  }
#' \if{html}{The contents of this section are shown in PDF user manual only.}
#'
#' @return the same data frame \code{tbl} with additional attributes for page features
#'
#' @examples
#' library(dplyr) # required to run examples
#' data(r2rtf_tbl1)
#' r2rtf_tbl1 %>%
#'   rtf_page() %>%
#'   attr("page")
#' @export
rtf_page <- function(tbl,
                     orientation = "portrait",
                     width = ifelse(orientation == "portrait", 8.5, 11),
                     height = ifelse(orientation == "portrait", 11, 8.5),
                     margin = set_margin("wma", orientation),
                     nrow = ifelse(orientation == "portrait", 40, 24),
                     border_first = "double",
                     border_last = "double",
                     border_color_first = NULL,
                     border_color_last = NULL,
                     col_width = width - ifelse(orientation == "portrait", 2.25, 2.5),
                     use_color = FALSE,
                     use_i18n = FALSE) {
  # Check argument type
  # Other default values depend on the orientation, so check it first
  check_value(orientation)
  check_args(orientation, type = c("character"), length = 1)
  match_arg(orientation, c("portrait", "landscape"))
  check_value(width)
  check_value(height)
  check_value(margin)
  check_args(width, type = c("integer", "numeric"), length = 1)
  check_args(height, type = c("integer", "numeric"), length = 1)
  check_args(margin, type = c("integer", "numeric"), length = 6)
  check_args(nrow, type = c("integer", "numeric"), length = 1)
  check_args(col_width, type = c("integer", "numeric"), length = 1)
  check_args(use_color, type = "logical", length = 1)
  check_value(use_color)
  check_args(use_i18n, type = "logical", length = 1)
  check_missing(use_i18n)

  # Figures do not have rows and columns
  if (is.data.frame(tbl)) {
    check_value(nrow)
    check_value(col_width)
  }

  # Convert tbl to a data frame, each column is a character
  if (any(class(tbl) %in% "data.frame")) tbl <- as_plain_data_frame(tbl)

  # Use the names of r2rtf for the names that rtflite uses
  border_first <- replace_alias(border_first, border_alias())
  border_last <- replace_alias(border_last, border_alias())

  # Check argument values
  check_number(width)
  check_number(height)
  check_number(margin, "zero")
  check_args(border_first, type = "character", length = 1)
  check_args(border_last, type = "character", length = 1)
  check_args(border_color_first, type = "character", length = 1)
  check_args(border_color_last, type = "character", length = 1)
  match_arg(border_first, border_type()$name)
  match_arg(border_last, border_type()$name)
  match_color(border_color_first)
  match_color(border_color_last)
  if (identical(border_color_first, "")) border_color_first <- NULL
  if (identical(border_color_last, "")) border_color_last <- NULL
  if (!is.null(nrow)) check_number(nrow)
  if (!is.null(col_width)) {
    if (missing(col_width) && !all(col_width > 0)) {
      stop("`width` is too small for the default value of `col_width`; got ", show_values(width), call. = FALSE)
    }
    check_number(col_width)
  }

  # Add attributes
  attr(tbl, "page")$width <- width
  attr(tbl, "page")$height <- height
  attr(tbl, "page")$orientation <- orientation
  attr(tbl, "page")$margin <- margin
  attr(tbl, "page")$nrow <- nrow
  attr(tbl, "page")$col_width <- col_width

  attr(tbl, "page")$border_first <- border_first
  attr(tbl, "page")$border_last <- border_last

  attr(tbl, "page")$border_color_first <- border_color_first
  attr(tbl, "page")$border_color_last <- border_color_last

  attr(tbl, "page")$page_title <- "all"
  attr(tbl, "page")$page_footnote <- "last"
  attr(tbl, "page")$page_source <- "last"

  # Register Color Use
  color <- list(border_color_first, border_color_last)
  if (!all(unlist(color) %in% c("black", ""))) {
    attr(tbl, "page")$use_color <- TRUE
  } else {
    attr(tbl, "page")$use_color <- FALSE
  }

  if (use_color) {
    attr(tbl, "page")$use_color <- TRUE
  }

  # Store i18n flag
  attr(tbl, "page")$use_i18n <- use_i18n

  tbl
}

#' Add RTF Page Header Information
#'
#' @param text Character vector of header paragraphs. Missing (`NA`) values raise an error. An empty
#'   vector (`character(0)`) adds no header and leaves any existing header unchanged.
#' @param text_hyphenation Logical indicating whether to enable hyphenation. Defaults to `NULL` to use the
#'   RTF viewer's default.
#' @inheritParams rtf_footnote
#'
#' @details
#' Arguments for text take a single value or one value per paragraph. Passing any other length raises an
#' error.
#'
#' A document, including a list of tables in `rtf_encode()`, has one page header and one page footer. To
#' combine tables with different ones, use `assemble_rtf()`.
#'
#' Use one page-numbering style per document: `\\pagenumber` and `\\pagefield` for pages of the document,
#' or `\\pagenumber_hardcoding` and `\\totalpage` for pages of each file combined by `assemble_rtf()`.
#' With `\\pagenumber_hardcoding`, numbering restarts at 1 for each file, and any later `\\pagenumber`
#' continues from there. LibreOffice also counts the blank page between two odd-numbered pages, so
#' `\\pagefield` can exceed the actual page count.
#'
#' @return the same data frame `tbl` with additional attributes for page header
#'
#' @export
rtf_page_header <- function(tbl,
                            text = "Page \\pagenumber of \\pagefield",
                            text_font = 1,
                            text_format = NULL,
                            text_font_size = 12,
                            text_color = NULL,
                            text_background_color = NULL,
                            text_justification = "r",
                            text_indent_first = 0,
                            text_indent_left = 0,
                            text_indent_right = 0,
                            text_space = 1,
                            text_space_before = 15,
                            text_space_after = 15,
                            text_convert = TRUE,
                            text_indent_reference = "page_margin",
                            text_hyphenation = NULL) {
  check_value(text)
  is_empty <- is.character(text) && length(text) == 0
  if (is_empty) text <- ""
  check_value(text_indent_reference)
  check_indent_reference(text_indent_reference)

  # Convert tbl to a data frame, each column is a character
  if (any(class(tbl) %in% "data.frame")) tbl <- as_plain_data_frame(tbl)

  # Set Default Page Attributes
  if (is.null(attr(tbl, "page"))) {
    tbl <- rtf_page(tbl)
  }

  # Get use_i18n from page attributes
  use_i18n <- attr(tbl, "page")$use_i18n %||% FALSE

  text <- obj_rtf_text(text,
    text_font,
    text_format,
    text_font_size,
    text_color,
    text_background_color,
    text_justification,
    text_indent_first,
    text_indent_left,
    text_indent_right,
    text_space,
    text_space_before,
    text_space_after,
    text_new_page = NULL,
    text_hyphenation = text_hyphenation,
    text_convert = text_convert,
    use_i18n = use_i18n
  )

  # Without text, the arguments are checked, but there is no page header
  if (is_empty) {
    return(tbl)
  }

  attr(tbl, "rtf_page_header") <- set_indent_reference(text, tbl, text_indent_reference)

  # Register Color Use
  if (attr(text, "use_color")) attr(tbl, "page")$use_color <- TRUE

  tbl
}

#' Add RTF Page Footer Information
#'
#' @param text Character vector of footer paragraphs. Missing (`NA`) values raise an error. An empty
#'   vector (`character(0)`) adds no footer and leaves any existing footer unchanged.
#' @param text_hyphenation Logical indicating whether to enable hyphenation. Defaults to `NULL` to use the
#'   RTF viewer's default.
#' @inheritParams rtf_footnote
#' @inherit rtf_page_header details
#'
#' @return the same data frame `tbl` with additional attributes for page footer
#'
#' @export
rtf_page_footer <- function(tbl,
                            text,
                            text_font = 1,
                            text_format = NULL,
                            text_font_size = 12,
                            text_color = NULL,
                            text_background_color = NULL,
                            text_justification = "c",
                            text_indent_first = 0,
                            text_indent_left = 0,
                            text_indent_right = 0,
                            text_space = 1,
                            text_space_before = 15,
                            text_space_after = 15,
                            text_convert = TRUE,
                            text_indent_reference = "page_margin",
                            text_hyphenation = NULL) {
  check_value(text)
  is_empty <- is.character(text) && length(text) == 0
  if (is_empty) text <- ""
  check_value(text_indent_reference)
  check_indent_reference(text_indent_reference)

  # Convert tbl to a data frame, each column is a character
  if (any(class(tbl) %in% "data.frame")) tbl <- as_plain_data_frame(tbl)

  # Set Default Page Attributes
  if (is.null(attr(tbl, "page"))) {
    tbl <- rtf_page(tbl)
  }

  # Get use_i18n from page attributes
  use_i18n <- attr(tbl, "page")$use_i18n %||% FALSE

  text <- obj_rtf_text(text,
    text_font,
    text_format,
    text_font_size,
    text_color,
    text_background_color,
    text_justification,
    text_indent_first,
    text_indent_left,
    text_indent_right,
    text_space,
    text_space_before,
    text_space_after,
    text_new_page = NULL,
    text_hyphenation = text_hyphenation,
    text_convert = text_convert,
    use_i18n = use_i18n
  )

  # Without text, the arguments are checked, but there is no page footer
  if (is_empty) {
    return(tbl)
  }

  attr(tbl, "rtf_page_footer") <- set_indent_reference(text, tbl, text_indent_reference)

  # Register Color Use
  if (attr(text, "use_color")) attr(tbl, "page")$use_color <- TRUE

  tbl
}
