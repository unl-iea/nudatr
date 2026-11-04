test_that("get_extract_path() returns the Extracts folder with no trailing separator", {
  root <- tempfile("nudatr-od")
  dir.create(root)
  Sys.setenv(NEXTRACTS_ONEDRIVE = root)
  on.exit({
    Sys.unsetenv("NEXTRACTS_ONEDRIVE")
    unlink(root, recursive = TRUE)
  }, add = TRUE)

  path <- get_extract_path()

  expect_equal(path, normalizePath(file.path(root, "Extracts"), mustWork = FALSE))
  expect_equal(basename(path), "Extracts")
  expect_false(grepl("[\\/]$", path, fixed = FALSE))
})

test_that("get_extract_path(subdir) appends the subfolder", {
  root <- tempfile("nudatr-od")
  dir.create(root)
  Sys.setenv(NEXTRACTS_ONEDRIVE = root)
  on.exit({
    Sys.unsetenv("NEXTRACTS_ONEDRIVE")
    unlink(root, recursive = TRUE)
  }, add = TRUE)

  expect_equal(
    get_extract_path("amis"),
    normalizePath(file.path(root, "Extracts", "amis"), mustWork = FALSE)
  )
})

test_that("NULL, NA, and empty-string subdir all mean 'no subfolder'", {
  root <- tempfile("nudatr-od")
  dir.create(root)
  Sys.setenv(NEXTRACTS_ONEDRIVE = root)
  on.exit({
    Sys.unsetenv("NEXTRACTS_ONEDRIVE")
    unlink(root, recursive = TRUE)
  }, add = TRUE)

  base <- get_extract_path()
  expect_equal(get_extract_path(subdir = NULL), base)
  expect_equal(get_extract_path(subdir = NA), base)
  expect_equal(get_extract_path(subdir = ""), base)
})

test_that("get_extract_path() falls back to the platform OneDrive root", {
  # With no override set it must resolve to the platform OneDrive root
  # (Windows OneDrive; a fallback otherwise), not error.
  Sys.unsetenv("NEXTRACTS_ONEDRIVE")
  on.exit(Sys.setenv(NEXTRACTS_ONEDRIVE = tempfile()), add = TRUE)

  path <- get_extract_path()
  expect_type(path, "character")
  expect_false(is.na(path))
  expect_equal(basename(path), "Extracts")
})
