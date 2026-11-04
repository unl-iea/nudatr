#' Close NU Data Warehouse Connection
#'
#' Safely close an open connection to the NU data warehouse. No-ops when the
#' connection is already closed or is not a DBI connection, so it can sit at the
#' end of a connection pipeline without erroring.
#'
#' @param connection a [DBI::DBIConnection] object, as returned by
#'   [ipssa_connection()] or [nu_warehouse_connection()].
#'
#' @return the disconnected [DBI::DBIConnection], returned invisibly.
#'
#' @export
#'
close_nu_connection <- function(connection) {
  # No-op unless we actually hold a live DBI connection.
  if (!inherits(connection, "DBIConnection") || !DBI::is.connected(connection)) {
    return(invisible(connection))
  }
  invisible(DBI::dbDisconnect(connection))
}
