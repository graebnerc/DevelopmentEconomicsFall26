# =============================================================================
# DevEcon26 L10 — data for the figures in DevEcon26_L10_Environment.qmd
#
# Writes small, tidy extracts to content/material/slides/data/l10-*.csv.
# The deck only reads these CSVs, so it renders offline and fast. Run this
# script again (from anywhere inside the project) to refresh the data:
#
#   Rscript content/material/slides/data/L10-data.R
#
# Sources, downloaded to a temporary folder
#   - Our World in Data, CO2 and greenhouse gas emissions (owid-co2-data.csv):
#     Global Carbon Project; Jones et al. (GHG). Production-, consumption-based
#     and cumulative CO2, GHG without land use.
#   - Our World in Data grapher: HDI vs. GDP per capita (UNDP, World Bank),
#     technology adoption by US households (Comin and Hobijn 2004 and others).
#   - World Bank, World Development Indicators (via the WDI package): GDP
#     (constant 2015 US$), GDP per capita (PPP, constant 2021 $), population,
#     current income groups.
#   - Heating in German housing, 1990-2020 (Destatis, AGEB), as compiled for
#     Gräbner-Radkowitsch, Lage & Wiese (2024); a GitHub gist pinned to one
#     revision.
#
# Sources kept in data/manual/ (no scriptable download; see README there)
#   - UN IRP Global Material Flows Database export (mfa4_export.csv.gz)
#   - Fanning, O'Neill, Hickel & Roux (2022), national trends 1992-2015
#     (fanning2022_trends.csv.gz)
#   - ND-GAIN Country Index 2026 release, vulnerability scores
#     (ndgain_vulnerability.csv.gz)
# =============================================================================

suppressPackageStartupMessages({
  library(here); library(dplyr); library(readr); library(tidyr)
  library(WDI); library(countrycode)
})

here::i_am("content/material/slides/data/L10-data.R")
out <- function(f) here("content", "material", "slides", "data", f)
man <- function(f) here("content", "material", "slides", "data", "manual", f)
raw_dir <- Sys.getenv("L10_RAW_DIR", unset = tempdir())

fetch <- function(url, file) {
  path <- file.path(raw_dir, file)
  if (!file.exists(path)) {
    message("Downloading ", file, " …")
    h <- curl::new_handle(useragent = "Our World In Data data fetch/1.0")
    curl::curl_download(url, path, handle = h, quiet = TRUE)
  }
  path
}
owid_grapher <- function(slug) {
  fetch(paste0("https://ourworldindata.org/grapher/", slug,
               ".csv?csvType=full&useColumnShortNames=true"),
        paste0(slug, ".csv"))
}

# ---- World Bank WDI ----------------------------------------------------------
message("WDI …")
wdi_raw <- WDI(country = "all",
               indicator = c(gdp = "NY.GDP.MKTP.KD", gdppc = "NY.GDP.PCAP.PP.KD",
                             pop = "SP.POP.TOTL"),
               start = 1970, end = 2025, extra = TRUE)
wdi <- wdi_raw |>
  transmute(iso3 = iso3c, country, year = as.integer(year), gdp, gdppc, pop,
            region, income)
INCOME_LEVELS <- c("High income", "Upper middle income",
                   "Lower middle income", "Low income")
income_of <- wdi |>
  filter(income %in% INCOME_LEVELS) |>
  distinct(iso3, income)

# ---- OWID CO2 data -----------------------------------------------------------
owid <- read_csv(fetch("https://owid-public.owid.io/data/co2/owid-co2-data.csv",
                       "owid-co2-data.csv"),
                 show_col_types = FALSE, guess_max = 50000)

