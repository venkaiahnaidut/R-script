pkgs <- c('tidyverse','readxl','janitor','lubridate','rmarkdown','knitr','scales')
to_install <- setdiff(pkgs, rownames(installed.packages()))
if (length(to_install)) install.packages(to_install, repos='https://cloud.r-project.org')
message('Packages ready')