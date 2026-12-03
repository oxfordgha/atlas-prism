#'
#' Extract structured data from study summaries
#' 

extract_data <- function(data_extractor, study_summary, type) {
  data_extractor <- data_extractor$set_turns(list())

  data_extractor$chat_structured(
    study_summary, type = type
  )
}
