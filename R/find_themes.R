#'
#' Find themes from retrieved text
#' 

find_themes <- function(review_data,
                        topic = c(
                          "digital_tools_name",
                          "digital_tools_provider",
                          "digital_tools_method",
                          "digital_tools_cost",
                          "digital_tools_training",
                          "performance_teacher_parameters",
                          "performance_teacher_results",
                          "performance_student_parameters",
                          "performance_student_results",
                          "swot_strengths",
                          "swot_weaknesses",
                          "swot_opportunities",
                          "swot_threats"
                        ),
                        prompt_path,
                        type,
                        model) {
  ## Determine topic ----
  topic <- match.arg(topic)

  ## Get responses ----
  responses <- review_data[[topic]] |>
    strsplit(split = "\n") |>
    unlist()

  ## Format corpus ----
  corpus <- paste0(seq_along(responses), ". ", responses, collapse = "\n\n")

  ## Retrieve prompt ----
  prompt <- ellmer::interpolate_file(path = prompt_path)

  if (topic == "digital_tools_cost") {
    ## Create gemma summariser ----
    summariser <- ellmer::chat_ollama(
      system_prompt = prompt,
      model = model,
      params = params(reasoning_effort = "none"),
      echo = "none"
    )
    
    ## Summarise text ----
    summary_output <- summariser$chat(
      paste0("Here are the ", length(responses), " retrieved text:\n\n", corpus)
    )

    ## Get summary ----
    themes_output <- list(
      corpus_summary = summary_output,
      themes = NULL
    )
  } else {
    ## Create gemma finder ----
    finder <- ellmer::chat_ollama(
      system_prompt = prompt,
      model = model,
      params = params(reasoning_effort = "none"),
      echo = "none"
    )

    ## Find themes ----
    themes_output <- finder$chat_structured(
      paste0("Here are the ", length(responses), " retrieved text:\n\n", corpus),
      type = type
    )
  }

  ## Return themes output ----
  themes_output
}
