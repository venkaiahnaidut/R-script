suppressPackageStartupMessages(library(tidyverse)); library(lubridate); library(janitor)
datasets <- readRDS('data/processed/_datasets_raw.rds')
parse_types <- function(df){
  df |> mutate(across(matches('date$|_dt$|_at$'), ~ suppressWarnings(lubridate::ymd_hms(., quiet=TRUE)))) |>
       mutate(across(matches('^\\d+$|_id$|count$|amount$|qty$'), readr::parse_number))
}
checks <- list()
datasets_clean <- lapply(names(datasets), \(nm){
  df <- datasets[[nm]] |> remove_empty('cols') |> parse_types()
  key <- intersect(c('id','record_id','uuid','key'), names(df)); key <- if (length(key)) key[[1]] else NA
  v <- list(missing_keys=tibble(), dupes=tibble(), bad_date_ranges=tibble())
  if (!is.na(key)){ v$missing_keys <- df |> filter(is.na(.data[[key]]) | .data[[key]]==''); v$dupes <- df |> count(.data[[key]]) |> filter(n>1) }
  if (all(c('start_date','end_date') %in% names(df))) v$bad_date_ranges <- df |> filter(!is.na(end_date) & !is.na(start_date) & end_date < start_date)
  checks[[nm]] <<- v
  readr::write_csv(df, file.path('data/processed', paste0(nm,'_clean.csv')))
  df
})
names(datasets_clean) <- names(datasets); saveRDS(datasets_clean, 'data/processed/_datasets_clean.rds')
dir.create('outputs', showWarnings=FALSE)
for (nm in names(checks)){
  v <- checks[[nm]]
  if (nrow(v$missing_keys)) readr::write_csv(v$missing_keys, file.path('outputs', paste0('validation_',nm,'_missing_keys.csv')))
  if (nrow(v$dupes)) readr::write_csv(v$dupes, file.path('outputs', paste0('validation_',nm,'_duplicate_keys.csv')))
  if (nrow(v$bad_date_ranges)) readr::write_csv(v$bad_date_ranges, file.path('outputs', paste0('validation_',nm,'_bad_date_ranges.csv')))
}