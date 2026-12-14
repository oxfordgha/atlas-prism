#'
#' Extract structured data from study PICO summaries
#' 

extract_pico_data <- function(pico_extractor, pico_responses, type) {
  pico_extractor <- pico_extractor$set_turns(list())

  pico_extractor$chat_structured(
    pico_responses, type = type
  )
}
