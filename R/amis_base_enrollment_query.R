#' Get query object of dbo.amis_base_enrollment
#'
#' @param connection DBIConnection
#'
#' @return tbl_sql
#' @export
#'
amis_base_enrollment_query <- function(connection) {
  nu_table_query(connection, 'amis_base_enrollment')
}
