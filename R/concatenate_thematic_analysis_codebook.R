#'
#' Concatenate thematic analysis outputs
#' 

concatenate_thematic_analysis_codebook <- function(codebook_list,
                                                   flatten = FALSE) {
  ## Create list of codebooks ----
  codebook <- codebook_list |>
    lapply(FUN = function(x) x[[2]])
  
  ## Add names to codebooks ----
  names(codebook) <- c(
    "Digital tools",
    "Digital tools provider",
    "Digital tools method",
    "Digital tools cost",
    "Digital tools training",
    "Teacher performance parameters",
    "Teacher performance results",
    "Student performance parameters",
    "Student performance results",
    "Strengths", 
    "Weaknesses",
    "Opportunities", 
    "Threats"
  )

  ## Flatten codebooks? ----
  if (flatten) {
    codebook <- codebook |>
      dplyr::bind_rows(.id = "topic")
  }

  ## Return codebook ----
  codebook
}
