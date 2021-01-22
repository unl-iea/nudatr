test_that("nu_warehouse_connection() returns nulook servername", {
  db <- nu_warehouse_connection('nulook')
  server_obj <- DBI::dbGetInfo(db)
  valid_con <- DBI::dbIsValid(db)
  DBI::dbDisconnect(db)
  expect_equal(server_obj$servername, 'ITS-DW1')
  expect_equal(valid_con, TRUE)
})
