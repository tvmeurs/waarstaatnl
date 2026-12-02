# Knit both pages of the website into HTML.
# Run from the project folder:  Rscript build.R   (or source("build.R") in RStudio)
#
# Requirements: R >= 4.1, packages rmarkdown + knitr, and pandoc
# (pandoc ships with RStudio; outside RStudio set RSTUDIO_PANDOC or install pandoc).

pages <- c("index.Rmd", "gegevensbescherming.Rmd")

for (p in pages) {
  rmarkdown::render(p, envir = new.env(), quiet = TRUE)
  message("Built ", sub("\\.Rmd$", ".html", p))
}

# Note: R Markdown always copies a small helper script to assets/lib/
# (set by `lib_dir` in the YAML headers). The pages do not use it, and
# assets/lib/ is listed in .gitignore, so it is never published.
