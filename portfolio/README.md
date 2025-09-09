# Data Analyst Portfolio (Reusable R Templates)

Two reusable R projects you can adapt to any dataset:

1. **data-quality-metrics/** — generic pipeline to load CSVs, clean/validate, profile columns, and render a **Data Quality** R Markdown report.
2. **admin-data-cleaning/** — compact CSV/Excel wrangling script (joins, reshape, validation).

## Quick start
```bash
Rscript data-quality-metrics/install.R
Rscript data-quality-metrics/run_pipeline.R
Rscript admin-data-cleaning/scripts/clean_join_validate.R
```
Report: `data-quality-metrics/outputs/data_quality_report.html`.
