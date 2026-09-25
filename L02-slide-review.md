# Session 2 slide review — `content/material/slides/DevEcon26_L02_Measuring.qmd`

Reviewed 18 Sep 2026. **Nothing has been applied to the deck.**

Fill in the **How to implement** column and hand this file back. Suggested shorthand:

| You write | I do |
|---|---|
| `yes` | apply the "Instead" text as written |
| `no` | skip it, leave the line alone |
| `cut` | delete the element entirely |
| free text | apply your wording instead of mine |
| a question | I answer it and leave the line alone |

Line numbers refer to the file as of this review and will drift as you edit — the "Now" text is the reliable anchor.

---

## A. Substantive fixes

These change what a slide says, not just its length. Detail for A1–A4 is below the table.

| # | Loc | Issue | Proposed | How to implement |
|---|---|---|---|---|
| A1 | L70–85 | Recap lists material output / capabilities / structural transformation, but session 1 covered **modernisation, Marxism, dependency**. Capabilities = session 3, structural transformation = session 9. | Replace the three bullets — see A1 below | yes|
| A2 | L145 | "does not imply **realism**" — the columns below argue against *relativism*, not for realism. Also "theory-la**dd**enness" (same typo L231). | `Theory-ladenness ≠ relativism` | yes: i meant relativism|
| A3 | after L432 | The A/B example shows GDP *can* hide a distribution; the IFSO post shows it *does*, and names the mechanism. | New slide — see A3 below | |
| A4 | L128, L462 | `@hanson1958` and `@methodhubwdi` are **not in `references.bib`**. The rendered deck prints the literal `hanson1958?` and its reference list contains only Sen 2000. | Add both entries — see A4 below | |
| A5 | L579 | `@sen1990` already resolves to the Griffin & Knight chapter, pp. 41–58. **No `.bib` change needed.** But the slide says "Anarty Sen". | `Amartya Sen` | yes|
| A6 | L122 | "data *collection* always presuppose**d**" | presuppose**s** | yes|
| A7 | L209 | "This does not mean **its** a bad index"; "intransparently" | **it's**; "opaquely" | yes|
| A8 | L335 | "Ethiopia last on income, **first on emissions**" is ambiguous — your code ranks `CO2pc` ascending, so it means lowest. | "**lowest** emissions" | yes|
| A9 | L591–598 | Closing comment lists "An average cannot see a distribution" as a safe cut. With A3 attached it is no longer expendable. | Update the comment | yes|
| A10 | L24 + most slides | Nearly every `.dek` is the sentence you would say out loud, so students read instead of listen, and `incremental: true` then feels slow. | Drop the dek entirely where bullets stand alone (Hanson slide, four-points grid, five-families table, trap list) — a slide without a dek gets the blue dash rule instead, which marks it as self-explanatory | yes|
| A11 | L56–58 vs L462 | Header comment and `s_02_Measuring.qmd` point at the *Measuring Development* track; `@methodhubwdi` points at *Accessing Development Data in R*. The lab needs the latter. | Name the R resource on the session page too? | The Accessing Development Data is part of that track, and it is only relevant for those who use R|

### A1 — recap bullets

Now:

```
- Development as **material output** — more goods, more income

- Development as **expanded capabilities** — what people are actually able to do
  [@sen2000]

- Development as **structural transformation** — what an economy can produce
```

Instead (each theory gets the measurement question it implies, so the recap hands off to today):

```
- **Modernisation** — stages, catch-up *possible* → measure the *level* and its *change*

- **Marxism** — accumulation, exploitation → measure *surplus distribution*

- **Dependency** — core and periphery → measure the *position*
```

Session 1's own outlook slide already ends on "the choice of indicators depends on your theoretical vantage point — you'll never be neutral, but you can be explicit and self-reflexive", which is the natural bridge into section 02.

**How to implement:** as suggested above

### A3 — the plutocratic average

