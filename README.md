
<!-- README.md is generated from README.Rmd. Please edit that file -->

# nudatr

<!-- badges: start -->
<!-- badges: end -->

The nudatr package provides ready-to-use connection and table objects
for ease in using resources on the NU Data Warehouse
(warehouse.nebraska.edu). It generates query objects, as opposed to
actual data. You must connect to the specific database, and then you can
generate queries to call *on demand* to pull the needed data. Below are
several examples of typical usage.

## Installation

You can install the released version of nudatr from
[CRAN](https://CRAN.R-project.org) with:

``` r
devtools::install_github(repo = 'unl-iea/nudatr', auth_token = '{your auth token here}')
```

## Get a Generic Query Object

You can use **nudatr** to create a connection to the NU Data Warehouse
and create a query object for a given table or view:

``` r
library(magrittr)
library(dplyr, warn.conflicts = FALSE)
library(nudatr)

# create connection
db <- nu_warehouse_connection('nulook')

# create query for a specific table
qry <- nu_table_query(db, 'amis_base_enrollment')

# inspect the query
qry %>% show_query()
#> <SQL>
#> SELECT *
#> FROM "dbo"."amis_base_enrollment"

# add filtering and selection and pull ten rows
qry %>%
  filter(term == '20191',
         career_id == 'U',
         admin_campus == 'UNL') %>%
  select(college_name, major_1, first_time_freshman_flag) %>%
  head(10)
#> # Source:   SQL [10 x 3]
#> # Database: Microsoft SQL Server 14.00.3460[guest@ITS-DW1/nulook]
#>    college_name                                   major_1 first_time_freshman_…¹
#>    <chr>                                          <chr>   <chr>                 
#>  1 "College of Architecture                     … "LAND … N                     
#>  2 "College of Business                         … "BSAD … Y                     
#>  3 "College of Engineering                      … "MECH … N                     
#>  4 "College of Agri Sci and Natl Resources      … "ABUS … N                     
#>  5 "College of Business                         … "MRKT … N                     
#>  6 "College of Journalism & Mass Comm           … "ADPR … N                     
#>  7 "College of Engineering                      … "CENG … N                     
#>  8 "College of Agri Sci and Natl Resources      … "PBIO … N                     
#>  9 "College of Business                         … "ACTS … N                     
#> 10 "College of Agri Sci and Natl Resources      … "BIOC … N                     
#> # ℹ abbreviated name: ¹​first_time_freshman_flag
```

## Remember to Disconnect!

``` r
close_nu_connection(db)
```
