#'
#' Create MarkdownDocument object for use with ragnar
#' 
#' 

create_markdown_ragnar <- function(text, study_file) {
  text_origin <- study_file |>
    basename() |>
    tools::file_path_sans_ext()

  ragnar::MarkdownDocument(
    text = text, origin = text_origin
  )
}