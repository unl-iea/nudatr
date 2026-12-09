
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

Install the current development version from GitHub with:

``` r
devtools::install_github("unl-iea/nudatr")
```

For a private repository, configure GitHub authentication outside the project
(for example, with the `GITHUB_PAT` environment variable) before installing.

## Open a Connection to a Warehouse Database

``` r
library(magrittr)
library(dplyr, warn.conflicts = FALSE)
library(nudatr)

# create connection to a warehouse database
nulook <- nu_warehouse_connection('nulook')
```

Alternatively, you could connect to the iPSSA database using
`ipssa <- ipssa_connection()`. Note that it does not require a data
source name parameter.

## Get a Generic Query Object

The function *nu_table_query* returns a basic SELECT query for a given
table:

``` r
# create query for a specific table
qry <- nu_table_query(nulook, 'amis_base_enrollment')

# inspect the query
qry %>% show_query()
#> <SQL>
#> SELECT *
#> FROM "dbo"."amis_base_enrollment"
```

## Add Selection Criteria

You can use any *dbplyr* verbs to narrow your query via filtering and
selection:

``` r
# add filtering and selection and pull ten rows
qry <- qry %>%
  filter(term == '20191',
         career_id == 'U',
         admin_campus == 'UNL') %>%
  select(college_name, major_1, first_time_freshman_flag) %>%
  distinct() %>%
  show_query()
#> <SQL>
#> SELECT DISTINCT "college_name", "major_1", "first_time_freshman_flag"
#> FROM "dbo"."amis_base_enrollment"
#> WHERE ("term" = '20191') AND ("career_id" = 'U') AND ("admin_campus" = 'UNL')
```

## Render a Data Frame

``` r
# render a data frame
qry %>%
  collect()
#> # A tibble: 318 × 3
#>    college_name                                   major_1 first_time_freshman_…¹
#>    <chr>                                          <chr>   <chr>                 
#>  1 "College of Fine and Performing Arts         … "TPER … N                     
#>  2 "College of Architecture                     … "IDES … N                     
#>  3 "College of Agri Sci and Natl Resources      … "WATR … N                     
#>  4 "College of Agri Sci and Natl Resources      … "PFST … N                     
#>  5 "College of Engineering                      … "MENG … N                     
#>  6 "College of Arts and Sciences                … "ABIOC… Y                     
#>  7 "College of Arts and Sciences                … "AECON… Y                     
#>  8 "College of Agri Sci and Natl Resources      … "GRLS … N                     
#>  9 "College of Agri Sci and Natl Resources      … "TLMT … N                     
#> 10 "College of Education and Human Sciences     … "EMATH… Y                     
#> # ℹ 308 more rows
#> # ℹ abbreviated name: ¹​first_time_freshman_flag
```

## Remember to Disconnect!

``` r
close_nu_connection(nulook)
```
