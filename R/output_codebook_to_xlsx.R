#'
#' Output codebook to xlsx 
#' 

output_codebook_to_xlsx <- function(codebook,
                                    directory,
                                    overwrite = FALSE) {
  ## Flatten each codebook and remove exemplars and n_estimate ----
  codebook <- codebook |>
    lapply(
      FUN = function(x) {
        if (is.null(x)) {
          NULL
        } else {
          x |>
            dplyr::mutate(
              examples = lapply(
                X = exemplars,
                FUN = function(x) {
                  paste0("- ", x) |>
                    paste(collapse = "\n")
                }
              ) |>
                unlist()
            ) |>
            dplyr::select(c(-exemplars, -n_estimate))
        }
      }
    )
   
  ## Add names to codebooks ----
  names(codebook) <- c(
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
  
  ## Build codebook XLSX workbook object ----
  wb <- openxlsx::buildWorkbook(x = codebook, colWidths = "auto")

  ## Create file path to saved XLSX ----
  codebook_file_path <- file.path(
    directory, "study_thematic_analysis_codebook.xlsx"
  )

  ## Save workbook ----
  openxlsx::saveWorkbook(
    wb = wb, file = codebook_file_path, overwrite = overwrite
  )

  ## Return codebook file path ----
  codebook_file_path
}
