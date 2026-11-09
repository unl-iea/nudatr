#' Point the extract accessors at a OneDrive root (one-time setup)
#'
#' Writes (or replaces) the `NEXTRACTS_ONEDRIVE` entry in a `.Renviron` file so
#' that [get_extract_reference()] and its siblings look for the shared `Extracts`
#' folder under that OneDrive root. This is the one-time step for a new machine
#' or project — it does not read any data itself.
#'
#' By default the entry is written to a project-local `.Renviron` in the current
#' working directory, which R reads automatically when that folder is opened, so
#' the setting travels with the repo. Pass `renviron` to target a different file,
#' e.g. the user-level `~/.Renviron` for a machine-wide setting.
#'
#' @param onedrive Root of the OneDrive account, e.g.
#'   `~/"OneDrive - University of Nebraska"`. Must name an existing directory; a
#'   leading tilde is expanded.
#' @param renviron Path of the `.Renviron` file to edit. Defaults to a
#'   project-local `.Renviron` in the working directory.
#'
#' @return The path of the `.Renviron` file written, invisibly.
#'
#' @examples
#' # One time, from the project root:
#' # set_nextracts_onedrive("~/OneDrive - University of Nebraska")
#'
#' @export
set_nextracts_onedrive <- function(onedrive, renviron = ".Renviron") {
  if (missing(onedrive) || is.null(onedrive) ||
      length(onedrive) != 1L || is.na(onedrive) || !nzchar(onedrive)) {
    stop("`onedrive` must be a single non-empty path to your OneDrive root.",
         call. = FALSE)
  }
  onedrive <- path.expand(onedrive)
  if (!dir.exists(onedrive)) {
    stop(sprintf("The OneDrive path does not exist: %s", onedrive), call. = FALSE)
  }

  # Read any existing file, drop a stale entry, then append the fresh one so
  # repeated calls do not stack duplicates.
  lines <- if (file.exists(renviron)) readLines(renviron, warn = FALSE) else character(0)
  lines <- lines[!grepl("^\\s*NEXTRACTS_ONEDRIVE\\s*=", lines, perl = TRUE)]

  # Quote the value when it contains whitespace so the line parses correctly.
  value <- if (any(grepl("\\s", onedrive))) paste0('"', onedrive, '"') else onedrive
  writeLines(c(lines, paste0("NEXTRACTS_ONEDRIVE=", value)), renviron)
  invisible(normalizePath(renviron, mustWork = FALSE))
}
