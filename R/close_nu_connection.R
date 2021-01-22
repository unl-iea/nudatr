#' Close NU Data Warehouse Connection
#'
#' Close an open connection to NU Data Warehouse
#'
#' @param connection DBI::connection
#'
#' @return boolean
#' @export
#'
close_nu_connection <- function(connection) {
  # open a connection to the warehouse as dsn name.
  # May require a driver specification on some systems.
  DBI::dbDisconnect(connection)
}
