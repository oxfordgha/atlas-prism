#'
#' 
#' 

review_literature <- function(study_responses, reviewer) {
  ## Format corpus ----
  corpus <- paste0(
    seq_along(study_responses), ". ", 
    study_responses, collapse = "\n\n"
  )

  reviewer$chat(
    paste0(
      "Here are the ", length(study_responses), 
      " notes for each of the studies/papers:\n\n", corpus
    )
  )
}
