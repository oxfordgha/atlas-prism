#'
#' Concatenate thematic analysis outputs
#' 

concatenate_thematic_analysis_summary <- function(codebook_list) {
  ## Create list of summaries ----
  summaries <- codebook_list |>
    lapply(FUN = function(x) tibble::tibble(summary = as.character(x[[1]])))

  ## Add names to each summaries ----
  names(summaries) <- c(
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
  
  ## Concatenate summaries then return ----
  summaries |>
    dplyr::bind_rows(.id = "topic")
}
