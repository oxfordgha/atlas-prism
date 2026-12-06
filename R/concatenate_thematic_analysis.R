#'
#' Concatenate thematic analysis outputs
#' 

concatenate_thematic_analysis <- function(tools_name, 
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
                                          swot_threats,
                                          titles,
                                          file_names,
                                          flatten = FALSE) {
  results <- list(
    `Digital tools` = tools_name,
    `Digital tools provider` = tools_provider,
    `Digital tools method` = tools_method,
    `Digital tools cost` = tools_cost,
    `Digital tools training` = tools_training,
    `Teacher performance parameters` = performance_teacher_parameters,
    `Teacher performance results` = performance_teacher_results,
    `Student performance parameters` = performance_student_parameters,
    `Student performance results` = performance_student_results,
    `Strengths` = swot_strengths, 
    `Weaknesses` = swot_weaknesses,
    `Opportunities` = swot_opportunities, 
    `Threats` = swot_threats
  )

  ## Add identifiers to results ----
  results <- lapply(
    X = results,
    FUN = function(x, titles, file_names) {
      if (is.null(x)) {
        NULL
      } else {
        dplyr::mutate(
          .data = x,
          id = basename(file_names) |>
            tools::file_path_sans_ext() |>
            strsplit(split = " - ") |>
            lapply(FUN = function(x) paste(x[1:2], collapse = " - ")) |>
            unlist(),
          title = titles,
          .before = themes
        )
      }        
    },
    titles = titles,
    file_names = file_names
  )

  ## Flatten results ? ----
  if (flatten) {
    results <- results |>
      dplyr::bind_rows(.id = "topic") |>
      dplyr::relocate(topic, .before = themes) |>
      dplyr::mutate(
        themes = lapply(
          X = themes,
          FUN = function(x) {
            as.character(x) |>
              unlist() |>
              paste(collapse = "; ")
          }
        ) |>
        unlist()
      )
  }

  ## Return results ----
  results
}
