#'
#' Create and store a markdown document
#' 
#' @param markdown_text A character string of text extracted from a study.
#' @param study_file A corresponding file path for the document from which
#'   `markdown_text` has been extracted from.
#' @param directory A character value for the directory to store/save the
#'   created markdown document.
#' 
#' @returns A file path to the stored/saved markdown document.
#' 
#' @author Ernest Guevarra
#' 
#' @export
#' 

create_markdown_doc <- function(markdown_text, study_file, directory) {
  study_label <- study_file |>
    basename() |>
    tools::file_path_sans_ext()

  file_path <- file.path(directory, paste0(study_label, ".md"))

  strsplit(x = markdown_text, split = "\n")[[1L]] |>
    writeLines(con = file_path)

  file_path
}
