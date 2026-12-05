#'
#' Create data structure type for themes 
#' 

create_themes_type <- function() {
  ellmer::type_object(
    corpus_summary = ellmer::type_string(
      "Two or three sentences on what the retrieved text collectively says about the topic."
    ),
    themes = ellmer::type_array(
      description = "The induced codebook of themes.",
      items = ellmer::type_object(
        code = ellmer::type_string(
          "Short lowercase identifier, two or three words, spaces not underscores."
        ),
        label = ellmer::type_string("Human-readable title in sentence case."),
        description = ellmer::type_string(
          "One or two sentences defining what is in and out of the theme."
        ),
        exemplars = ellmer::type_array(
          description = "One to three verbatim quotes typifying the theme.",
          items = ellmer::type_string("A verbatim quote from a response.")
        ),
        n_estimate = ellmer::type_number(
          "Estimated number of responses expressing this theme."
        )
      )
    )
  )
}
