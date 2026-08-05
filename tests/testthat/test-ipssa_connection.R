test_that("ipssa_connection() returns correct servername", {
  db <- ipssa_connection("ipssa")
  server_obj <- DBI::dbGetInfo(db)
  valid_con <- DBI::dbIsValid(db)
  DBI::dbDisconnect(db)
  expect_equal(server_obj$servername, "analyticsdb-unl")
  expect_equal(valid_con, TRUE)
})