Source: Jonas Schulte, *Das Bruttoinlandsprodukt: Ein Spiegelbild der Reichen*, IFSO Blog, 17 Aug 2023.
Germany 1991–2021, real disposable income growth: plutocratic mean ≈ **+0.7 %** p.a., democratic mean ≈ **+0.25 %** p.a., bottom quarter ≈ **−0.2 %** p.a. The plutocratic/democratic gap widened from ~**4,000 €** (20 %) in the early 1990s to over **8,000 €** (30 %) since.

```markdown
## GDP per capita is a plutocratic average

- **Plutocratic** mean: total income / heads -- the usual GDP per capita

- **Democratic** mean: one person, one vote -- tracks the typical household

- Germany 1991-2021: **+0.7 %** p.a. plutocratic, **+0.25 %** democratic,
  **-0.2 %** for the bottom quarter

::: {.arrow .fragment}
"The economy grew" can be true while most people got poorer.
:::

::: {.source}
Schulte, J. [-@schulte2023]
:::
```

**How to implement:** as suggested above

### A4 — missing bibliography entries

```bibtex
@incollection{methodhubwdi,
  title     = {Accessing {{Development Data}} in {{R}}},
  booktitle = {Method and {{Inquiry}}},
  author    = {Gräbner-Radkowitsch, Claudius},
  editor    = {Gräbner-Radkowitsch, Claudius},
  year      = 2026,
  month     = sep,
  day       = 16,
  url       = {https://euf-methodology-hub.netlify.app/resources/accessing-development-data-in-r},
  urldate   = {2026-09-18},
  langid    = {english}
}

@book{hanson1958,
  title     = {Patterns of {{Discovery}}: {{An Inquiry}} into the {{Conceptual Foundations}} of {{Science}}},
  author    = {Hanson, Norwood Russell},
  year      = 1958,
  publisher = {Cambridge University Press},
  address   = {Cambridge},
  langid    = {english}
}

@misc{schulte2023,
  title        = {Das {{Bruttoinlandsprodukt}}: {{Ein Spiegelbild}} der {{Reichen}}},
  author       = {Schulte, Jonas},
  year         = 2023,
  month        = aug,
  day          = 17,
  howpublished = {IFSO Blog},
  url          = {https://www.ifsoblog.de/das-bruttoinlandsprodukt-ein-spiegelbild-der-reichen},
  langid       = {german}
}
```

The Hanson entry is written from the standard reference, not from anything in this repo — check it against your own copy. `schulte2023` is only needed if you take A3.

**How to implement:** as suggested above

---

## B. Conciseness

Tags: **trim** = shorten in place · **telegraph** = drop to a phrase · **merge** = two elements into one · **cut** = remove · **new** = add.#

**Note:** As suggested, remove the .dek phrases. Integrate then into a summery script, which replaces the speaker notes (check if available or whether there already is a file containing these notes; if not, create a new one in which you collect the decorators); thus,  all rows with dek that are left empty should be handled accordingly 

### 01 — Where we are

| # | Loc | Tag | Now | Instead | How to implement |
|---|---|---|---|---|---|
| B1 | L73 `.dek` | telegraph | The different views are not a failure of comprehension -- it is the actual state of the field. | Not confusion — the actual state of the field. | |
| B2 | L84 `.arrow` | telegraph | Today: how to operationalize the concept, and how the choice assumes a stance in the more foundational debate. | Today: every indicator takes a side in that debate. | Today: every practical operationalisation takes a side in this debate|
| B3 | L90 `.dek` | trim | Goal: learn to choose the right indicator _for your task_, defend the choice, be aware of the implications. | Choose one _for your task_ — and defend the choice. | Insert "Choose one _for your task_ — and defend the choice." as the third bullet, shift the third to fourth position|
| B4 | L94–98 | telegraph | • Why **no measurement is neutral** — and where exactly the theory gets in<br>• What the **main indicator families** are good for, and what each one hides<br>• How to **find and download** development data yourself | • Where **theory enters** the measurement<br>• What each **indicator family** shows — and hides<br>• How to **get the data** yourself<br><br>*(three parallel noun phrases; right now each line has a different shape)* | yes|
| B5 | L102 `.keybox` | trim | Second half of today: you do the last one, with the countries of your choice. | Second half: the third one, your countries. | Second half: choose your countries, questions and indicators yourself!|

