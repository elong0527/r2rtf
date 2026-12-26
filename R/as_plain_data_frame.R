#    Copyright (c) 2026 Merck & Co., Inc., Rahway, NJ, USA and its affiliates. All rights reserved.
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

#' Convert a Table to a Plain Data Frame
#'
#' Unlike the `as.data.frame()` method for a table from `dplyr::group_by()`, this keeps the attributes
#' of the `rtf_*()` functions.
#'
#' @param tbl A data frame, or an object of a subclass, such as a tibble.
#'
#' @noRd
as_plain_data_frame <- function(tbl) {
  if (inherits(tbl, c("grouped_df", "rowwise_df"))) {
    class(tbl) <- c("tbl_df", "tbl", "data.frame")
    attr(tbl, "groups") <- NULL
  }
  as.data.frame(tbl, stringsAsFactors = FALSE)
}

#' Remove the Class of a Tibble
#'
#' For a tibble, `tbl[, i]` returns a one-column tibble rather than a vector, so `as.character()`
#' produces deparsed R code instead of column values. Other subclasses of a data frame, such as a
#' data.table, are not changed.
#'
#' @param tbl A data frame.
#'
#' @noRd
remove_tibble_class <- function(tbl) {
  if (inherits(tbl, "tbl_df")) as_plain_data_frame(tbl) else tbl
}
