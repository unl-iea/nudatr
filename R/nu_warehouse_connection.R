#' Get NU Data Warehouse Connection
#'
#' Create a connection to the NU Data Warehouse at warehouse.nebraska.edu.  Defaults to an
#' ODBC dsn named nulook, but can accept a custom DSN name.
#'
#' @param dsn_name character
#'
#' @return DBI::connection
#' @export
#'
#' @examples
#' nu_warehouse_connection("nulook")
nu_warehouse_connection <- function(dsn_name = 'nulook') {
  # open a connection to the warehouse as dsn name.
  # May require a driver specification on some systems. (The SQL Server driver for your system will be available in the ODBC panel)
  DBI::dbConnect(
    odbc::odbc(),
    dsn_name,
    UID = keyring::key_get("nu_warehouse_id"),
    PWD = keyring::key_get("nu_warehouse_secret"))
}
