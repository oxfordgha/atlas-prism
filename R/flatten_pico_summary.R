#'
#' Flatten PICO summary
#' 

flatten_pico_summary <- function(pico_summary) {
  pico_summary |>
    dplyr::mutate(
      dplyr::across(
        .cols = dplyr::everything(),
        .fns = function(x) {
          lapply(X = x, FUN = paste, collapse = "; ") |>
            unlist()
        }
      )
    )
}