# ---- 1 · Climate vulnerability and income (slide: degradation) ---------------
vuln_raw <- read_csv(man("ndgain_vulnerability.csv.gz"), show_col_types = FALSE)
VULN_YEAR <- max(as.integer(grep("^[0-9]{4}$", names(vuln_raw), value = TRUE)))
gdppc_latest <- wdi |>
  filter(!is.na(gdppc), year <= 2024, income %in% INCOME_LEVELS) |>
  group_by(iso3) |> slice_max(year, n = 1) |> ungroup() |>
  select(iso3, gdppc, gdppc_year = year, income)
vuln <- vuln_raw |>
  select(iso3 = ISO3, country = Name, vulnerability = all_of(as.character(VULN_YEAR))) |>
  filter(!is.na(vulnerability)) |>
  inner_join(gdppc_latest, by = "iso3") |>
  mutate(vuln_year = VULN_YEAR)
write_csv(vuln, out("l10-vuln.csv"))
message("  vulnerability: ", nrow(vuln), " countries, ND-GAIN ", VULN_YEAR)

# ---- 2 · Three CO2 measures and the rankings ---------------------------------
CO2_ISOS <- c("USA", "CHN", "IND", "DEU", "GBR", "FRA", "BRA", "ZAF",
              "NGA", "BGD", "ETH", "AUS", "CAN", "SAU", "IDN")
co2_cols <- owid |>
  filter(iso_code %in% CO2_ISOS) |>
  select(iso3 = iso_code, year, co2, co2_per_capita, cumulative_co2)
# Fixed at 2024 (review, Dec 2026): the latest year in the OWID file can be a
# preliminary Global Carbon Project estimate.
CO2_YEAR <- 2024
stopifnot(co2_cols |>
  filter(year == CO2_YEAR, !is.na(co2), !is.na(co2_per_capita), !is.na(cumulative_co2)) |>
  nrow() == length(CO2_ISOS))
co2m <- co2_cols |>
  filter(year == CO2_YEAR) |>
  left_join(income_of, by = "iso3") |>
  mutate(country = countrycode(iso3, "iso3c", "country.name",
                               custom_match = c(USA = "United States",
                                                GBR = "United Kingdom")))
stopifnot(!anyNA(co2m$income))
write_csv(co2m, out("l10-co2-measures.csv"))
message("  CO2 measures: ", CO2_YEAR)

# ---- 3 · Material flows: unequal exchange and footprints ---------------------
irp <- read_csv(man("mfa4_export.csv.gz"), show_col_types = FALSE, progress = FALSE,
                col_types = cols(Country = col_character(), Category = col_character(),
                                 `Flow name` = col_character(), `Flow code` = col_character(),
                                 `Flow unit` = col_character(), .default = col_double())) |>
  select(area = Country, category = Category, flow = `Flow code`,
         matches("^[0-9]{4}$")) |>
  pivot_longer(matches("^[0-9]{4}$"), names_to = "year", values_to = "tonnes") |>
  mutate(year = as.integer(year)) |>
  filter(!is.na(tonnes))

irp_ctry <- irp |>
  filter(flow %in% c("MF", "RME_IMP", "RME_EXP", "DMC", "DE"),
         # predecessor states would match the ISO code of their successor
         !grepl("Former|USSR", area)) |>
  group_by(area, flow, year) |>
  summarise(tonnes = sum(tonnes), .groups = "drop") |>
  mutate(iso3 = suppressWarnings(countrycode(area, "country.name", "iso3c",
                                             custom_match = c(Kosovo = "XKX"))))

# Net trade in raw material equivalents and material footprint per capita,
# by today's World Bank income group (after Dorninger et al. 2021 and
# Schandl et al. 2017, with income groups instead of HDI groups).
mat_grp <- irp_ctry |>
  filter(!is.na(iso3)) |>
  select(iso3, flow, year, tonnes) |>
  pivot_wider(names_from = flow, values_from = tonnes) |>
  inner_join(income_of, by = "iso3") |>
  left_join(select(wdi, iso3, year, pop), by = c("iso3", "year")) |>
  filter(year >= 1990, !is.na(MF), !is.na(RME_IMP), !is.na(RME_EXP), !is.na(pop)) |>
  group_by(income, year) |>
  summarise(net_rme_gt = sum(RME_IMP - RME_EXP) / 1e9,
            mf_pc      = sum(MF) / sum(pop),
            n          = n(), .groups = "drop")
