#' Path to the shared Extracts folder (and optional subfolder)
#'
#' Returns the path to the OneDrive "Extracts" folder, optionally into a
#' subfolder (e.g. "amis"). The returned path carries \emph{no} trailing
#' separator; compose full paths with \code{\link[base]{file.path}}, for
#' example \code{file.path(get_extract_path(), "IPSSA_Extracts.parquet")}.
#'
#' The trailing-separator rule is the whole point of the standardised
#' accessor: the individual repositories had built the same path with and
#' without a trailing slash, so the same two functions composed to a valid path
#' in one project and to a corrupt one (\code{.../Extractsfoo.parquet}) in
#' another. Building every path with \code{file.path()} removes that class of
#' bug.
#'
#' @param subdir Optional subfolder under \code{Extracts} (e.g. "amis"). Pass
#'   \code{NULL}, \code{NA}, or the empty string for the root \code{Extracts}
#'   folder.
#'
#' @return A single character string with no trailing path separator.
#'
#' @examples
#' # In your own environment these point at your OneDrive Extracts folder.
#' get_extract_path()
#' get_extract_path("amis")
#'
#' @importFrom base file.path normalizePath
#' @export
get_extract_path <- function(subdir = NULL) {
  root <- file.path(get_user_path(), "Extracts")

  # Treat NULL, NA, and "" identically: "no subfolder".
  if (is.null(subdir) || is.na(subdir) || nchar(subdir) == 0L) {
    return(root)
  }

  file.path(root, subdir)
}
