# Manually downloaded data for the L10 deck

`L10-data.R` downloads everything it can. These three sources have no
scriptable download, so they are kept here, gzipped (`read_csv()` reads `.gz`
directly). All three were copied over in November 2026; refresh them by hand
when a new release appears.

| File | Source | Used for |
|---|---|---|
| `mfa4_export.csv.gz` | UN IRP Global Material Flows Database, full export from the Visualisation Centre at <https://www.materialflows.net/> (all flows, all materials, all countries, 1970–2024). Downloaded 2026-08, copied from the EcolEcon26 course repo (`analysis/data-manual/`, where a longer README explains the export). | World material footprint, Türkiye's DMC, net trade in raw material equivalents and material footprint per capita by income group |
| `fanning2022_trends.csv.gz` | Fanning, O'Neill, Hickel & Roux (2022), *The social shortfall and ecological overshoot of nations*, Nature Sustainability 5, 26–36; national data 1992–2015 from <https://goodlife.leeds.ac.uk/download-data/> (the `Biophysical_Historical` and `Social_Historical` sheets, stacked in long form: `country, iso3c, year, domain, indicator, value`). The site blocks scripted downloads. | Country doughnuts (Germany, Haiti, 2015) and the safe-and-just scatter (91 countries, 2011–2015) |
| `ndgain_vulnerability.csv.gz` | ND-GAIN Country Index, 2026 release, `vulnerability.csv` (scores 1995–2023), from <https://gain.nd.edu/our-work/country-index/download-data/>. | Climate vulnerability vs. income |

Values are normalised in the Fanning file: a biophysical value above 1 means
the downscaled boundary is transgressed, a social value above 1 means the
threshold is achieved. The newer "Doughnut 3.0" (Fanning & Raworth 2025)
publishes no country-level data, so it cannot replace this file.
