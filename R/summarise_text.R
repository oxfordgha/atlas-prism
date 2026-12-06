#'
#' Summarise retrieved text
#' 

summarise_text <- function(review_data,
                           topic = c(
                             "digital_tools_name", "digital_tools_provider",
                             "digital_tools_method", "digital_tools_cost",
                             "digital_tools_training",
                             "performance_teacher_parameters",
                             "performance_teacher_results",
                             "performance_student_parameters",
                             "performance_student_results",
                             "swot_strengths", "swot_weaknesses",
                             "swot_opportunities", "swot_threats"
                           ),
                           prompt_path,
                           model) {
  topic <- match.arg(topic)
  
  prompt <- ellmer::interpolate_file(path = prompt_path)

  ## Create gemma summariser ----
  summariser <- ellmer::chat_ollama(
    system_prompt = prompt,
    model = model,
    params = params(reasoning_effort = "none"),
    echo = "none"
  )

  ## Get responses ----
  responses <- review_data[[topic]] |>
    strsplit(split = "\n") |>
    unlist()

  corpus <- paste0(seq_along(responses), ". ", responses, collapse = "\n\n")

  ## Summarise text ----
  summariser$chat(
    paste0("Here are the ", length(responses), " retrieved text:\n\n", corpus)
  )
}
