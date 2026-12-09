#' Resolve the OneDrive root path
#'
#' Returns the absolute path to the user's OneDrive root folder. On Windows the
#' OneDrive client sets an environment variable that names the folder; this
#' function reads it. On macOS/Linux it assumes the conventional
#' "OneDrive - University of Nebraska" folder under the home directory.
#'
#' The result can be overridden with the \code{NEXTRACTS_ONEDRIVE} environment
#' variable, which points directly at a OneDrive root for the current session.
#' This override is what makes the extract accessors testable without a real
#' OneDrive account.
#'
#' @return A single character string: the absolute path to the OneDrive root.
#'
#' @examples
#' # In a real environment this points at your OneDrive folder.
#' # get_user_path()
#'
#' @keywords internal
#' @noRd
get_user_path <- function() {
  # Test / override seam: an explicit root wins over OS detection.
  override <- Sys.getenv("NEXTRACTS_ONEDRIVE", unset = NA_character_)
  if (!is.na(override) && nchar(override) > 0L) {
    return(normalizePath(override, mustWork = FALSE))
  }

  if (.Platform$OS.type == "windows") {
    one_drive <- Sys.getenv("OneDrive", unset = NA_character_)
    if (is.na(one_drive) || nchar(one_drive) == 0L) {
      stop(
        "Could not locate the OneDrive folder: the 'OneDrive' environment ",
        "variable is not set, which usually means the OneDrive client is not ",
        "running. Start OneDrive, or set NEXTRACTS_ONEDRIVE to the OneDrive ",
        "path for this session.",
        call. = FALSE
      )
    }
    return(normalizePath(one_drive, mustWork = FALSE))
  }

  # macOS / Linux
  home <- Sys.getenv("HOME", unset = NA_character_)
  if (is.na(home) || nchar(home) == 0L) {
    stop(
      "Could not resolve the user home directory (HOME is unset), so the ",
      "OneDrive - University of Nebraska folder cannot be located. Set ",
      "NEXTRACTS_ONEDRIVE to the OneDrive path for this session.",
      call. = FALSE
    )
  }

  normalizePath(file.path(home, "OneDrive - University of Nebraska"), mustWork = FALSE)
}
