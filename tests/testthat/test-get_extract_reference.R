# --- Pure error-path tests (no arrow, no network) -------------------------

test_that("get_extract_reference() errors on an empty or missing file_name", {
  expect_error(get_extract_reference(), "file_name")
  expect_error(get_extract_reference(""), "file_name")
  expect_error(get_extract_reference(NA), "file_name")
})

# arrow is a Suggests dependency: when it is absent the accessor fails with a
# clear, actionable message instead of making the whole package un-loadable.
test_that("get_extract_reference() degrades gracefully when arrow is missing", {
  skip_if(requireNamespace("arrow", quietly = TRUE),
          "arrow is installed; the graceful-degradation path only applies when it is absent")
  expect_error(get_extract_reference("no_such_extract"), "arrow")
})

# --- Not-found path (needs arrow to reach the reader) ---------------------

test_that("get_extract_reference() stops clearly when the extract is absent", {
  skip_if_not_installed("arrow")

  root <- tempfile("nudatr-od")
  dir.create(root)
  Sys.setenv(NEXTRACTS_ONEDRIVE = root)
  on.exit({
    Sys.unsetenv("NEXTRACTS_ONEDRIVE")
    unlink(root, recursive = TRUE)
  }, add = TRUE)

  # No .parquet files exist under this fake root, so any name is "absent".
  expect_error(get_extract_reference("no_such_extract"), "not found")
})

# --- Happy path (needs arrow; skipped unless arrow is installed) ----------

test_that("get_extract_reference() reads a present extract as a data table by default", {
  skip_if_not_installed("arrow")

  root <- tempfile("nudatr-od")
  dir.create(root)
  dir.create(file.path(root, "Extracts"))
  Sys.setenv(NEXTRACTS_ONEDRIVE = root)
  on.exit({
    Sys.unsetenv("NEXTRACTS_ONEDRIVE")
    unlink(root, recursive = TRUE)
  }, add = TRUE)

  df <- data.frame(a = 1:3, b = c("x", "y", "z"), stringsAsFactors = FALSE)
  arrow::write_parquet(df, file.path(root, "Extracts", "demo.parquet"))

  # Default: a data.table that round-trips back to the source data frame.
  expect_s3_class(get_extract_reference("demo"), "data.table")
  expect_equal(as.data.frame(get_extract_reference("demo")), df)

  # as_data_table = FALSE: a lazy Arrow Table.
  expect_s3_class(get_extract_reference("demo", as_data_table = FALSE), "arrow_table")
})

test_that("get_extract_reference() reads from a local data directory via data_dir", {
  skip_if_not_installed("arrow")

  root <- tempfile("nudatr-local")
  dir.create(root)
  df <- data.frame(a = 1:3, b = c("x", "y", "z"), stringsAsFactors = FALSE)
  arrow::write_parquet(df, file.path(root, "demo.parquet"))

  expect_equal(as.data.frame(get_extract_reference("demo", data_dir = root)), df)
})
