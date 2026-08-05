#' Get NU Data Warehouse Connection
#'
#' Create a connection to the iPSSA database at analytics-db.unl.edu.  Defaults to an
#' ODBC dsn named iPSSA, but can accept a custom DSN name.
#'
#' @param dsn_name character
#'
#' @return DBI::connection
#' @export
#'
#' @examples
#' nu_warehouse_connection("nulook")
ipssa_connection <- function(dsn_name = "ipssa") {
  # open a connection to the warehouse as dsn name.
  # May require a driver specification on some systems. (The SQL Server driver for your system will be available in the ODBC panel)
  DBI::dbConnect(
    odbc::odbc(),
    Driver = "SQL Server",
    # Server = "analytics-db.unl.edu",
    Server = "analyticsdb-unl.nead.nebraska.edu",
    Database = dsn_name,
    Authentication = "ActiveDirectoryIntegrated",
    TrustServerCertificate = "yes"
  )
}
