suppressPackageStartupMessages(library(tidyverse))
`%||%` <- function(a,b) if (is.null(a) || length(a)==0 || (is.atomic(a) && all(is.na(a)))) b else a
datasets <- readRDS('data/processed/_datasets_clean.rds')
profiles <- lapply(names(datasets), \(nm){
  df <- datasets[[nm]]
  tibble(
    dataset = nm,
    column = names(df),
    n = nrow(df),
    na_count = sapply(df, function(x) sum(is.na(x))),
    na_pct = round(100 * na_count / pmax(n,1), 2),
    distinct = sapply(df, function(x) dplyr::n_distinct(x)),
    example = sapply(df, function(x){ x[which.max(!is.na(x))] %||% NA })
  )
}) |> bind_rows()
readr::write_csv(profiles, 'data/processed/column_profiles.csv')