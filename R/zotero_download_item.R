#'
#' Download ATLAS-PRISM articles
#' 

zotero_download_item <- function(base_url = "https://api.zotero.org",
                                 zotero_group_id, zotero_download_key,
                                 zotero_api_key = Sys.getenv("ZOTERO_API_KEY"),
                                 directory) {
  if (is.na(zotero_download_key)) {
    file_path <- NA_character_
  } else {
    req <- httr2::request(base_url = base_url) |>
      httr2::req_auth_bearer_token(token = zotero_api_key) |>
      httr2::req_url_path_append(
        "groups", zotero_group_id, "items", zotero_download_key
      )
    
    file_path <- req |>
      httr2::req_perform() |>
      httr2::resp_body_json() |>
      (\(x) file.path(directory, x$data$filename))()

    req |>
      httr2::req_url_path_append("file") |>
      httr2::req_perform(path = file_path)
  }
  
  ## Return file_path ----
  file_path
}
