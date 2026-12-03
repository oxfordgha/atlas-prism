#'
#' Flattened the extracted review data
#' 

flatten_review_data <- function(review_data, study_title) {
  review_data |>
    tidyr::unnest_wider(digital_tools, names_sep = "_") |>
    tidyr::unnest_wider(performance, names_sep = "_") |>
    tidyr::unnest_wider(performance_teacher, names_sep = "_") |>
    tidyr::unnest_wider(performance_student, names_sep = "_") |>
    tidyr::unnest_wider(swot, names_sep = "_") |>
    dplyr::mutate(
      country = lapply(country, paste, collapse = "; ") |>
        unlist() |>
        sub(
          pattern = "\\s\\(England\\)|\\s\\(Flanders\\)|\\s\\(UAE\\)",
          replacement = "", x = _
        ) |>
        sub(pattern = "England|Scotland|Wales", replacement = "UK", x = _),
      dplyr::across(
        .cols = dplyr::starts_with("digital_tools"),
        .fns = function(x) {
          lapply(X = x, FUN = unlist) |>
            lapply(FUN = paste, collapse = "; ") |>
            unlist()
        }
      ),
      dplyr::across(
        .cols = dplyr::starts_with("performance"),
        .fns = function(x) {
          lapply(X = x, FUN = unlist) |>
            lapply(FUN = paste, collapse = "; ") |>
            unlist()
        }
      ),
      dplyr::across(
        .cols = dplyr::starts_with("swot"),
        .fns = function(x) {
          lapply(X = x, FUN = unlist) |>
            lapply(FUN = paste, collapse = "; ") |>
            unlist()
        }
      )
    ) |>
    dplyr::mutate(study_title = study_title, .before = country)
}

