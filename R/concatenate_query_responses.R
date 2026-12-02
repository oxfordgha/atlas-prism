#'
#' Concatenate query responses
#' 

concatenate_query_response <- function(title, country, 
                                       tools, performance, swot) {
  tools_expand <- strsplit(tools, split = "\n")[[1]]
  tools_expand <- tools_expand[3:length(tools_expand)]

  performance_expand <- strsplit(performance, split = "\n")[[1]]
  performance_expand <- performance_expand[3:length(performance_expand)]

  swot_expand <- strsplit(swot, split = "\n")[[1]]
  swot_expand <- swot_expand[3:length(swot_expand)]
  
  c(
    paste0("# ", title, "\n"),
    "## Country\n", country[[1]],
    "\n## Tools\n", paste(tools_expand, collapse = "\n"),
    "\n## Performance\n", paste(performance_expand, collapse = "\n"),
    "\n## Strengths, weaknesses, opportunities, threats\n", paste(swot_expand, collapse = "\n") 
  ) |>
    paste(collapse = "\n")
}
