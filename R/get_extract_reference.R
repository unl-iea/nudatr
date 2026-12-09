#' Read a shared Parquet extract by name
#'
#' Reads a Parquet extract and returns it as a [data.table::data.table] (the
#' default) — the shape the analysis pipelines expect — so the caller can use the
#' data directly with no database in between. This is the standardised
#' replacement for the old per-repo `fetch_extract()` helpers, and for the
#' "load an Arrow Table and register it into an in-memory duckdb database, then
#' query it" pattern: because the data comes back materialised, that duckdb /
#' `to_duckdb()` dance is no longer needed.
#'
#' By default the extract is read from the shared OneDrive `Extracts` folder
#' ([get_extract_path()]); pass `data_dir` to read a copy vendored in a local
#' data directory instead (this supersedes the old `get_extract_reference_local()`,
#' which now merges into this function). The name is given without the
#' `.parquet` extension and the full path is composed with [base::file.path], so
#' no caller has to worry about trailing separators. If the requested extract is
#' not present, the function stops with a message naming the file and the path it
#' looked at.
#'
#' @param file_name Character. Extract name without the `.parquet` extension.
#' @param data_dir Character or `NULL`. Local directory (relative to the working
#'   directory) that holds the extract. When `NULL` (the default) the extract is
#'   read from the shared OneDrive `Extracts` folder; when a path is supplied it
#'   is read from `file.path(data_dir, paste0(file_name, ".parquet"))`.
#' @param as_data_table Logical. If `TRUE` (the default) the extract is returned
#'   as a [data.table::data.table]; if `FALSE` it is returned as a lazy Arrow
#'   Table (handy for large extracts you filter before materialising).
#'
#' @return A [data.table::data.table] (default) or an Arrow Table.
#'
#' @examples
#' # week4_returning_items <- get_extract_reference("week4_returning_items")
#' get_extract_reference("week4_returning_items")
#'
#' # A copy vendored in a local data/ directory:
#' get_extract_reference("week4_returning_items", data_dir = "data")
#'
#' @importFrom base file.path sprintf
#' @importFrom data.table as.data.table
#' @export
get_extract_reference <- function(file_name, data_dir = NULL, as_data_table = TRUE) {
  # 1. Validate the name up front: a clear error beats a cryptic one downstream.
  if (missing(file_name) || is.null(file_name) ||
    length(file_name) != 1L || is.na(file_name) || !nzchar(file_name)) {
    stop("`file_name` must be a single non-empty character string (the extract name without the .parquet extension).",
      call. = FALSE
    )
  }

  # 2. arrow is a Suggests dependency: the connection functions do not need it,
  #    so fail clearly here rather than making the whole package un-loadable.
  if (!requireNamespace("arrow", quietly = TRUE)) {
    stop("`arrow` is required to read parquet extracts but is not installed.\n",
      "Install it with install.packages('arrow') and retry.",
      call. = FALSE
    )
  }

  # 3. Build the path once, with file.path(): NULL data_dir => the shared
  #    Extracts folder, a data_dir => a locally vendored copy. This removes the
  #    trailing-slash bug class that the per-repo helpers used to carry.
  base_dir <- if (is.null(data_dir)) get_extract_path() else data_dir
  file_path <- file.path(base_dir, paste0(file_name, ".parquet"))

  # 4. Fail clearly if the file is not where we looked, naming it and its path.
  if (!file.exists(file_path)) {
    where <- if (is.null(data_dir)) {
      "the shared Extracts folder"
    } else {
      sprintf("the local data directory '%s'", data_dir)
    }
    stop(
      sprintf(
        "Extract '%s' was not found in %s at:\n  %s\n",
        file_name, where, file_path
      ),
      "Ensure the extract exists and OneDrive has finished syncing; set ",
      "NEXTRACTS_ONEDRIVE to point at a different OneDrive root if needed.",
      call. = FALSE
    )
  }

  # 5. Read. as_data_table = TRUE gives the data.table the pipelines merge on;
  #    FALSE gives a lazy Arrow Table for large extracts.
  table <- arrow::open_dataset(file_path)
  if (as_data_table) {
    as.data.table(table)
  } else {
    table
  }
}
