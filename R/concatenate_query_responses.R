#'
#' Concatenate query responses
#' 

concatenate_query_response <- function(country, tool, performance, swot) {
  c("# Country", country, "# Digital tools/models", tool,
    "# Performance", performance, "# SWOT", swot
  ) |>
    paste(collapse = "\n\n")
}