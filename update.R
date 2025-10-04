################################################################################
##### Update Casillas 2015 Tseltal Dataset
##### Updating processed_data tables to conform to schema as of 18 Oct 2023 
##### Ruthe Foushee 18 Oct 2023
################################################################################

#### Load packages and libraries ####
library(here)
library(tidyverse)

#### Read in schema description and data files ####
read_path <- here("data", "casillas_tseltal_2015", "processed_data/")
write_path <- here("data", "casillas_tseltal_2015", "processed_data/")

## schema reference file - exported from google sheets
g <- read.csv("peekbank_column_info_main_10182023.csv") # "g" for god

## processed data files
a <- read.csv(fs::path(read_path, "administrations.csv"))
d <- read.csv(fs::path(read_path, "datasets.csv"))
t <- read.csv(fs::path(read_path, "trials.csv"))
tt <- read.csv(fs::path(read_path, "trial_types.csv"))
st <- read.csv(fs::path(read_path, "stimuli.csv"))
su <- read.csv(fs::path(read_path, "subjects.csv"))

#### function to add missing columns to tables
## relies on df "g" as reference table
add_missing_cols <- function(data_df, table) {
  missing_col_indices <- !g[
    g$table==table,]$field_name %in% names(data_df)
  missing_cols <- g[
    g$table==table,]$field_name[missing_col_indices]
  data_df[missing_cols] <- NA
  data_df
}

### Update tables: add NA-filled missing columns to each table ###
## update administrations csv
add_missing_cols(a, "administrations") %>%
  write_csv(fs::path(write_path,"administrations.csv"))

## update datasets csv
add_missing_cols(d, "datasets") %>%
  write_csv(fs::path(write_path,"datasets.csv"))

## update trials csv
add_missing_cols(t, "trials") %>%
  write.csv(fs::path(write_path, "trials.csv"))

## update trial_types csv
tt <- add_missing_cols(tt, "trial_types")
tt$vanilla_trial <- 1 # all trials are vanilla

write.csv(fs::path(write_path, "trial_types.csv"))

## stimuli csv
#add_missing_cols(st, "stimuli") %>%
#  write.csv(fs::path(write_path, "stimuli.csv")) # no new fields

## subjects csv
#add_missing_cols(su, "subjects") %>%
#  write.csv(fs::path(write_path, "subjects.csv")) # no new fields


