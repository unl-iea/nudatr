#' Read a shared Parquet extract by name
#'
#' Looks up a named extract in the shared Extracts folder (e.g.
#' "IPSSA_Extracts") and reads it with \code{arrow::read_parquet}. The name is
#' given without the \code{.parquet} extension. By default the result is an
#' Arrow Table (lazy, not materialised); set \code{as_data_frame = TRUE} for a
#' \code{data.frame}.
#'
#' The path is built internally with \code{\link[base]{file.path}}, so it does
#' not depend on any caller supplying a trailing separator. If the requested
#' extract is not present, the function stops with a message naming the file and
#' its resolved path rather than surfacing a low-level "file not found" from the
#' reader.
#'
#' @param file_name Extract name without the \code{.parquet} extension.
#' @param subdir Optional subfolder under \code{Extracts} (e.g. "amis").
#' @param as_data_frame If \code{TRUE}, return a \code{data.frame}; otherwise an
#'   Arrow Table (the default, matching the historical behaviour of this
#'   accessor).
#'
#' @return An Arrow Table (default) or a \code{data.frame}.
#'
#' @examples
#' # IPSSA_Extracts <- get_extract_reference("IPSSA_Extracts")
#'
#' @importFrom base file.path sprintf
#' @export
get_extract_reference <- function(file_name, subdir = NULL, as_data_frame = FALSE) {
  if (missing(file_name) || is.null(file_name) || is.na(file_name) || nchar(file_name) == 0L) {
    stop("`file_name` must be a non-empty character string.", call. = FALSE)
  }

  # arrow is a Suggests dependency: the connection/query functions do not need it,
  # so fail clearly here rather than making the whole package un-loadable.
  if (!requireNamespace("arrow", quietly = TRUE)) {
    stop(
      "`arrow` is required to read parquet extracts but is not installed.\n",
      "Install it with install.packages('arrow') and retry.",
      call. = FALSE
    )
  }

  path <- file.path(get_extract_path(subdir), paste0(file_name, ".parquet"))

  if (!file.exists(path)) {
    stop(
      sprintf("Extract '%s' was not found at:\n  %s", file_name, path),
      "\nEnsure the extract exists in the shared Extracts folder and that ",
      "OneDrive has finished syncing. Set NEXTRACTS_ONEDRIVE to point at a ",
      "different OneDrive root if needed.",
      call. = FALSE
    )
  }

  arrow::read_parquet(path, as.data.frame = as_data_frame)
}
