test_that("nu_warehouse_connection('nulook') returns a live connection", {
  skip_live()

  # nu_warehouse_connection takes an argument, so wrap it in a zero-arg closure.
  con <- with_live_connection(
    function() nu_warehouse_connection("nulook"),
    "nu_warehouse_connection"
  )
  expect_s3_class(con, "DBIConnection")
  expect_true(DBI::is.connected(con))

  expect_equal(DBI::dbGetInfo(con)$servername, "ITS-DW1")

  expect_invisible(close_nu_connection(con))
})