write_csv(mat_grp, out("l10-material-income.csv"))
message("  material by income group: ", min(mat_grp$year), "-", max(mat_grp$year))

# ---- 4 · GDP and HDI ---------------------------------------------------------
ghdi <- read_csv(owid_grapher("human-development-index-vs-gdp-per-capita"),
                 show_col_types = FALSE)
HDI_YEAR <- ghdi |> filter(!is.na(hdi__sex_total), !is.na(ny_gdp_pcap_pp_kd), !is.na(code)) |>
  count(year) |> filter(n >= 150) |> pull(year) |> max()
regions <- ghdi |> filter(!is.na(owid_region)) |>
  group_by(code) |> slice_max(year, n = 1) |> ungroup() |> select(code, owid_region)
gdp_hdi <- ghdi |>
  filter(year == HDI_YEAR, !is.na(code), !grepl("^OWID", code),
         !is.na(hdi__sex_total), !is.na(ny_gdp_pcap_pp_kd)) |>
  select(entity, code, year, hdi = hdi__sex_total, gdppc = ny_gdp_pcap_pp_kd) |>
  left_join(regions, by = "code") |>
  filter(!is.na(owid_region))
write_csv(gdp_hdi, out("l10-gdp-hdi.csv"))
message("  GDP-HDI: ", nrow(gdp_hdi), " countries, ", HDI_YEAR)

# ---- 5 · Decoupling: types, world, consumption-based -------------------------
ghg <- owid |> select(country, iso3 = iso_code, year,
                      ghg = total_ghg_excluding_lucf,
                      co2_pc = co2_per_capita,
                      cons_co2_pc = consumption_co2_per_capita)

gdp_const <- function(iso) wdi |> filter(iso3 == iso, !is.na(gdp)) |>
  transmute(year, value = gdp)

types <- bind_rows(
  gdp_const("TUR") |> mutate(country = "Türkiye", series = "GDP"),
  irp_ctry |> filter(iso3 == "TUR", flow == "DMC") |>
    transmute(year, value = tonnes, country = "Türkiye", series = "DMC"),
  gdp_const("CHN") |> mutate(country = "China", series = "GDP"),
  ghg |> filter(country == "China", !is.na(ghg)) |>
    transmute(year, value = ghg, country = "China", series = "GHG"),
  gdp_const("DEU") |> mutate(country = "Germany", series = "GDP"),
  ghg |> filter(country == "Germany", !is.na(ghg)) |>
    transmute(year, value = ghg, country = "Germany", series = "GHG")
) |> filter(year >= 1990)
write_csv(types, out("l10-decoupling-types.csv"))

world <- bind_rows(
  gdp_const("WLD") |> mutate(series = "GDP"),
  irp |> filter(area == "World", flow == "DE") |>
    group_by(year) |> summarise(value = sum(tonnes), .groups = "drop") |>
    mutate(series = "Material footprint"),
  ghg |> filter(country == "World", !is.na(ghg)) |>
    transmute(year, value = ghg, series = "Greenhouse gases")
) |> filter(year >= 1970)
write_csv(world, out("l10-world.csv"))

DEC_ISO <- c(DEU = "Germany", USA = "United States", WLD = "World",
             CHN = "China", IND = "India", CHE = "Switzerland")
dec <- wdi |>
  filter(iso3 %in% names(DEC_ISO), year >= 1990, !is.na(gdppc)) |>
  transmute(country = DEC_ISO[iso3], year, gdppc) |>
  inner_join(ghg |> filter(country %in% DEC_ISO) |> select(country, year, co2_pc, cons_co2_pc),
             by = c("country", "year"))
