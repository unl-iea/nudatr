#' Path to the shared Extracts folder
#'
#' Returns the path to the OneDrive "Extracts" folder. The returned path carries
#' \emph{no} trailing separator; compose full paths with
#' \code{\link[base]{file.path}}, for example
#' \code{file.path(get_extract_path(), "IPSSA_Extracts.parquet")}.
#'
#' The trailing-separator rule is the whole point of the standardised accessor:
#' the individual repositories had built the same path with and without a
#' trailing slash, so the same two functions composed to a valid path in one
#' project and to a corrupt one (\code{.../Extractsfoo.parquet}) in another.
#' Building every path with \code{file.path()} removes that class of bug.
#'
#' The extracts now live directly in the \code{Extracts} folder (there is no
#' per-source subfolder), so this accessor takes no subfolder argument.
#'
#' @return A single character string with no trailing path separator.
#'
#' @examples
#' # In your own environment this points at your OneDrive Extracts folder.
#' get_extract_path()
#'
#' @importFrom base file.path normalizePath
#' @export
get_extract_path <- function() {
  file.path(get_user_path(), "Extracts")
}
