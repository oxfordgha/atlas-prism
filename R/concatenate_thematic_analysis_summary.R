#'
#' Concatenate thematic analysis outputs
#' 

concatenate_thematic_analysis_summary <- function(tools_name, 
                                                   tools_provider,
                                                   tools_method, 
                                                   tools_cost,
                                                   tools_training,
                                                   performance_teacher_parameters,
                                                   performance_teacher_results,
                                                   performance_student_parameters,
                                                   performance_student_results,
                                                   swot_strengths,
                                                   swot_weaknesses,
                                                   swot_opportunities,
                                                   swot_threats) {
  ## Create list of summaries ----
  summaries <- list(
    tools_name = tools_name,
    tools_provider = tools_provider,
    tools_method = tools_method,
    tools_cost = tools_cost,
    tools_training = tools_training,
    performance_teacher_parameters = performance_teacher_parameters,
    performance_teacher_results = performance_teacher_results,
    performance_student_parameters = performance_student_parameters,
    performance_student_results = performance_student_results,
    swot_strengths = swot_strengths,
    swot_weaknesses = swot_weaknesses,
    swot_opportunities = swot_opportunities,
    swot_threats = swot_threats
  ) |>
    lapply(FUN = function(x) tibble::tibble(summary = x[[1]]))

  ## Add names to each summaries ----
  names(summaries) <- c(
    "Digital tools",
    "Digital tools provider",
    "Digital tools method",
    "Digital tools cost",
    "Digital tools training",
    "Teacher performance parameters",
    "Teacher performance results",
    "Student performance parameters",
    "Student performance results",
    "Strengths", 
    "Weaknesses",
    "Opportunities", 
    "Threats"
  )
  
  ## Concatenate summaries then return ----
  summaries |>
    dplyr::bind_rows(.id = "topic")
}
