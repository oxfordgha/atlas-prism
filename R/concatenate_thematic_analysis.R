#'
#' Concatenate thematic analysis outputs
#' 

concatenate_thematic_analysis <- function(coded_list,
                                          titles,
                                          file_names,
                                          flatten = FALSE) {
  results <- coded_list

  names(results) <- c(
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

  results <- results |>
    lapply(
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
