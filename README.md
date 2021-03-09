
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

## Set up Credentials

Before use, you must set up warehouse credentials using the keyring
package. The key\_set\_id and key\_set\_secret functions are provided to
help with this process. The provided functions add tokens named
**nu\_warehouse\_id** (username) and **nu\_warehouse\_secret**
(password) to your operating system’s credential store. Note that you
can provide your own connection objects via DBI if you prefer not to
store credentials in this manner.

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
#> SELECT "term", "year", "semester", "student_nuid", "unique_id_sis_number", "admin_campus", "delivery_campus", "stu_dept_plus_number", "summer_session_term", "student_name", "student_last_name", "student_first_name", "student_middle_initial", "student_suffix", "age", "birth_date", "gender_id", "gender_name", "ethnic_origin_id", "ethnic_origin_name", "ethnic_origin1", "ethnic_origin2", "ethnic_origin3", "ethnic_origin4", "ethnic_origin5", "ethnic_origin6", "class_level_id", "class_level_desc", "first_time_freshman_flag", "jd_edwards_flag", "honors_flag", "first_generation_flag", "ferpa_flag", "deceased_flag", "athlete_flag", "athlete_sport", "scholarship_athlete_flag", "nonres_alien_flag", "visa_type_id", "country_id", "country_name", "state_id", "state_name", "county_id", "county_name", "resident_status_id", "veteran_id", "military_status_id", "advisor_nuid", "advisor_name", "full_part_time_id", "entry_action_id", "total_term_credit_hours", "fte_of_part_time", "coll", "college_name", "sub_coll", "sub_college_name", "degree_id", "degree_name", "degree_type", "department", "career_id", "career_name", "program_end_term", "majorname1", "major_1", "major_2", "major_3", "sub_plan_1", "sub_plan_1_name", "sub_plan_1_type", "sub_plan_2", "sub_plan_2_type", "sub_plan_3", "sub_plan_3_type", "specialization1", "specialization_name", "certificate", "minor_1", "minor_2", "minor_3", "cip", "advanced_placement_credit", "clep_test_credit", "act_test", "act_composite", "act_english", "act_math", "act_reading", "act_science", "sat_test", "sat_math", "sat_verb", "sat_total", "high_school_grad_last_12mos", "high_school_id", "high_school_name", "high_school_state_id", "high_school_zip", "high_school_graduation_date", "high_school_gpa", "high_school_class_size", "high_school_rank", "cumulative_gpa", "cumulative_earned_hours", "cumulative_transfer_hours", "transfer_flag", "previous_college_id", "previous_college_name", "previous_college_end_date", "previous_college_state_id", "previous_college_zip", "previous_college_type_id", "previous_college_type_name", "acad_org"
#> FROM "dbo"."amis_base_enrollment"

# add filtering and selection and pull ten rows
qry %>%
  filter(term == '20191',
         career_id == 'U',
         admin_campus == 'UNL') %>%
  select(college_name, major_1, first_time_freshman_flag) %>%
  head(10)
#> # Source:   lazy query [?? x 3]
#> # Database: Microsoft SQL Server 14.00.3370[46902740@ITS-DW1/nulook]
#>    college_name                                major_1    first_time_freshman_f~
#>    <chr>                                       <chr>      <chr>                 
#>  1 "College of Architecture                  ~ "LAND    ~ N                     
#>  2 "College of Business                      ~ "BSAD    ~ Y                     
#>  3 "College of Engineering                   ~ "MECH    ~ N                     
#>  4 "College of Agri Sci and Natl Resources   ~ "ABUS    ~ N                     
#>  5 "College of Business                      ~ "MRKT    ~ N                     
#>  6 "College of Journalism & Mass Comm        ~ "ADPR    ~ N                     
#>  7 "College of Engineering                   ~ "CENG    ~ N                     
#>  8 "College of Agri Sci and Natl Resources   ~ "PBIO    ~ N                     
#>  9 "College of Business                      ~ "ACTS    ~ N                     
#> 10 "College of Agri Sci and Natl Resources   ~ "BIOC    ~ N
```

## Get Data from a Specific Table

You can also pull data from a specific table.

``` r
amis_base_enrollment_query(db) %>%
  filter(term == '20211',
         career_id == 'U',
         admin_campus == 'UNL') %>%
  count(major_1) %>%
  head(10)
#> # Source:   lazy query [?? x 2]
#> # Database: Microsoft SQL Server 14.00.3370[46902740@ITS-DW1/nulook]
#>    major_1          n
#>    <chr>        <int>
#>  1 "HRTM      "   126
#>  2 "FDST      "    99
#>  3 "PHIL      "    26
#>  4 "PLAW      "    57
#>  5 "BMIT      "    22
#>  6 "GERM      "    12
#>  7 "COMP      "   490
#>  8 "BIOS      "   592
#>  9 "JEMN      "     3
#> 10 "PBIO      "    24
```

## Remember to Disconnect!

``` r
close_nu_connection(db)
```
