# Session 9 slide review — `content/material/slides/DevEcon26_L09_Technology.qmd`

Converted 6 Nov 2026 from `DevEcon26_L09_Technology.pdf` (39 pages, no
Keynote file exists for this deck). **The deck exists and renders.**

This pass differs from L05–L08 in three ways, because you asked for it:

- **Typos are fixed** (list in A2). Wording is otherwise unchanged.
- **US spelling** throughout, as you decided for L07 (G5). The PDF mixed
  "Crystallised"/"Stylized", "modernisation"/"modernization", and so on.
- **New slides** for the topics on your checklist that the PDF did not
  cover. Each is marked `<!-- NEW -->` in the source and listed in section
  1. Delete any of them with `cut` in the table.

Every chart is redrawn from current data and is reproducible (section F).
Slide numbers below refer to **the new deck** (49 slides). The PDF page is
given in brackets, e.g. **10** [PDF 9]. Shorthand in *How to implement*: as
before, `yes` / `no` / `cut` / `script` / free text / a question.

---

## 0. What was done

- **`content/material/slides/DevEcon26_L09_Technology.qmd`**: the new deck,
  49 slides: all 39 PDF pages (title slide included), 9 new content slides
  (9, 11, 30–34, 37, 48) and a References slide.
- **`content/material/slides/data/L09-data.R`**: downloads and cuts the data
  (section F). It writes seven small CSVs `slides/data/l09-*.csv`
  (360 KB in total). The deck only reads those CSVs: it renders offline in
  about 10 s.
- **`euf-slides.scss`**: a new block "added for L09" at the end (roadmap
  kicker, box diagrams `.dg`, `.pro`/`.con`, `.figrow`, white bullets and no
  footer on `.quote` slides). Nothing above it changed, so L02–L08 render as
  before.
- **`references/references.bib`**: 23 new entries under "Session 9"
  (Freeman 1987, Lundvall 1992, Nelson 1993, Lall 1992, Kaldor 1978,
  Fagerberg 1988, Cohen & Levinthal 1990, Amsden 1989, Wade 1990, World Bank
  1993, Evans 1995, Krugman 1994, Hirschman 1968, Bruton 1998, Chang 2002,
  Hidalgo & Hausmann 2009, Hidalgo 2015, Hausmann et al. 2014, Feenstra et
  al. 2015, four Growth Lab datasets).
- **`assets/`**: 6 new images taken from the PDF: `portrait-freeman.jpg`
  (square, greyscale, as L05 G6), `collective-igloo.jpg`,
  `collective-office.jpg`, three Atlas screenshots.
- **Not touched:** the session page `s_09_Technology.qmd` (still
  `<!-- slides: pending -->`), the old PDF, the old analysis folder
  `s_09_Technology_analyses/` (see C2). Your uncommitted edits to the L07
  and L08 decks and the L07 script are also untouched.
- **Checked:** renders without warnings. Every slide was screenshotted at
  1600×900 with all builds shown, plus the intermediate states of every
  chart animation (10, 19, 20, 22, 28, 29, 37). Nothing overflows.

---

## Round 1 (11 Nov): G2, G4, G5, G6 applied

| Row | Slide | Was | Now |
|---|---|---|---|
| G4 | **28, 29** 1960 box | "Comparable incomes, industries, and constraints" | "Brazil richer and more industrialized than Korea" |
| G4 | Session page `s_09_Technology.qmd`, abstract | "starting from comparable positions in 1960, … while Brazil remained in the commodity periphery" | "in 1960 Brazil was about twice as rich as South Korea and more industrialized. South Korea overtook it in the early 1980s …, while Brazil, after decades of import-substituting upgrading, fell back towards the commodity periphery after 2000" |
| G5 | **35** | "**Technology-transfer** requirements on inward FDI" | "**Restricted FDI**: licensing, reverse engineering and foreign loans instead"; source line Amsden (1989), Kim (1997) (new bib key `kim1997`) |
| G2 | **36** | "Successful **import substitution** only until 1960s" | "**Import substitution** built an industrial base, but without export capacity and with little domestic learning" |
| G2 | **36** | "No technology learning from inward FDI …" | "Little technology learning …" |
| G2 | **36**, NIS box | "Stayed in sparse periphery of the product space" | "Moved toward the core of the product space until about 2000, then fell back" |
| G5 | **38**, FDI row | "Transfer requirements / Domestic linkages" vs. "Resource enclave / Limited spillovers" | "Little FDI: licensing, reverse engineering" vs. "MNC-led, resource enclaves / Limited spillovers" |
| G6 | **38**, political row | "Stable, massive aid and security guarantees by US" | "Authoritarian, but continuous development policy; massive US aid and security guarantees" |
| G2 | **38**, product space row | "No strategic moves, stuck in periphery" | "Upgrading until about 2000, then re-primarization" |

