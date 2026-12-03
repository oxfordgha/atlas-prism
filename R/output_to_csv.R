#'
#' Output to CSV file
#' 

output_to_csv <- function(df, file_path) {
  if (!dir.exists(dirname(file_path))) dir.create(dirname(file_path))

  write.csv(x = df, file = file_path, row.names = FALSE)

  file_path
}
