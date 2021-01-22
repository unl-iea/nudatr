test_that("close_nu_connection() returns boolean", {
  db <- nu_warehouse_connection('nulook')
  valid_con <- DBI::dbIsValid(db)
  valid_close <- close_nu_connection(db)
  expect_equal(valid_con, TRUE)
  expect_equal(valid_close, TRUE)
})