Left as is: the 2000 box on 28–29 ("Brazil remains in periphery") and
"Continued dependence on simple commodities" on 36. Both still hold for
2000 and today. Re-rendered and screenshotted (28, 29, 35, 36, 38): nothing
overflows.

---

## Round 2 (19 Nov): your B comments, B rows and C rows

A new slide 24 was added, so the deck now has **50 slides**. From your
slide 24 on, every number below is one higher than in your comments
(your 26 is now 27, 28 → 29, 30 → 31, 31 → 32, 32 → 33, 39 → 40).

| Your comment | Now | Done |
|---|---|---|
| **8** neoclassical baseline unclear | Column heads "Baseline: the Solow model (session 4)" and "Why it fails: the technology-gap view"; speaker notes on Solow vs. endogenous growth vs. the technology-gap view | yes |
| **11** remove theory row | Removed | yes |
| **15** larger font on the left | The three questions at 1.05em (were 0.85em). With B5: the educational system is now a fifth actor *inside* the system, with its own arrows | yes |
| **21** names top right, then below | The three networks and the three names (stacked top right, shuffled: Brazil, Nigeria, Germany) on entry; one click moves each name below its network, as in EcolEcon26 L05, slide 25 (new `.psq`/`.psname` in the SCSS) | yes |
| **23** example from the inbox | The T-shirt/CPU example is gone. 23 keeps the bullets and the path-dependence bar; **new 24** is the stylized product space of EcolEcon26 L05, slide 23 (same SVG and builds: network, close pairs, far pairs, fossil exporter, step-by-step path to renewables; its CSS copied into the L09 block) | yes |
| **26 → 27** growth opportunities | Out of the in-class list: "**Optional, at home:** … → Growth Opportunity". Also B9 (1995; tool names checked on the Atlas today: Trade Composition, Trade Map, Trade Over Time, Product Space, Growth Opportunity) and B10 (task box, 10-minute timer). "Before next week" adjusted | yes |
| **28 → 29** names overlap in 1980 | End labels of all five countries are now pushed apart vertically (one `ggrepel` layer); also applies to the trade and ECI charts | yes |
| **30 → 31** "overvalued", ISI | Headers now "Import-substituting industrialization (ISI)" / "Export-oriented industrialization (EOI)". "Overvalued: cheap imported machines" is correct and is explained in the speaker notes, with binding constraints, the exchange-rate story for both strategies, and what ISI/EOI mean | yes |
| **31 → 32** verify, explain | Checked: CEPAL 1948, BNDE 1952, Petrobras 1953, Brazil ~7% growth 1950–80, Hirschman's "easy"/"hard" phases. Notes explain the mechanism behind "Origin" (commodity collapse → no dollars → forced substitution; Second World War) and how instruments 1 (tariffs, quotas, multiple exchange rates, Brazil's "law of similars") and 3 (tariff-jumping FDI, local-content rules of Brazil's 1956 car program) work | yes |
| **32 → 33** red thread | Speaker notes: everything ends in a shortage of dollars; protection without learning pressure; debt and 1982 | yes |
| **39 → 40** red thread | Speaker notes: the Korea–Brazil case as a test of all three paradigms, and what each explains and misses | yes |
| B2, B4, B7, B8, B13 | B4: "as firm-level evidence" on 12; the others needed no change | yes |
| B5 | See 15 above | yes |
| B11 | 44: "A Korean EPB or Taiwanese CEPD equivalent" | yes |
| B12 | 45: "now banned or restricted under WTO rules" | yes |
| C2 | `content/material/s_09_Technology_analyses/` removed with `git rm` (staged, not committed) | yes |
| C5 | Session page: Amsden (1989) and Bruton (1998) added to the further readings | yes |

The speaker notes are in `::: {.notes}` blocks (press **S** in the deck);
`Update.command` strips them from the published copy. Rendered without
warnings; slides 8, 11, 15, 21 (both states), 23, 24, 27, 29, 30, 31 and 38
screenshotted, and the 1980 chart drawn separately. Nothing overflows.

Not done because you left them open: G1 (time), G3, G7–G12 and the A rows
without an answer.

---

## Round 3 (19 Nov): G3, G7–G12

A learning-objectives slide is now slide 2, so the deck has **51 slides**
and every slide from the old 2 on moved up by one again.

| Row | Now | Where |
|---|---|---|
| G3 | Speaker notes: "be quick (one minute)", what tutorial §6 already covers (ECI, product space, Atlas/OEC, the 2021 ECI–income correlation with the resource-rent control), what to say, and that 20–22 deserve the time instead | slide 23, notes; script |
| G7 | Three concrete systems (Korea: KIST, chaebol labs, directed credit; Taiwan: ITRI, UMC/TSMC spin-offs, Hsinchu; Brazil: Embrapa, Embraer, Petrobras, the 1984 informatics law), each mapped onto the NIS diagram | script, "National Innovation Systems" |
| G8 | Quote now "Success breeds further success and failure begets more failure." (Kaldor 1980, p. 88), with a source line. **New bib key `kaldorFoundationsFreeTrade1980`.** Your entry listed Malinvaud and Fitoussi as co-authors and the book title as series; they are the editors of *Unemployment in Western Countries*, so the entry has Kaldor as author, them as editors, and the book as booktitle. Otherwise the citation would read "Kaldor, Malinvaud and Fitoussi (1980)" | slide 11 |
| G9 | The Kaldor paradox spelled out: what Kaldor found, why it is a paradox, the technology-gap resolution, Fagerberg (1988), Dosi et al. (2015). **Still check the exact country figures in Kaldor (1978) before quoting them**: I could not see that text | script, "Competitiveness: costs or technology?" |
| G10 | Speaker notes: what the ECI misses (services, assembly; Mexico), why exports are still a fair proxy (Saltarelli et al. 2020: exports mirror domestic production for goods, not for services), and the assumption that you can only export what you have the capabilities for. Source line on the slide. **New bib key `saltarelliExportProbeDomestic2020`** | slide 39, notes and source line |
| G11 | The four Tigers are four models: Korea, Taiwan, Hong Kong (free-trade entrepôt), Singapore (FDI-led) | script, "Export-led industrialization in East Asia" |
| G12 | New slide 2 "Learning objectives": no automatic diffusion; price vs. technological competitiveness; product space and ECI; why ISI and export-led industrialization ended differently; relating the approach to dependency theory and the other grand theories (growth models, NIE) | slide 2 |

**New file:** `content/material/slides/DevEcon26_L09_Script.md` (C4), in the
shape of the L06 script. It holds G7, G9 and G11 and points to the speaker
notes on slides 9, 23, 32–34, 39 and 41.

Rendered without warnings; slides 2, 11, 39 and the References slide were
screenshotted. Nothing overflows.

Still open: G1 (time plan). A2, A3, A5, A8 confirmed on 19 Nov; no slide changes needed.

---

## Round 4 (19 Nov): slides 30, 32, 36, 39

| Slide | Now |
|---|---|
| **30** | Bullet; then the 1960 box **with** the chart to 1980; then arrow and 2000 box **with** the chart to 2023; then the question. Explicit fragment indices on this slide |
| **31** | Exports chart on entry; one click swaps it for manufactures |
| **32** | Cell now "Competitive, often undervalued: cheap exports". Notes: "competitive" = at or somewhat below equilibrium, so often undervalued; Rodrik (2008) on undervaluation and growth; Korea and Taiwan realistic rather than deeply undervalued, China in the 2000s the strong case. Source line adds Rodrik (2008). **New bib keys** `rodrik2008`, `rodrik2016`, `lee2013` |
| **36** | Notes on the three readings: World Bank (1993) "market-friendly", Amsden/Wade "getting prices wrong" with reciprocity, Krugman (1994)/Young "mere accumulation" with its counter-argument; the technology-gap view sides with Amsden and Wade |
| **39** | Notes on Brazil after 2000: commodity super-cycle and China; Dutch disease (real from about R$3.9 to R$1.6 per US$, 2002–2011); Chinese competition; industrial policy feeding "national champions" in commodities; and the innovation literature: premature deindustrialization (Rodrik 2016), weak NIS (R&D about 1.2% of GDP vs. about 5% in Korea), product-space periphery, Lee's (2013) middle-income trap, and the counter-view of resources as a platform (Marin, Navas-Alemán and Pérez 2015) |

Rendered without warnings; the build states of 30 and 31 and slide 32
screenshotted.

---

## 1. Coverage of your checklist

| Topic | In the PDF | In earlier sessions | Now in the deck | Remaining gap |
|---|---|---|---|---|
| **Import substitution (ISI)** | One bullet on 36 [29]: "Successful import substitution only until 1960s" | L08, "The practical implication": *Pragmatic reform (ECLA): protect infant industries … See next topic*. So L08 promises it, but no one explains it | **New 30** (ISI vs. export-led, table), **new 31** (the strategy), **new 32** (why it ran out of steam) | — |
| **Export-led growth** | 35 [28]: "Strong focus on exports" only | L06: "Export-led growth" as one of the mainstream alternatives to AJR (Bhagwati cover). L08 solution sheet mentions the Asian Tigers | **New 30**, **new 33** (the strategy), **new 34** (why it succeeded); chart on 29 | — |
| **Price competitiveness** | Implicit on 12 [10] ("relative costs") | — | **New 11** (table: price vs. technological competitiveness); named on 12 | Kaldor paradox still without numbers (B6) |
| **Technological competitiveness** | 12 [10] ("absolute technological advantage") | — | **New 11**; named on 12 | — |
| **Technological capabilities** | Used on 6, 8, 10, 23 but never defined | L08 appendix: "Tech. dependence" | **New 9** (definition, Lall's investment / production / linkage capabilities, national level) | — |
| **Economic complexity** | 18–24 [16–22] | **Already covered**: L02 table ("Economic complexity: what *can* this economy make? Exported goods only"); tutorial *Measuring development*, section 6 (ECI, product space, Atlas and OEC links, ECI–GDP correlation for 2021 *with* control for resource rents); methodology hub resource 2.3 | 19–22 redrawn with 2024 data; new 37 (ECI over time) | **Overlap**: slide 22 repeats the tutorial. Proposed G3 |
| **National Innovation Systems** | 14–16 [12–14] | — | Same, plus Freeman (1987), Lundvall (1992), Nelson (1993) as sources | No concrete NIS example beyond the Korea bullets (G7) |
| **ISI in Latin America and why it failed** | Not covered | L08 Prebisch–Singer (appendix) gives the rationale | **New 31–32** | "Failed" is contested; the data on 29 and 37 show Brazil upgrading until about 2000 (G2) |
| **Export-led strategy of the Asian Tigers and why it succeeded** | Partly: 35 [28] lists instruments | — | **New 33–34** | The deck means Korea and Taiwan. Hong Kong and Singapore followed different models (free-trade entrepôts, FDI-led); one sentence in the script would do |

---

## N. Builds and animations

`incremental: true` as in all decks. Write `no` to get the plain build back.

| # | Slide | Build | Why | How to implement |
|---|---|---|---|---|
| N1 | **6** [6] Quote | The quote stands; the two bullets one by one | Claim first, then where it agrees and differs with dependency theory | |
| N2 | **8** [8] Neoclassical baseline | Left column point by point, then right column | The PDF's two columns are the "claim → why it fails" contrast | |
| N3 | **9** NEW Technological capabilities | Definition; the three capability boxes one by one; the national level | | |
| N4 | **10** [9] Capability trap | Low capabilities; then **round the cycle**: each arrow draws itself and the box it points to follows; the re-combination loop; the centre text last (7 clicks) | The cycle is the argument; built step by step it can be narrated | |
| N5 | **11** NEW Two notions of competitiveness | Table row by row: row label with the price cell, then the technology cell; the question | As L05/L08 tables | |
| N6 | **12 → 13** [10 → 11] Costs or technology? | **Auto-animate**: on 13 the sub-bullets fold away and the three main points move up; then the policy box | Same argument, its conclusion | |
| N7 | **14** [12] NIS | Bullet; then Freeman quote with portrait | | |
| N8 | **15** [13] NIS diagram | Four actors; the interaction arrows draw; macroeconomy and market conditions; infrastructure, institutions, education; the three questions (5 clicks) | Actors, then system, then context, then the questions to ask of it | |
| N9 | **16** [14] Comparison table | Row by row | | |
| N10 | **18** [16] Collective knowledge | Bullets; igloo; office; closing bullet | | |
| N11 | **19** [17] Crystallized capabilities | Bullets; the matrix; the caption sentence; the three-layer network (country–capability–product), then it collapses to the observable country–product network | The small network explains *why* the matrix is triangular | |
| N12 | **20** [18] Product space | Network in sector colours on entry; with the last bullet ("High PCI") it re-colours by product complexity | Shows where the complex products sit, which the PDF only claimed | |
| N13 | **21** [19] Country examples | Germany, Brazil, Nigeria one by one | | |
| N14 | **22** [20] ECI | Bullets; scatter; then resource-rich countries in red with names | The PDF's two panels, now one chart that changes | |
| N15 | **23** [21] Relatedness | T-shirts → trousers; T-shirts ✖ CPUs; bullets; conclusion bar | | |
| N16 | **28** [26] Two paths | 1960 box; arrow and 2000 box; GDP chart **to 1980**; chart **to 2023**; question | The crossing (1983) and the divergence after it become two separate moments | |
| N17 | **28 → 29** [26 → 27] | **Auto-animate**: left side stays; the chart switches to exports/GDP, then manufactures in exports | | |
| N18 | **30–34** NEW | Table row by row (30); bullets in document order (31–34); conclusion arrows | | |
| N19 | **37** NEW ECI over time | Chart to 2000; chart to 2024; the two readings | Brazil's upgrading and its reversal as two clicks | |
| N20 | **38** [30] Comparison table | Row by row | | |
| N21 | **39** [31] No paradigm is perfect | One paradigm box per click | The PDF placed the boxes staggered; now a row of three, strengths green, weaknesses red as in the PDF | |
| N22 | **42–45** [34–37] Critiques | Bullets, then the box. On 44 the Chang cover comes with the WTO bullet | | |

---

## F. Figures: what was redrawn, from which data

All data are cut by `slides/data/L09-data.R` (run it to refresh; Dataverse
file ids are listed in the script and change with each Growth Lab release).

| # | Slide | PDF figure | New figure | Data | Note | How to implement |
|---|---|---|---|---|---|---|
| F1 | **19** [17] | Country × product matrix (image, year unknown) | Same matrix for **2024**: 145 countries × 1,242 products, cell filled if RCA ≥ 1, countries by diversity, products by ubiquity | Growth Lab, HS92 4-digit, April 2026 | The triangle is clearly visible | |
| F2 | **19** [17] | Small network (image) | Redrawn as SVG with a consistent example: c1 has three capabilities, c2 two, c3 one; p3 needs all three. The collapsed network is then exactly nested | After Hidalgo & Hausmann (2009) | | |
| F3 | **20** [18] | Product space (image, source line cut off: "Hausmann, Hidalgo et al. (201") | Atlas layout (865 products, strongest links), coloured by sector, then by PCI 2024 | Growth Lab, Product Space Networks + HS92 PCI | The Atlas now uses a UMAP layout, so it looks different from the 2007 picture | |
| F4 | **21** [19] | Three regional composites (images) | Single countries, 2024: Germany, Brazil, Nigeria | Growth Lab HS92, RCA ≥ 1 | Captions now "Germany (industrialized)" etc. Swap countries if you prefer (e.g. Korea for Germany, to link to the case study) | |
| F5 | **22** [20] | ECI vs. GDP 2015–2017, two panels | ECI 2024 vs. GDP per capita (PPP, log scale), 141 countries; resource-rich (rents ≥ 10% of GDP) in red | Growth Lab rankings (ECI HS92) + WDI | Same message as before; overlaps the tutorial (G3) | |
| F6 | **28** [26] | GDP per capita KOR/BRA, PWT 11.0, `rgdpo/pop`, title "1960–2000" but data to 2023, caption "2017 USD" | `rgdpe/pop` (the PWT's recommended measure for comparing living standards), 1953–2023, Taiwan, Mexico, Argentina as grey context | PWT 11.0 | The old caption was wrong: **PWT 11.0 is in 2021 US\$**. Korea overtakes Brazil in **1983** | |
| F7 | **29** [27] | Manufacturing value added, % of GDP (WDI) | **Replaced** by exports (% of GDP) and manufactures (% of merchandise exports) | WDI `NE.EXP.GNFS.ZS`, `TX.VAL.MANF.ZS.UN` | WDI has no Brazilian value before 1981 (it reports 0) and the series halves between 1985 and 1995, partly a statistical break. The trade charts show ISI vs. export-led directly. Say `revert` to get MVA back | |
| F8 | **37** NEW | — (your script made `fig_03_eci.pdf`, but it was not in the PDF) | ECI 1962–2024, Korea and Brazil, with Taiwan, Mexico, Argentina in grey | Growth Lab SITC, April 2026 | See G2: this chart contradicts parts of slides 36 and 38 | |

---

## A. Changes made while converting (for your confirmation)

| # | What | Why | How to implement |
|---|---|---|---|
| A1 | Title slide from the YAML, dividers as in L05–L08, "EUF" on dividers | House style | *as L05: yes* |
| A2 | **Typos fixed**: "relatednes" (6); "non excludable" (8); "capacity to catch-up" → "catch up" (8); "technology tends to dominant" (13); quote missing its opening mark (14); "endogeneously", "transactions costs" (16); "person byte" → "personbyte", Hidalgo's term (18); "Country pendant to the PCI" → "counterpart of" (22); "How did both properties have changed" → "How have both properties changed", "What do the growth opportunities analysis imply" → "does" (26); "highlights/shallows" → "highlights/obscures" (28, 29; please check that this is what you meant); "short-run markets signals", "moves on product space" → "in the" (35); "technologiy", "1980 debt crises" → "1980s debt crisis" (36); "geo-political", "De-politisation" (39); "East-Asia" (44); "Brazil s IT protection policy in 70s and 80s" (45); "contemporaneous framework" → "contemporary" (47) | You asked for typo fixes | *yes (19 Nov), incl. "obscures"* |
| A3 | **44** [36]: "Most successful policies of **South** Asia **not** banned under WTO rules" → "of **East** Asia **now** banned" | Both look like typos: the slide is about East Asia, and the hypothesis box says the policies are denied to others today. **Please confirm**; see B12 for "banned" | *yes (19 Nov)* |
| A4 | US spelling throughout (Crystallized, Stylized, industrialization, modernization, labor, …) | As L07 G5 | *as L07 G5: yes* |
| A5 | 12 [10] names the two concepts: "(*price competitiveness*)", "(*technological competitiveness*)" after the two sub-bullets | Your checklist; the only change to existing wording besides typos | *yes (19 Nov)* |
| A6 | Citations as `[-@key]` with a References slide | As L05–L08 | *as L05/L06: yes* |
| A7 | "Before next week" slide (48): the two mandatory readings, finishing the Atlas exercise, pointer to session 10 | As L05 G10 / L06 G8 / L07 G6 | *as L05: yes* |
| A8 | Freeman quote attributed "Christopher Freeman (1987, p. 1)" | The PDF had the name only. p. 1 is the page usually cited; please confirm if you have the book | *confirmed (19 Nov)* |

---

## G. Feedback on content

| # | Topic | Observation | Proposed | How to implement |
|---|---|---|---|---|
| G1 | **Time** | 49 slides, of which about 38 are content, plus the Atlas exercise. Even at L08's pace this does not fit 90 minutes with an exercise of 20–25 minutes | Candidates to shorten: (a) 22 as a one-minute recap of the tutorial (G3); (b) 31 and 33 into the script, keeping 30, 32 and 34; (c) critiques 42–45 to one slide with four boxes, since the case study and 39 already raise them; (d) the Atlas exercise as homework, with 10 minutes in class to get started | |
| G2 | **The Brazil story vs. the data** (36, 38) | "Successful import substitution only until 1960s", "No strategic moves, stuck in periphery", "Stayed in sparse periphery of the product space". The new data say otherwise for 1960–2000: Brazil's ECI rose from −0.53 (1962) to 0.81 (2000); manufactures went from 3% to 57% of its goods exports; the "milagre" (1968–73) and the II PND (1974–79) *deepened* ISI. Embraer, Petrobras' deep-water technology and Embrapa are NIS successes. The reversal came with the debt crisis, 1990s liberalization, and the post-2000 commodity boom (ECI back to 0.12; manufactures 23% of exports) | Reword 36: "ISI built an industrial base, but without export capacity and with little domestic learning" and 38, last row: "Upgrading until the 1980s/2000, then re-primarization". Slide 37 (new) already shows it; the point fits the "selective evidence" critique (45) as a self-critique of the case study | *yes (11 Nov): done, see Round 1* |
| G3 | **ECI vs. income repeats the tutorial** (22) | Tutorial *Measuring development* §6 runs the same correlation (2021) and controls for resource rents; L02 introduced ECI as an indicator family | Keep 22 short, say "you know this from the tutorial", and spend the time on 19–21 (how ECI is built), which the tutorial does not show | |
| G4 | **1960 box** (28, 29): "Comparable incomes, industries, and constraints" | PWT 11.0: Brazil \$2,700 vs. Korea \$1,360 per head in 1960 (2021 PPP \$), i.e. Brazil was twice as rich; Korea overtook it only in 1983. Brazil was also more industrialized, and the constraints differed (Brazil: large home market and resources; Korea: neither, plus war damage and US aid). The chart on 28 shows this, so students will notice | "1960: Brazil richer and more industrialized than Korea". That makes the reversal more striking. The session page abstract says "starting from comparable positions in 1960" too | *yes (11 Nov): done, incl. session page* |
| G5 | **Korea and FDI** (35, 38) | "Technology-transfer requirements on inward FDI" and "FDI strategy: transfer requirements, domestic linkages". Korea in fact *kept FDI out* for long and acquired technology through licensing, capital-goods imports, foreign loans and reverse engineering (Amsden 1989; Kim 1997, *Imitation to Innovation*). Transfer requirements on FDI describe Taiwan (partly), Singapore and China better | 35: "Restricted FDI; licensing, reverse engineering, foreign loans instead". 38: "Licensing and reverse engineering, few FDI" vs. "MNC-led, resource enclaves" | *yes (11 Nov): done* |
| G6 | **"Stable political environment"** (38) | Korea had the 1961 coup, Park's assassination (1979), Gwangju (1980), the 1997 crisis. What was stable was the *direction of development policy*, under authoritarian rule | Row "Political environment": "Authoritarian, but continuous development policy; massive US aid and security guarantees" | *yes (11 Nov): done* |
| G7 | **NIS without examples** (14–16) | The NIS slides stay abstract; the first concrete actors appear on 35 | One concrete NIS per region in the script: Korea's KIST (1966) and the chaebol R&D labs; Taiwan's ITRI (1973) and the TSMC spin-off (1987); Brazil's Embrapa and Embraer (and the 1984 informatics law as a failure, which 45 mentions) | |
| G8 | **Kaldor quote** (10) | "Success breeds success, failure begets more failure" (N. Kaldor): I could not find it verbatim in Kaldor; the idea of cumulative causation is Myrdal (1957) and Kaldor (1970s). It may be a paraphrase | Find the source, or set it as "after Kaldor" | |
| G9 | **Kaldor paradox** (12) | Named but not explained. Kaldor (1978): among 12 industrial countries, 1963–75, those whose export market shares grew fastest had the *fastest* growth in relative unit labor costs (usually summarized as Japan and West Germany vs. UK and US). Fagerberg (1988) confirmed that technology and capacity, not costs, explain market shares | Script note with the numbers (please check them in Kaldor 1978 or Fagerberg 1988 before using them) | |
| G10 | **What ECI measures** | ECI uses exports of goods only: services (India, Ireland) are missing, and assembly in global value chains looks "complex" (Mexico's ECI is above 1, see the grey line on 37; compare the Vietnam case in Exercise II of session 8) | One sentence when showing 37, or a fifth critique "exports are not capabilities" | |
| G11 | **"Asian Tigers"** | The deck means Korea and Taiwan. Hong Kong and Singapore did not follow the protection + export-discipline model | Script note | |
| G12 | **Learning objectives** | L07/L08 open with learning objectives; this deck goes straight to the roadmap | Add one, e.g. (1) explain why technology does not diffuse automatically, (2) contrast price and technological competitiveness, (3) read the product space and the ECI, (4) explain the different outcomes of ISI and export-led industrialization | |
| G13 | **Image credits** | None in the PDF. Freeman portrait, igloo, office photo: unknown. The Atlas screenshots show the old landing page | Look up the sources; possibly new Atlas screenshots | *as L05: look up the sources, add credit lines, report the ones I cannot find* |

---

## B. Slide by slide (beyond A and G)
8: what is the neoclassical baseline? Growth models content? -> this needs to be more clear
11: remove theory row
15: font on left larger
21: first show the networks, and put all three names in the top right; a click the moves the names below the networks (their current position)
23: replace by the example in the slides in inbox (also slide 23)
26: the growth opportunities analysis is not explained yet -> better as an optional exercise at home
28: the names in 1980 overlap, should be changed
30: what is meant by "Overvalued: cheap imported machines" (if correct, add explanatory bullet in speaker notes); also add very concise, bullet style speaker notes explaining binding constraints and the story behind the exchange rate; what is ISI?
31: verify these statements and add consise   explanations to the speaker notes:
    - second bullet, what are the mechanisms behind
    - Instruments: how does the third bullet work, and what is for the first?
32: add speaker notes with the red thread for this 
39: same

| # | Slide | Tag | Now | Proposed | How to implement |
|---|---|---|---|---|---|
| B1 | **6** [6] Quote | source | No attribution | If this is your own synthesis, fine; otherwise a source | ignore|
| B2 | **8** [8] | source | "Absorptive capacity" | Cohen & Levinthal (1990) added as source line | yese|
| B3 | **10** [9] | wording | "Less re-combination" loop on "Low capabilities" | Fine; maybe "less recombination" (one word, as on 23) | |
| B4 | **12** [10] | wording | "Dosi et al. (2015, see readings) as **recent** evidence" | 2015 is no longer recent; "as firm-level evidence" | yes|
| B5 | **15** [13] | check | "Educational system" is an *input from outside* the system box | In most NIS diagrams (OECD, Lundvall) education and training are *part* of the system. Move it into the box? | yes|
| B6 | **16** [14] | ok | — | — | |
| B7 | **20** [18] | check | "Products in the **center**: the most valuable capabilities" | In the current Atlas layout the complex products sit in the dense left-centre region (machinery, chemicals, electronics); the chart on 20 shows this. Fine as is | yes|
| B8 | **24** [22] | link | Screenshot of the Atlas | The screenshot is now a link to atlas.hks.harvard.edu | yes|
| B9 | **26** [24] | check | "since 1990" | The Atlas' HS data start in 1995 (SITC in 1962). "since 1995"? Also check that the tool names (Tree map, Trade map, Trade over time, Network, Growth opportunities) match the current Atlas interface | yes|
| B10 | **26** [24] | task | Exercise without time, link or timer | As L07 G9: task box and timer. **How many minutes?** | 10|
| B11 | **43** [35] | wording | "A Korean EPB or Taiwanese **ITRI** equivalent" | ITRI is a research institute, not a planning bureaucracy. Taiwan's counterpart of the EPB was the CEPD (Council for Economic Planning and Development) | yes|
| B12 | **44** [36] | wording | "now banned under WTO rules" (after A3) | Not all: export subsidies (SCM agreement) and local-content rules (TRIMs) are banned, tariffs are bound, patents enforced (TRIPS); directed credit is not banned. "now banned or restricted" | yes|
| B13 | **47** [39] | ok | "Four potential weaknesses" | Matches the four critiques | yes|

---

## C. Open issues — decisions I could not make

| # | Issue | Options | Your decision |
|---|---|---|---|
| C1 | Website link | As L05: publish after the lecture with `PublishSlides.command`, entering `09`; render the HTML first (it is gitignored) | *as L05: (a), after the lecture* |
| C2 | **Old analysis folder** `content/material/s_09_Technology_analyses/` (tracked, incl. a 17 MB CSV) | Superseded by `slides/data/L09-data.R`. Its script uses `rgdpo`, labels PWT 11.0 as 2017 US\$, and reads an older SITC section file. (a) delete the folder, (b) keep it | removr|
| C3 | Old PDF `DevEcon26_L09_Technology.pdf` | Delete once final, or keep | *as L05: you delete it yourself* |
| C4 | Script file | Create `DevEcon26_L09_Script.md` once rows are marked `script` (G7, G9, G11 are candidates) | *as L05/L06: yes, in the same shape as `DevEcon26_L06_Script.md`* |
| C5 | Session page | The abstract repeats the 1960 claim (G4). Further readings could gain one classic on each strategy: Amsden (1989) or Wade (1990); Hirschman (1968) or Bruton (1998) | yes|

---

## D. To do before the lecture (20 Nov 2026)

1. ~~Decide G2, G4, G5, G6~~ (done 11 Nov, see Round 1).
2. **Time plan (G1):** decide what to cut or move to the script, and the
   exercise minutes (B10).
3. **Check the new slides** 9, 11, 30–34, 37, 48 for wording and emphasis;
   mark `cut` where you do not want them.
4. **Check the Atlas exercise** against the current Atlas interface (B9),
   and decide whether it gets a page on the website like the exercises of
   sessions 7 and 8.
5. **Sources:** the Kaldor quote (G8), the Kaldor paradox figures (G9), the
   Freeman page (A8), and image credits (G13).
6. **Update the session page** abstract (C5).
7. **Commit.** Nothing is committed. The working tree also holds your own
   uncommitted changes to the L07 and L08 decks and the L07 script; commit
   them separately.
8. **After the lecture:** `PublishSlides.command` with `09`, then
   `Update.command` (C1), and a take-aways entry in
   `NOTES/takeaways-next-iteration.md`.

To re-render after edits:
`quarto render content/material/slides/DevEcon26_L09_Technology.qmd`.
To refresh the data: `Rscript content/material/slides/data/L09-data.R`
(downloads about 450 MB once; set `ATLAS_RAW_DIR` to reuse a copy).