### 02 — Measurement is a choice

| # | Loc | Tag | Now | Instead | How to implement |
|---|---|---|---|---|---|
| B6 | L114 `.dek` | trim | The tidy version of empirical work: theory enters only once the data are in. | The tidy view on empirics: theory enters only after the data. | Shift to first bulled|
| B7 | L117–119 | trim | • Disagreements are about **interpretation**<br>• Disagreements can be settled by **going back to the data** | • The promise: disagreement is about **interpretation**<br>• The universal remedy: **go back to the data**<br><br>*(as written these read as your claims, not as the doctrine the next line demolishes)* | yes|
| B8 | L122 `.arrow` | trim | But: data _collection_ always presupposed some theoretical commitments. | But **collecting** data already presupposes theory. *(also fixes A6)* | yes; all these arrows and fonts should be a bit bigger than normal bullet text (do this everywhere)|
| B9 | L128 `.dek` | telegraph | The foundational concept by Norwood Russell Hanson [-@hanson1958] | Norwood Russell Hanson [-@hanson1958] | remove the dek; add new first bullet: "Claim original due to Norwood Russell Hanson [-@hanson1958]  |
| B10 | L137–139 `.keybox` | telegraph | The data cannot settle which conception is right — you need one *before* you can produce the data. | No data without a theoretical stance — so data cannot pick one. | Keep the original|
| B11 | L166–170 | merge | • There is **no neutral vantage point**<br>• So the choice is a **substantive claim**<br>• Which therefore has to be **argued for** | • There is **no neutral vantage point**<br>• So the choice is a **claim to be argued**<br><br>*(three instalments of one thought; two balances the left column better)* | yes|
| B12 | L177 `.dek` | telegraph | Be careful about choices made on each level - they often remain implicit! | Four choices — usually made implicitly. | |
| B13 | L184, 190, 196 `.cap` | telegraph | • The word. "Development", "wellbeing", "sustainability".<br>• Which account of it? Output, capabilities, structural change?<br>• Which observable proxy stands in for each dimension? | • "Development"? "Wellbeing"? "Sustainability"?<br>• Output? Capabilities? Structural change?<br>• Which proxy for which dimension?<br><br>*(box 4 is already right — match it)* | yes|
| B14 | L209 `.dek` | telegraph | This does not mean its a bad index -- but it is often presented intransparently | Not a bad index — an opaquely presented one. *(also fixes A7)* | |
| B15 | L214–218 | trim | • **Why three?** Health, education and income have data for nearly every country. Political freedom and environmental quality do not<br>• **Aggregation:** a *geometric* mean since 2010 — so high income cannot fully compensate for dying young | • **Why three?** Data exist for nearly every country — unlike freedom or environment<br>• **Aggregation:** geometric mean since 2010 — income cannot buy off dying young | |
| B16 | L220–226 | merge | ▸ A data-availability constraint became a statement about what development *is*.<br>▸ Pragmatism is nothing bad, hiding it is | ▸ A data constraint became a definition — pragmatism is fine, hiding it is not.<br><br>*(two consecutive `.arrow` blocks blunt the device; you can only conclude once)* | |
| B17 | L231 `.dek` | telegraph | Whether theory-laddenness has hard implications can be checked from a meta-perspective | Does the choice actually change anything? This can be checked! | use as a first bullet; show table after a click|
| B18 | L319 `.dek` | telegraph | Rank correlations. 1 would mean two conceptions order the world identically. | Rank correlations: 1 = identical ordering. | |
| B19 | L331–336 | trim | • Output and health broadly agree — **but Costa Rica outlives the United States on a third of its income**<br>• Output and sustainability are **strongly negative**: Ethiopia last on income, first on emissions; Qatar the exact reverse | • Output ≈ health — **but Costa Rica outlives the US on a third of the income**<br>• Output vs. sustainability **strongly negative** — Ethiopia last on income, **lowest** emissions; Qatar the reverse<br><br>*(middle bullet "essentially unrelated" is the model — leave it)* | yes|
| B20 | L339 `.arrow` | trim | Under a sustainability conception, the conventional ranking is close to inverted. | Under sustainability, the ranking nearly inverts. | yes|
| B21 | L345 `.dek` | trim | One level deeper: decisions made inside the indicator, by the agency that built it. | One level deeper: choices inside the indicator itself. | |
| B22 | L350–354 | telegraph | • Not because India is equal: India's figure is built from a **consumption** survey, most rich countries' from **income** data<br>• Rich households save a large share of income, so consumption always looks more equal | • India: **consumption** survey. Norway: **income** data<br>• The rich save $\rightarrow$ consumption always looks more equal<br><br>*(naming Norway again closes the loop bullet 1 opens)* | yes|
| B23 | L356–358 `.keybox` | telegraph | Two numbers in the same column of the same dataset, and not comparable. Read the source documentation. | Same column, same dataset, not comparable.<br><br>*("read the documentation" is what you say, not what the slide prints)* | |

