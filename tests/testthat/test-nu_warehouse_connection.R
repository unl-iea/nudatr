test_that("nu_warehouse_connection('nulook') returns a live connection", {
  skip_live()

  con <- nu_warehouse_connection("nulook")
  expect_s3_class(con, "DBIConnection")
  expect_true(DBI::is.connected(con))

  expect_equal(DBI::dbGetInfo(con)$servername, "ITS-DW1")

  expect_invisible(close_nu_connection(con))
})
