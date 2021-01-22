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
  # close an open connection
  DBI::dbDisconnect(connection)
}
