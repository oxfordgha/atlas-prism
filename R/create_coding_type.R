#'
#' Create data structure type for themes 
#' 

create_coding_type <- function(codes) {
  ellmer::type_object(
    themes = ellmer::type_array(
      description = "Every theme the retrieved text is associated with.",
      items = ellmer::type_enum(
        "A theme code from the codebook.",
        values = codes
      )
    ),
    primary_theme = ellmer::type_enum(
      "The theme the retrieved text leads with or points to the most.",
      values = codes
    ),
    specificity = ellmer::type_enum(
      "Whether the retrieved text provides something concrete or is a general description.",
      values = c("specific", "general")
    ),
    confidence = ellmer::type_enum(
      "How firmly the retrieved text supports the coding.",
      values = c("high", "medium", "low")
    ),
    reasoning = ellmer::type_string(
      "One sentence naming the words that drove the primary theme."
    )
  )
}
