test_that("ipssa_connection() returns a live connection to the IPSSA database", {
  skip_live()

  con <- ipssa_connection()
  expect_s3_class(con, "DBIConnection")
  expect_true(DBI::is.connected(con))

  # The connection resolves to the analytics warehouse server.
  expect_equal(DBI::dbGetInfo(con)$servername, "analyticsdb-unl")

  # Closing must be a safe no-op afterwards.
  expect_invisible(close_nu_connection(con))
})
