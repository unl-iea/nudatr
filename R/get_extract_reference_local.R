#' Load a reference to a Parquet extract from a local data directory
#'
#' Local-data counterpart of [get_extract_reference()]. While
#' `get_extract_reference()` reads from the shared OneDrive `Extracts` folder,
#' this reads from a **local** `data/` directory relative to the working
#' directory — useful for analysis repos that vendor a copy of an extract
#' alongside their scripts. It is arrow-gated like its sibling: if `arrow` is
#' not installed the function fails with a clear, actionable message rather
#' than making the whole package un-loadable.
#'
#' @param file_name Character. Base name of the Parquet file (without the
#'   `.parquet` extension).
#' @param data_dir Character. Directory the extract lives in, relative to the
#'   working directory. Defaults to `"data"`.
#' @param subdir Character or `NULL`. Optional subfolder inside `data_dir`.
#' @param as_data_frame Logical. If `TRUE` (default), the read returns a plain
#'   data.frame; if `FALSE` it returns an Arrow Table.
#'
#' @return A data.frame (default) or an Arrow Table.
#'
#' @examples
#' # local_extract <- get_extract_reference_local("IPSSA_Extracts")
#' get_extract_reference_local("IPSSA_Extracts", data_dir = "data")
#'
#' @export
get_extract_reference_local <- function(file_name,
                                       data_dir = "data",
                                       subdir = NULL,
                                       as_data_frame = FALSE) {
  if (missing(file_name) || is.null(file_name) ||
      length(file_name) == 0 || is.na(file_name) || !nzchar(file_name)) {
    stop("`file_name` must be a non-empty string (the extract name without the .parquet extension).")
  }

  # arrow is a Suggests dependency: a hard importFrom in NAMESPACE would make
  # the whole package un-loadable on any system without arrow. Guard instead so
  # connection functions stay usable and the failure is a clear, actionable
  # message rather than a cryptic "could not find function read_parquet".
  if (!requireNamespace("arrow", quietly = TRUE)) {
    stop("`arrow` is required to read parquet extracts but is not installed.
Install it with install.packages('arrow') and retry.", call. = FALSE)
  }

  parts <- c(data_dir, if (!is.null(subdir)) subdir, paste0(file_name, ".parquet"))
  path <- file.path(parts)
  if (!file.exists(path)) {
    stop(sprintf("No parquet extract found at %s (looked for %s.parquet).",
                 path, file_name), call. = FALSE)
  }

  arrow::read_parquet(path, as.data.frame = as_data_frame)
}
