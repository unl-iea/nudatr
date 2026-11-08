# Helper for live database tests.
#
# The connection tests open a real ODBC connection to the NU data warehouse,
# which requires the `odbc` driver, VPN access, and a kerberos ticket
# (`kinit`, on macOS). They are skipped by default so the suite stays green
# under `devtools::test()` and in CI.
#
# To run them, set NEXTRACTS_TEST_LIVE = "1" (e.g. `Sys.setenv(NEXTRACTS_TEST_LIVE
# = "1")` before `devtools::test()`). If the connection still cannot be
# established -- you are not on the VPN, have no kerberos ticket, or the driver
# is missing -- the test SKIPS with a message naming what is needed, rather than
# failing. A test that needs a live server must never turn red just because the
# environment wasn't there; that is the "fail testing" seam.

skip_live <- function() {
  skip_if_not_installed("odbc")
  skip_if_not(
    identical(Sys.getenv("NEXTRACTS_TEST_LIVE"), "1"),
    message = "set NEXTRACTS_TEST_LIVE=1 to run live DB tests"
  )
}

# Attempt a live connection and skip (not fail) if it cannot be established.
#
# `make` is a zero-argument function that opens the connection; `what` is a
# short label used in the skip message. This is the seam that lets a test need a
# live server without becoming a flaky failure when the environment (VPN on,
# kinit done, driver present) is not available.
with_live_connection <- function(make, what) {
  tryCatch(
    make(),
    error = function(e) {
      skip(paste0(
        "`", what, "` could not reach the database: ", conditionMessage(e),
        "\nThis is expected off the VPN. Live DB tests need the odbc driver, ",
        "VPN access, and a kerberos ticket (kinit, on macOS)."
      ))
    }
  )
}
