#'
#' Output to XLSX file
#' 

output_to_xlsx <- function(df, file_path) {
  if (!dir.exists(dirname(file_path))) dir.create(dirname(file_path))

  openxlsx::write.xlsx(x = df, file = file_path, colWidths = "auto")

  file_path
}
