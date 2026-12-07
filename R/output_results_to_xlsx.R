#'
#' Output results results to XLSX
#' 

output_results_to_xlsx <- function(results,
                                   directory,
                                   overwrite = FALSE) {
  wb <- openxlsx::buildWorkbook(x = results, colWidths = "auto")

  results_file_path <- file.path(
    directory, "study_thematic_analysis_results.xlsx"
  )

  openxlsx::saveWorkbook(
    wb = wb, file = results_file_path, overwrite = overwrite
  )

  results_file_path
}