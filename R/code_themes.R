#'
#' Code themes
#' 

code_themes <- function(review_data,
                        themes,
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
                          "swot_strengths", "swot_weaknesses",
                          "swot_opportunities", "swot_threats"
                        ),
                        prompt_path,
                        model) {
  topic <- match.arg(topic)

  responses <- review_data[[topic]] |>
    strsplit(split = "; ")

  if (topic == "digital_tools_cost") {
    coded_list <- NULL
  } else {
    codebook <- paste0(
      "- `", themes$themes$code, 
      "` (", themes$themes$label,
      ") — ", themes$themes$description,
      collapse = "\n"
    )

    coder <- ellmer::chat_ollama(
      system_prompt = ellmer::interpolate_file(
        path = prompt_path, codebook = codebook
      ),
      model = model,
      params = params(reasoning_effort = "none"),
      echo = "none"
    )

    coded_list <- ellmer::parallel_chat_structured(
      chat = coder,
      prompts = responses,
      type = create_coding_type(codes = themes$themes$code)
    )
  }

  ## Return ----
  coded_list
}
