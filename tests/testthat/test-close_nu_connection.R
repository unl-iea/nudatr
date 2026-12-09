# close_nu_connection is now a safe no-op on anything that is not a live DBI
# connection, so these run with no backend, network, or credentials.
# The "disconnects a live connection" path is covered by the live connection
# tests (test-ipssa_connection.R / test-nu_warehouse_connection.R).

test_that("close_nu_connection() safely no-ops on non-connected input", {
  expect_invisible(close_nu_connection(NULL))
  expect_invisible(close_nu_connection(list()))
  expect_invisible(close_nu_connection(42))
  expect_invisible(close_nu_connection("not a connection"))
})

test_that("close_nu_connection() returns its input when nothing is connected", {
  # A non-DBI input is returned invisibly and unchanged.
  sentinel <- structure(list(), class = "sentinel")
  expect_identical(close_nu_connection(sentinel), sentinel)
})
