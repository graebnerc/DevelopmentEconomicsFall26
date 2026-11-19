# =============================================================================
# DevEcon26 L09 — data for the figures in DevEcon26_L09_Technology.qmd
#
# Writes small, tidy extracts to content/material/slides/data/l09-*.csv.
# The deck only reads these CSVs, so it renders offline and fast. Run this
# script again (from anywhere inside the project) to refresh the data:
#
#   Rscript content/material/slides/data/L09-data.R
#
# Sources
#   - Growth Lab at Harvard University, Atlas of Economic Complexity data on
#     Harvard Dataverse (releases of April 2026, trade up to 2024):
#       International Trade Data (SITC, Rev. 2)   doi:10.7910/DVN/H8SFD2
#       International Trade Data (HS, 92)         doi:10.7910/DVN/T4CHWJ
#       Growth Projections and Complexity Rankings doi:10.7910/DVN/XTAQMC
#       Product Space Networks                    doi:10.7910/DVN/FCDZBN
#   - World Bank, World Development Indicators (via the WDI package)
#   - Penn World Table 11.0 (content/material/pwt110.dta, already in the repo)
#
# The HS92 country-product file is ~450 MB. It is downloaded to a temporary
# folder and only the 2024 cross-section with RCA >= 1 is kept. To reuse a
# copy you already have, set ATLAS_RAW_DIR to the folder that holds the raw
# files under their Dataverse names (e.g. hs92_country_product_year_4.csv).
# =============================================================================

suppressPackageStartupMessages({
  library(here); library(dplyr); library(readr); library(tidyr)
  library(haven); library(WDI)
})

here::i_am("content/material/slides/data/L09-data.R")
out <- function(f) here("content", "material", "slides", "data", f)

YEAR_X  <- 2024   # cross-section year for the complexity figures
raw_dir <- Sys.getenv("ATLAS_RAW_DIR", unset = tempdir())

# Dataverse file ids of the April 2026 releases. The ids change with every new
# release: look them up on the dataset pages above if a download fails.
atlas_files <- c(
  "sitc_country_year.csv"           = 13685143,
  "hs92_country_product_year_4.csv" = 13685110,
  "hs92_product_year_4.csv"         = 13685116,
  "growth_proj_eci_rankings.csv"    = 13439575,
  "umap_layout_hs92.csv"            = 13438222,
  "top_edges_hs92.csv"              = 13438220
)

atlas <- function(name) {
  path <- file.path(raw_dir, name)
  if (!file.exists(path)) {
    message("Downloading ", name, " from Harvard Dataverse …")
    options(timeout = max(3600, getOption("timeout")))
    download.file(
      paste0("https://dataverse.harvard.edu/api/access/datafile/",
             atlas_files[[name]], "?format=original"),
      path, mode = "wb", quiet = TRUE)
  }
  path
}

case_iso <- c("KOR", "BRA", "TWN", "MEX", "ARG")

# ---- 1. ECI over time (SITC, 1962–2024) -------------------------------------
read_csv(atlas("sitc_country_year.csv"), show_col_types = FALSE) |>
  filter(country_iso3_code %in% case_iso) |>
  select(iso3 = country_iso3_code, year, eci, diversity, export_value) |>
  write_csv(out("l09-eci-sitc.csv"))

# ---- 2. Trade structure, Korea and Brazil (WDI, 1960–2024) -------------------
WDI(country = c("KR", "BR"),
    indicator = c(exports_gdp  = "NE.EXP.GNFS.ZS",     # exports, % of GDP
                  manuf_export = "TX.VAL.MANF.ZS.UN",  # manufactures, % of merch. exports
                  mva_gdp      = "NV.IND.MANF.ZS"),    # manufacturing VA, % of GDP
    start = 1960, end = YEAR_X) |>
  as_tibble() |>
  # WDI reports Brazil's missing pre-1981 manufacturing shares as 0.
  mutate(mva_gdp = if_else(mva_gdp == 0, NA_real_, mva_gdp)) |>
  select(iso3 = iso3c, year, exports_gdp, manuf_export, mva_gdp) |>
  arrange(iso3, year) |>
  write_csv(out("l09-wdi-trade.csv"))