### 03 — What is on the shelf

| # | Loc | Tag | Now | Instead | How to implement |
|---|---|---|---|---|---|
| B24 | L370 `.dek` | trim | Do not memorise this. The reading is the reference; here we only fix what each is *for*. | Do not memorise — the reading is the reference.<br><br>*(the table below it is the most concise slide in the deck — the model for everything else here)* | Handle the dek as described in the comment; the font size of the table should become larger (as normal bullet size)|
| B25 | L391–396 | trim | • **Ireland, Luxembourg** — profits booked domestically, then repatriated. Irish GDP is so distorted that Ireland publishes a corrected GNI\*<br>• **Qatar** — income flows out to a large foreign workforce<br>• **Philippines** — remittances flow in, so GNI exceeds GDP | • **Ireland, Luxembourg** — profits booked in, then repatriated ( Ireland publishes a corrected GNI)<br>• **Qatar** — income flows out to migrant workers<br>• **Philippines** — remittances flow in; GNI > GDP | yes|
| B26 | L398 `.keybox` | telegraph | Interchangeable for most countries -- but not all. Always check! | Mostly interchangeable. Not always. Check. | Keep the original.|
| B27 | L404 `.dek` | trim | The oldest objection to GDP per capita, and still the most damaging. | The oldest objection — and still the sharpest. | remove entirely|
| B28 | L414, 424 | telegraph | • Ten people, each earning 100 EUR.<br>• One person earning 991 EUR, nine earning 1 EUR. | • 10 people × 100 EUR<br>• 1 person × 991 EUR, 9 × 1 EUR<br><br>*(numerals so the eye lands on the arithmetic; the **GDP = 1,000 EUR** lines are already right)* | yes|
| B29 | L430 `.arrow` | trim | GDP cannot tell these apart -- and was never built to do so! | GDP cannot tell them apart — it was never built to. | yes|
| B30 | after L432 | new | — | The plutocratic-average slide — see A3 | yes|
| B31 | L436, 456, 462 | trim | • Three sources cover almost everything you need!<br>• `ourworldindata.org` — tidied, documented, every chart downloadable as CSV.<br>• The `WDI` package queries the World Bank directly. Worth investing some time: @methodhubwdi | • Three sources cover almost everything.<br>• `ourworldindata.org` — tidied, documented, every chart as CSV.<br>• `WDI` queries the World Bank directly → @methodhubwdi | yes; also keep the dek here|

### 04 — Your turn

