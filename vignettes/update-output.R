# Regenerate vignette outputs: render each article to produce its RTF files, then convert them to
# PDF, DOCX, and HTML. The articles embed the PDF files, and README.md displays images of three of
# them.
#
# Run this script in the root directory of the repository after a change that affects RTF output:
#
#   Rscript vignettes/update-output.R          # all files, needs LibreOffice and pdftools
#   Rscript vignettes/update-output.R rtf      # only RTF files
#
# Unchanged files are not rewritten. Review the changed files before you commit them.

pkgload::load_all(quiet = TRUE)

for (article in list.files("vignettes", "[.]Rmd$", full.names = TRUE)) {
  message(article)
  rmarkdown::render(article, output_dir = tempfile(), quiet = TRUE, envir = new.env(parent = globalenv()))
}

if (!identical(commandArgs(TRUE), "rtf")) {
  file <- list.files("vignettes/rtf", "[.]rtf$", full.names = TRUE)
  for (format in c("pdf", "docx", "html")) {
    message(format)
    r2rtf:::rtf_convert_format(file, output_dir = file.path("vignettes", format), format = format)
  }

  for (name in c("ex-tbl", "efficacy_example", "ae_example")) {
    # There is a warning, because the name of the file does not have the page number
    suppressWarnings(pdftools::pdf_convert(
      file.path("vignettes/pdf", paste0(name, ".pdf")),
      dpi = 200,
      filenames = file.path("vignettes/fig", paste0(name, ".png")),
      verbose = FALSE
    ))
  }
}
