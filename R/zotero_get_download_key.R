#'
#' Get Zotero item keys for downloading
#' 

zotero_get_download_keys <- function(metadata) {
  metadata |>
    tidyr::unnest_wider(links, names_sep = "_") |>
    tidyr::unnest_wider(links_attachment, names_sep = "_") |>
    dplyr::pull(links_attachment_href) |>
    basename() |>
    (\(x) x[!is.na(x)])()
}