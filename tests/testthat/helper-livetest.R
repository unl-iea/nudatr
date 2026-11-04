# Helper for live database tests.
#
# The connection tests open a real ODBC connection to the NU data warehouse,
# which requires the `odbc` driver, network access, and Active Directory
# credentials. They are skipped by default so the suite stays green under
# `devtools::test()` and in CI. Run them with:
#
#   Sys.setenv(NEXTRACTS_TEST_LIVE = "1")
#
# (or export it in your shell) before calling devtools::test().

skip_live <- function() {
  skip_if_not_installed("odbc")
  skip_if_not(
    identical(Sys.getenv("NEXTRACTS_TEST_LIVE"), "1"),
    message = "set NEXTRACTS_TEST_LIVE=1 to run live DB tests"
  )
}
