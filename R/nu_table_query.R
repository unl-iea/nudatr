#' Get select query object for a particular schema and table
#'
#' @param connection DBIConnection
#' @param table_name character
#' @param schema_name optional character name of desired schema.  Defaults to 'dbo'
#'
#' @return tbl_sql
#' @export
#'
nu_table_query <- function(connection, table_name, schema_name = 'dbo') {
  dplyr::tbl(connection, dbplyr::in_schema(schema_name, table_name)) %>%
    janitor::clean_names()
}