| # | Loc | Tag | Now | Instead | How to implement |
|---|---|---|---|---|---|
| B32 | L474 `.dek` | trim | Same logic as the twelve-country demonstration — but your countries, your indicators, your ranking. | The twelve-country demo — with your countries. | |
| B33 | L480–486 `.taskbox` | telegraph | In groups of three, pick **three countries** you find interesting.<br>Collect **four indicators** for them, from **at least two different sources**.<br>Rank your countries under each indicator, and write the four rankings down.<br>Then answer: **did the order change, and which choice changed it most?** | 1. Groups of three — pick **3 countries**<br>2. Collect **4 indicators**, from **≥ 2 sources**<br>3. Rank the countries under each<br>4. **Did the order change? Which choice changed it most?**<br><br>*(this is the slide students copy — numbered steps buy more than the words they save)* | yes|
| B34 | L492 `.dek` | trim | No R needed. If you have it working, there is a faster route at the bottom. | No R needed — but it offers a faster route. | yes|
| B35 | L505–506 | trim | • Read the values off the chart, or download the CSV<br>• Build a visualization with the tool of your choice | • Read off the chart, or download the CSV<br>• Visualise with the tool of your choice | yes|
| B36 | L531 `.dek` | trim | Everybody hits these. Noticing them is a crucial skill. | Everybody hits these. Noticing them is the skill. | |
| B37 | L535–539 | telegraph | • **The year is missing.** Survey-based indicators are not annual — say which year you used, or average a few<br>• **"Countries" that are not countries.** World Bank lists include "Sub-Saharan Africa" and "Low income". Do not rank those if not explicitly desired. | • **Missing year.** Surveys are not annual — state the year, or average<br>• **Not countries.** "Sub-Saharan Africa", "Low income" — drop them unless you mean them<br><br>*(trap 3 is already at the right pitch — match it)* | yes|
| B38 | L544 `.arrow` | trim | Write down every such decision. That list belongs in your methods section! | Write each decision down — that belongs into your methods section. | yes|

### 05 — What we learned

| # | Loc | Tag | Now | Instead | How to implement |
|---|---|---|---|---|---|
| B39 | L557–566 | telegraph | • **There is no neutral measurement.** Theory enters at the concept, the conception, the indicator and the aggregation rule<br>• **The choice is a claim,** so it belongs in your argument — not in a footnote<br>• **Different conceptions rank the world differently.** Sometimes, as with output and sustainability, almost inversely<br>• **Check robustness.** If your finding survives a second reasonable indicator, say so. If it flips, that is the more interesting result | • **No neutral measurement** — concept, conception, indicator, aggregation<br>• **The choice is a claim** — put it in the argument accrodingly <br>• **Conceptions rank differently** — output vs. sustainability almost inversely<br>• **Check robustness** — if it flips, that is a finding<br><br>*(densest slide in the deck and the one students photograph; the elaboration is what you say while they look)* | yes|
| B40 | L572 `.dek` | telegraph | Session 3 takes the capability conception seriously, so arrive with it in mind. | Session 3 takes capabilities seriously. | |
| B41 | L576–579 | trim | • **Finish** today's group task and write **one page**: your three countries, four indicators, the rankings, and which choice mattered most<br>• **Read** Anarty Sen's _Development as Capability Expansion_ [@sen1990] | • **Write one page** — countries, indicators, rankings, and which choice mattered<br>• **Read** Amartya Sen's _Development as Capability Expansion_ [@sen1990] *(also fixes A5)* | yes|
| B42 | L581–584 `.keybox` | trim | Next: Human Development and the Capabilities Approach — where the HDI's "three dimensions" came from, and what got left out. | Next: where the HDI's three dimensions came from — and what was left out. | yes|

---

## Left alone deliberately

- **L131–135** — the three-step chain from "you need a number" to "you must already have decided what development is". Tightest passage in the deck.
- **L373–380** — the five-families table.
- **L387** — "GDP: where production happens. GNI: who receives the income."
- **L348** — "India's World Bank Gini is about **25** — lower than Norway's."
- **L382** — "Your research question picks the family — never the other way round."
- **L501–503** — the browser steps.
- **L202** — "How are components rescaled, weighted, combined?"
- All R chunks, the rank-shift figure, and the correlation table.
