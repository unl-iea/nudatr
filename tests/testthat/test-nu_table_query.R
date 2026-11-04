test_that("nu_table_query() returns a lazy dbplyr table", {
  skip_live()

  con <- nu_warehouse_connection("nulook")
  on.exit(close_nu_connection(con), add = TRUE)

  # information_schema.tables exists on every SQL Server instance.
  tbl <- nu_table_query(con, "tables", schema_name = "information_schema")

  expect_s3_class(tbl, "tbl_sql")
  expect_s3_class(tbl, "dplyr_table")
})