write_csv(dec, out("l10-decoupling-cb.csv"))
message("  decoupling: types to ", max(types$year), ", consumption-based to ",
        max(dec$year[!is.na(dec$cons_co2_pc)]))

# ---- 6 · Two y-axes: Germany -------------------------------------------------
de <- inner_join(gdp_const("DEU") |> rename(gdp = value),
                 ghg |> filter(country == "Germany") |> select(year, ghg),
                 by = "year") |>
  filter(year >= 1990, !is.na(ghg))
write_csv(de, out("l10-germany-gdp-ghg.csv"))

# ---- 7 · Rebound effect: heating in German housing ---------------------------
reb <- read_csv(fetch(paste0(
  "https://gist.githubusercontent.com/graebnerc/346608931c440c1a27cd431476b43779/raw/",
  "6724d8eb93c2f3c0945051338d71b1c37ffa5eae/rebound_data.csv"), "rebound_housing_de.csv"),
  show_col_types = FALSE) |>
  rename(year = 1, space = 2, per_m2 = 3, per_person = 4)
stopifnot(all(abs(reb$per_m2 * reb$space / reb$per_person - 1) < 0.01))
write_csv(reb, out("l10-rebound.csv"))

# ---- 8 · Adoption of new goods (optional closing slide) ----------------------
GOODS <- c("Flush toilet", "Radial tires", "Dishwasher", "Household refrigerator",
           "Microwave", "Washing machine", "Stove", "Automobile")
adopt <- read_csv(owid_grapher("technology-adoption-by-households-in-the-united-states"),
                  show_col_types = FALSE) |>
  rename(entity = 1, year = 2, share = 3) |>
  filter(entity %in% GOODS) |>
  select(entity, year, share)
if (!all(GOODS %in% adopt$entity))
  stop("OWID adoption data: missing ", paste(setdiff(GOODS, adopt$entity), collapse = ", "))
write_csv(adopt, out("l10-adoption.csv"))

# ---- 9 · Doughnut: country doughnuts and the safe-and-just scatter -----------
# Fanning et al. (2022): biophysical value = use / downscaled boundary (> 1 =
# transgressed); social value = outcome / threshold (> 1 = achieved).
fan <- read_csv(man("fanning2022_trends.csv.gz"), show_col_types = FALSE,
                col_types = cols(country = "c", iso3c = "c", year = "i",
                                 domain = "c", indicator = "c", value = "d"))

write_csv(fan |> filter(iso3c %in% c("DEU", "HTI"), year == 2015),
          out("l10-doughnut-countries.csv"))

# Selection and positions as in the paper's Fig. 1 (N = 91; 2011-2015 average).
fan_ok <- fan |>
  filter(!(domain == "social" & indicator == "Social Support")) |>
  group_by(country, year, domain) |>
  summarise(have = sum(!is.na(value)), .groups = "drop") |>
  pivot_wider(names_from = domain, values_from = have) |>
  group_by(country) |>
  summarise(ok = all(biophysical == 6) && all(social >= 9), .groups = "drop") |>
  filter(ok) |> pull(country)
stopifnot(length(fan_ok) == 91)
pop2015 <- wdi |> filter(year == 2015) |> select(iso3, pop)
safe <- fan |>
  filter(country %in% fan_ok, year %in% 2011:2015) |>
  group_by(country, iso3c, domain, indicator) |>
  summarise(value = mean(value, na.rm = TRUE), .groups = "drop") |>
  group_by(country, iso3c, domain) |>
  summarise(over = sum(value > 1, na.rm = TRUE), .groups = "drop") |>
  pivot_wider(names_from = domain, values_from = over) |>
  transmute(country, iso3 = iso3c, transgressed = biophysical, achieved = social) |>
  left_join(income_of, by = "iso3") |>
  left_join(pop2015, by = "iso3")
stopifnot(!any(safe$transgressed == 0 & safe$achieved >= 10))
write_csv(safe, out("l10-safe-just.csv"))
message("  safe and just: ", nrow(safe), " countries")

message("Done.")