# ---- 3. GDP per capita (PWT 11.0, expenditure side, 2021 PPP US$) ------------
read_dta(here("content", "material", "pwt110.dta")) |>
  filter(countrycode %in% case_iso) |>
  transmute(iso3 = countrycode, year, gdppc = rgdpe / pop) |>
  filter(!is.na(gdppc)) |>
  write_csv(out("l09-pwt-gdppc.csv"))

# ---- 4. ECI vs. income, cross-section ---------------------------------------
rank <- read_csv(atlas("growth_proj_eci_rankings.csv"), show_col_types = FALSE) |>
  filter(year == YEAR_X, in_rankings) |>
  select(iso3 = country_iso3_code, eci = eci_hs92)

wdi_x <- WDI(indicator = c(gdppc = "NY.GDP.PCAP.PP.KD",   # const. 2021 intl $
                           rents = "NY.GDP.TOTL.RT.ZS"),  # natural resource rents, % GDP
             start = YEAR_X - 5, end = YEAR_X, extra = TRUE) |>
  as_tibble() |>
  filter(region != "Aggregates") |>
  arrange(iso3c, desc(year)) |>
  group_by(iso3 = iso3c) |>
  # latest available value of each indicator within the five-year window
  summarise(country = first(country),
            gdppc   = first(na.omit(gdppc)),
            rents   = first(na.omit(rents)),
            .groups = "drop")

inner_join(rank, wdi_x, by = "iso3") |>
  filter(!is.na(eci), !is.na(gdppc)) |>
  write_csv(out("l09-eci-gdp.csv"))

# ---- 5. Who exports what: RCA >= 1 in YEAR_X (HS92, 4 digits) ----------------
# Only countries in the Growth Lab's rankings (population and export
# thresholds), so the matrix is the one behind the published ECI.
read_csv(atlas("hs92_country_product_year_4.csv"), show_col_types = FALSE,
         col_types = cols_only(country_iso3_code = "c", product_hs92_code = "c",
                               year = "i", export_rca = "d")) |>
  filter(year == YEAR_X, export_rca >= 1,
         country_iso3_code %in% rank$iso3) |>
  select(iso3 = country_iso3_code, product = product_hs92_code) |>
  write_csv(out("l09-rca-hs92.csv"))

# ---- 6. The product space (Atlas layout) with product complexity ------------
pci <- read_csv(atlas("hs92_product_year_4.csv"), show_col_types = FALSE,
                col_types = cols(product_hs92_code = "c")) |>
  filter(year == YEAR_X) |>
  select(product = product_hs92_code, pci, world_exports = export_value)

read_csv(atlas("umap_layout_hs92.csv"), show_col_types = FALSE,
         col_types = cols(product_hs92_code = "c")) |>
  # The layout file drops leading zeros ("101" for HS 0101); pad them back.
  mutate(product_hs92_code = formatC(as.integer(product_hs92_code), width = 4,
                                     flag = "0")) |>
  select(product = product_hs92_code, x = product_space_x, y = product_space_y,
         cluster = product_space_cluster_name) |>
  left_join(pci, by = "product") |>
  write_csv(out("l09-ps-nodes.csv"))

read_csv(atlas("top_edges_hs92.csv"), show_col_types = FALSE,
         col_types = cols(.default = "c")) |>
  transmute(from = formatC(as.integer(product_hs92_code_source), width = 4, flag = "0"),
            to   = formatC(as.integer(product_hs92_code_target), width = 4, flag = "0")) |>
  write_csv(out("l09-ps-edges.csv"))

message("L09 data written to ", out(""))
