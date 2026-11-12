# =============================================================================
# DevEcon26 L11 — Finance and Development: data for the deck.
#
# Source: World Bank, Global Findex Database 2025 (survey waves 2011, 2014,
# 2017, 2021, 2024), read from the World Bank Data API, source 28. No key or
# download of the full database is needed.
#
# Writes two small CSVs next to this script, which the deck reads:
#   l11-findex-india-ts.csv   India over time: account ownership vs. formal
#                             borrowing (the "account is not use" slide)
#   l11-findex-compare.csv    2024: sources of and reasons for borrowing,
#                             India vs. lower-middle- and low-income countries
#
# Run from anywhere inside the project:  Rscript content/material/slides/data/L11-data.R
# The borrowing questions are not asked in all high-income economies, so the
# comparison uses income groups where India's peers sit.
# =============================================================================
suppressPackageStartupMessages({
  library(here); library(jsonlite); library(dplyr); library(readr)
})

out_dir <- here("content", "material", "slides", "data")

wb_findex <- function(indicator, countries, years = "2011:2024") {
  url <- paste0("https://api.worldbank.org/v2/country/",
                paste(countries, collapse = ";"), "/indicator/", indicator,
                "?source=28&format=json&per_page=1000&date=", years)
  message("Fetching ", indicator, " …")
  raw <- fromJSON(url)
  if (length(raw) < 2 || is.null(raw[[2]])) stop("No data for ", indicator)
  d <- raw[[2]]
  tibble(code      = d$country$id,
         country   = d$country$value,
         indicator = indicator,
         year      = as.integer(d$date),
         value     = d$value) |>
    filter(!is.na(value))
}

# ---- India over time ---------------------------------------------------------
india_ts <- bind_rows(
  wb_findex("account.t.d", "IND"),   # Account (% age 15+)
  wb_findex("fin22a",      "IND")    # Borrowed from a formal financial institution
) |>
  mutate(measure = recode(indicator,
                          "account.t.d" = "Has an account",
                          "fin22a"      = "Borrowed from a bank or similar"))

write_csv(india_ts, file.path(out_dir, "l11-findex-india-ts.csv"))

# ---- 2024 comparison ---------------------------------------------------------
groups <- c("IND", "LMC", "LIC")
labels <- c(
  "account.t.d"    = "Has an account",
  "borrow.any.t.d" = "Borrowed any money",
  "fin22b"         = "From family or friends",
  "fin22a"         = "From a bank or similar",
  "fin22c"         = "From a savings club",
  "fin22d"         = "For health or medical purposes",
  "fin22e"         = "To start or run a business"
)

compare <- bind_rows(lapply(names(labels), wb_findex,
                            countries = groups, years = "2024")) |>
  mutate(measure = labels[indicator],
         block = case_when(indicator %in% c("account.t.d", "borrow.any.t.d") ~ "Overall",
                           indicator %in% c("fin22a", "fin22b", "fin22c") ~ "Source",
                           TRUE ~ "Purpose"),
         country = recode(code, IND = "India", LMC = "Lower-middle income",
                          LIC = "Low income"))

write_csv(compare, file.path(out_dir, "l11-findex-compare.csv"))

message("Done: ", nrow(india_ts), " + ", nrow(compare), " rows written to ", out_dir)
