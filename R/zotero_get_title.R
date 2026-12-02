#'
#' Get Zotero item title
#' 

zotero_get_title <- function(metadata) {
  metadata |>
    tidyr::unnest_wider(links, names_sep = "_") |>
    tidyr::unnest_wider(links_attachment, names_sep = "_") |>
    tidyr::unnest_wider(data, names_sep = "_") |>
    (\(x) x[!is.na(x$links_attachment_href), ])() |>
    dplyr::pull(data_title)
}