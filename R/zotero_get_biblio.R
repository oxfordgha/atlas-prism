#'
#' Download ATLAS-PRISM bibliography
#' 

zotero_get_biblio <- function(base_url = "https://api.zotero.org",
                              #zotero_api_key = Sys.getenv("ZOTERO_API_KEY"),
                              zotero_group_id,
                              format = c("bibtex", "ris", "csv"),
                              limit = 100,
                              file_path,
                              overwrite = FALSE) {
  file_exists <- file.exists(file_path)
  
  if (file_exists & !overwrite) {
    warning(
      "File already exists and overwrite = FALSE. Bibliography not retrieved."
    )
  } else {
    format <- match.arg(format)
  
    req <- httr2::request(base_url = base_url) |>
      #httr2::req_auth_bearer_token(token = zotero_api_key) |>
      httr2::req_url_path_append("groups", zotero_group_id, "items", "top") |>
      httr2::req_url_query(limit = limit, format = format
      )

    req |>
      httr2::req_perform(path = file_path)
  }
  
  ## Return file_path ----
  file_path
}
