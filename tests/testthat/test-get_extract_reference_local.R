# get_extract_reference_local(): the local-data counterpart of
# get_extract_reference(). Pure error-path tests run without arrow; the
# read happy-path is arrow-gated and skipped when arrow is not installed.

test_that("get_extract_reference_local() errors on an empty or missing file_name", {
  expect_error(get_extract_reference_local(), "file_name")
  expect_error(get_extract_reference_local(""), "file_name")
  expect_error(get_extract_reference_local(NA), "file_name")
})

test_that("get_extract_reference_local() degrades gracefully when arrow is missing", {
  skip_if(requireNamespace("arrow", quietly = TRUE),
          "arrow is installed; the graceful-degradation path only applies when it is absent")
  # Any name fails at the arrow guard when arrow is not installed.
  expect_error(get_extract_reference_local("no_such_extract"), "arrow")
})

test_that("get_extract_reference_local() stops clearly when the extract is absent", {
  skip_if_not_installed("arrow")

  root <- tempfile("nudatr-local")
  dir.create(root)
  # Point data_dir at an empty local folder; nothing exists, so any name is absent.
  expect_error(
    get_extract_reference_local("no_such_extract", data_dir = root),
    "not found"
  )
})

test_that("get_extract_reference_local() reads a present local extract", {
  skip_if_not_installed("arrow")

  root <- tempfile("nudatr-local")
  dir.create(root)

  df <- data.frame(a = 1:3, b = c("x", "y", "z"), stringsAsFactors = FALSE)
  arrow::write_parquet(df, file.path(root, "demo.parquet"))

  # Default: an Arrow Table (as_data_frame = FALSE), round-tripped to a data.frame.
  expect_equal(as.data.frame(get_extract_reference_local("demo", data_dir = root)), df)

  # as_data_frame = TRUE: a plain data.frame.
  expect_s3_class(get_extract_reference_local("demo", data_dir = root, as_data_frame = TRUE),
                  "data.frame")

  # subdir passthrough.
  dir.create(file.path(root, "amis"))
  arrow::write_parquet(df, file.path(root, "amis", "demo.parquet"))
  expect_equal(as.data.frame(get_extract_reference_local("demo", data_dir = root, subdir = "amis")),
               df)
})
