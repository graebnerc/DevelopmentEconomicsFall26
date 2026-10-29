# Session 8 slide review — `content/material/slides/DevEcon26_L08_GlobalPolEcon.qmd`

Converted 22 Oct 2026. **The deck exists and renders.** This is the *first*
pass: a faithful conversion of `_keynote/DevEcon26_L08_GlobalPolEcon.key` /
`DevEcon26_L08_GlobalPolEcon.pdf`. **No wording has been changed**, typos
included. What is new are the builds and animations (section N). Everything
else below is a suggestion, and none of it is applied yet.

Where L05/L06 already settled a question, *How to implement* is pre-filled
`as L05: …` / `as L06: …` in italics. Rows that repeat a row of
`L07-slide-review.md` say `as L07 …` and are empty, because L07 has not been
answered yet. The shorthand is the same as for L07: `yes` / `no` / `cut` /
`script` / free text / a question. Sections N and B are keyed to the **slide
number** in the bottom-right corner, which matches the PDF page numbers one
to one (25 slides).

---

## 0. What was done

- **`content/material/slides/DevEcon26_L08_GlobalPolEcon.qmd`** is the new
  reveal deck, 25 slides as in the PDF.
- **`euf-slides.scss`**: the "added for L07/L08" block has these L08 classes:
  - `.divquote`: a quote on a divider
  - `.strikeable` / `.strike`: text that is struck through on a click
  - `.fbox.pale`, `.colboxes`, `.contra`: the colonialism boxes
  - `.roadmap`: the roadmap
  - `.wst` with `.wbox`, `.wlist`, `.wlab`: World Systems
  - `.ue` with `.unode`, `.ubox`, `.ulab`: unequal exchange
  - `.facegrid`: the CEPAL/Prebisch/Frank/Furtado grid
  - `.dim3`: the three analytical dimensions
  - `.contrib`: the contribution → critique rows
- **`content/material/slides/assets/`** has 9 new images from the Keynote
  package:
  - `cartoon-octopus.jpg`: the black-and-white version shown on slide 2
  - `portrait-marx.jpg`, `portrait-senghaas.jpg`, `portrait-prebisch.jpg`,
    `portrait-frank.jpg`, `portrait-furtado.jpg`: square and greyscale (L05
    G6). Senghaas was in colour and Prebisch in sepia. **Senghaas is only
    186 px** in the Keynote file
  - `book-chang-kicking-ladder.jpg` and `logo-cepal.jpg`
  - `chart-hallam-commodity-prices.png`: the Hallam chart, as the raster
    image from Keynote
- **Diagrams rebuilt natively, same words:** the roadmap (4), the colonialism
  boxes and the three-column box (5–6), both World Systems diagrams with all
  flows and labels (7–8) and the shrunk version (9), both unequal-exchange
  diagrams (12–13), the three tables (14, 20, 21), the three strategies (15),
  the three dimensions (23), the Prebisch–Singer bottom row (24), and the
  contribution rows (25).
- **The Hallam (2018) link** is kept: the PDF carries the FAO URL, and the
  caption under the chart links to it.
- **Nothing on the website has changed.** `s_08_Dependency.qmd` still says
  `<!-- slides: pending -->`. That page has no closing `<!-- /slides -->`
  marker yet, which `PublishSlides.command` adds itself the first time.
- **Checked:** renders without warnings. Every slide was screenshotted at
  1600×900 with all builds shown; intermediate states were spot checked on
  5, 7, 12 and 13. Nothing overflows.

## 0. My own comments

## Round 1 (23 Oct): your L07 comment on inline HTML, applied here too

All bullet lists, boxes and the four tables are Quarto markdown again
(slides 5, 6, 10, 11–14, 17, 20, 21). Raw HTML is left only for the
diagrams: the roadmap (4), World Systems (7–9) and unequal exchange (12–13).
Builds are unchanged, using the same helpers as L07 (`.rowbuild`,
`.cue1`/`.oncue1`). For auto-animate, list items are now matched by their
text, so the `data-id`s on them are gone. Fixed by the way: on 14 the two
bullets would have come *after* the table, because they had no fragment
index and the table did. Side effect: in markdown, Pandoc sets curly quotes,
so B3 (slide 5) and B16 (slide 21) are already fixed.


## N. Builds and animations added

Beyond the item-by-item lists of `incremental: true`. Write `no` to get the
plain build back, or describe the one you want.

| # | Slide | Build | Why | How to implement |
|---|---|---|---|---|
| N1 | **2** Imperialism as the starting point | The two bullets (Marx beside them on entry); then the cartoon; then the Senghaas quote with his portrait | Picture first, then the claim it illustrates | |
| N2 | **4** Roadmap | The three mechanisms with their arrows, **in the order the lecture takes them**: colonialism, World Systems, unequal exchange. The common theme comes last | The PDF shows them all at once. Order of the lecture, then the point they share | |
| N3 | **5** Colonialism and primitive accumulation | The claim; "Not a separate process…"; the old phrase appears, **a line draws through it**, then "→ ‘Europe developed BY colonizing’"; the two boxes one by one; the arrow; the three columns one by one (11 clicks) | The strikethrough becomes an event instead of a typographic detail | |
| N4 | **6** Same title | **Auto-animate:** bullets and boxes stay in place; the columns fade out and the Marx quote comes in on a click, then the two bullets | Continuity: same argument, next step | |
| N5 | **7** World Systems Theory | Core, Semi-Periphery, Periphery one by one; then the flows **pair by pair** (core ↔ semi-periphery, core ↔ periphery, semi-periphery ↔ periphery). Each set of arrows draws itself, and its labels follow. Then the three surplus-value arcs (7 clicks) | The PDF slide is dense: 12 arrows, 15 labels. Built pair by pair, each relation can be explained before the next appears | |
| N6 | **8** Same title | **Auto-animate:** the three boxes stay; the detailed flows fade out. Click 1: the three "Goods & Services" arcs draw; click 2: the three "Surplus value" arcs | Reduces 7 to the two directions that matter | |
| N7 | **9** Same title | **Auto-animate:** the three boxes shrink into small labels at the top; then the bullets | Same system, now the argument about it | |
| N8 | **10** Key difference to GSI | The book cover appears with the "Kicking away the ladder" bullet | | |
| N9 | **11 → 12** Unequal exchange | **Auto-animate:** the Marxist bullet and "Different views…" move up, Mercantilism and (Neo)Classical drop out. On 12: Core with its wage box; Periphery with its wage box; the machine arc draws, its label follows; the coffee arc; finally the red net-transfer arrow draws from periphery to core (6 clicks) | The transfer is the result of the two flows, so it comes last | |
| N10 | **13** Same title | **Auto-animate:** the two small wage boxes grow into Amin's tall production profiles; Core and Periphery stay. Then machine, coffee, net transfer as on 12 | The morph shows exactly what Amin adds to Emmanuel | |
| N11 | **14** Emmanuel vs. Amin table | Row by row: label with Emmanuel's cell, then Amin's cell; "Other variants" last (11 clicks) | As the L05 paradigms table. Alternative: whole rows | |
| N12 | **15** Practical implication | The bullets; then the three strategies one by one | | |
| N13 | **17** From Europe to Latin America | CEPAL and Prebisch arrive with "Origin"; Frank and Furtado with "Focus: Global South" | The faces arrive with the part of the story they belong to. Say if you want them on entry, or one per click | |
| N14 | **20, 21** Summary tables | Row by row: label with the NIE cell, then the Marxist cell; on 20 the arrow line last, on 21 the bullets | As N11 | |
| N15 | **23** Key analytical dimensions | The three dimensions one by one, then the lock-in bar | | |
| N16 | **24** Prebisch–Singer | Definition and chart; Periphery column; Core column; 1950; 2000; arrow with "Growing effort for same import" | | |
| N17 | **25** Contemporary relevance | Each contribution box, then its arrow and critique; then the closing bullets | | |

## A. Things I changed while converting (for your confirmation)

| # | What | Why | How to implement |
|---|---|---|---|
| A1 | Title slide as in L05/L06/L07 | Same as L05 A2 | *as L05: yes* |
| A2 | Dividers: **01** "Dependency Theory", **02** "Summary and conclusion", **A** "Appendix". The first half (2–15) has no divider in Keynote. See G2 | House style | *as L05: yes* |
| A3 | `{.dense}` on 5, 6, 9, 10, 15, 17, 18, 21, 24, 25 | Bullet count at house type size | *as L05: yes; remove `.dense` wherever a slide is split or text moves to the script* |
| A4 | Portraits square and greyscale | House style | *as L05 G6: yes* |
| A5 | **One Marx portrait** for slides 2 and 6. Slide 6 had a different photo (Marx seated, full figure), which does not crop to a square | Uniform portraits | |
| A6 | The quotes on 2 and 6 were set in a serif face in Keynote. They are now the house quote style (sans, oversized mark), as in L06 | House style | *as L06: yes* |
| A7 | The two-line title "World Systems Theory / Capitalism as a global system" (7–9) is now a title with a subtitle, like every other slide | House style | |
| A8 | The Dos Santos quote stays on the "Dependency Theory" divider, in white under the title | As in Keynote | |

## G. Global suggestions

| # | Topic | Proposed | How to implement |
|---|---|---|---|
| G1 | **Learning objective 3 is not delivered.** "Compare Marxist perspectives with OIE, NIE and growth models", but both summary tables (20, 21) compare Marxism with NIE only | Either narrow the objective ("…with NIE"), or add a short comparison: growth models (session 4) and OIE (session 5) appear as an extra column or as a script note on 20 | |
| G2 | **Structure.** The first half has no dividers, but the roadmap (4) already names its three parts | Use the roadmap as a progress marker on 5–14: the three mechanisms as small labels in the corner, the current one highlighted. You liked this for the critique slides in L06 (B13, `.critbar`). Alternative: three numbered dividers, which would shift all slide numbers | |
| G3 | **Appendix (22–25).** Is it shown in class? Prebisch–Singer is named on 14 ("Other variants") and is a standard exam topic | Either present 24 in the main part (after 14), or keep the appendix and say on 14 "→ Appendix" | |
| G4 | **Citations / References slide.** Existing keys: `marx1976`, `harvey2003`, `frank1966`, `wallerstein1974`, `kvangraven2020`. **New entries needed:** Senghaas (1974), Dos Santos (1970, *AER* 60(2)), Chang (2002, *Kicking Away the Ladder*), Emmanuel (1972), Amin (1976), Hallam (2018), Prebisch (1950), Singer (1950) | Convert to `[-@key]`, add the entries, add a References slide | *as L05/L06: yes* |
| G5 | **Image credits.** None. The cartoon is probably "The Devilfish in Egyptian Waters" (*Puck*, 1882), public domain, but that needs checking. The portraits, the cover and the CEPAL logo: unknown | Look up the sources and add credit lines | *as L05: look up the sources, add credit lines, report the ones I cannot find, replace nothing silently* |
| G6 | **Typos kept verbatim** (rows tagged *typo*), plus number and currency formats: "20\$ / hour", "\$ 2000", "\$1,000" and "\$2 vs \$20" all appear | One style: "\$20/hour", "\$2,000" | *as L05: yes* |
| G7 | **"Before next week" slide** missing | The readings (Frank 1966, Wallerstein 1974, Kvangraven 2020), Exercise 2 on the website, and a pointer to session 9 | *as L05 G10 / L06 G8: yes* |
| G8 | **Exercise II (18)**: plain slide, no time given | As L07 G9: a task box, the link to `s_08_Exercise2.html`, a timer. **How many minutes?** | |
| G9 | **Spelling variety** mixes as in L07: "modernisation" (17), "industrialization" (5), "Centers" (2) | Follow your L07 G5 decision | *as L07 G5* |
| G10 | **Builds.** `incremental: true` stays. The longest builds are 5 (11 clicks), 14 (11), 20 (11) and 21 (12) | See section N | *as L05: yes* |

## B. Slide by slide

| # | Slide | Tag | Now | Proposed | How to implement |
|---|---|---|---|---|---|
| B1 | **2** Imperialism as the starting point | check | "…are **moderated** via the international system…", "economic Centers"; Senghaas (1974, p. 18) | If this is your translation of the German original, "vermittelt" is "**mediated**", not "moderated". Lower-case "centers". Mark it "(own translation)" if it is one. The cartoon has no caption | |
| B2 | **3** Learning objectives | check | "OIE, NIE and growth models" | See G1 | |
| B3 | **5** Colonialism and primitive accumulation | typo | Opening quote marks are straight, closing ones curly; "Falling rate of profits"; "British Railway in India" | Curly quotes throughout; "Falling rate of profit"; "British railways in India" | |
| B4 | **6** Same title | emphasis | The quote illustrates the **first** box (external wealth injection), but that box stays pale and the second stays dark | Swap the emphasis on 6: first box dark, second pale. With auto-animate the colours fade over. The Marx quote matches *Capital* I, ch. 31 (Penguin, p. 918) as far as I can tell; please confirm the page | |
| B5 | **7** World Systems Theory | ok | Very dense in the PDF | Now built pair by pair (N5). The flows are a convention of the diagram, not of Wallerstein; a source line "after Wallerstein [-@wallerstein1974]" would help | |
| B6 | **9** Same title | source | "Articulation of modes" | Concept from the French structuralist debate (Rey; Wolpe 1980); optional citation | |
| B7 | **10** Key difference to GSI | source | "Kicking away the ladder" with the cover | Cite Chang [-@chang2002] (new key, G4) | |
| B8 | **12** Unequal exchange (Emmanuel) | typo + script | "**Emmanual**" (11 has "Emmanuel"); "One machine **a** \$ 2000"; "20\$ / hour" | "Emmanuel"; "One machine at \$2,000"; "\$20/hour". The step students miss is the coffee price (\$200 per ton, hence 10 tons). It is on the website callout but not on the slide: `script`, or add "(\$200/t)" to the coffee label. Arithmetic checked: 10 × 100 h = 1,000 h, net 900 h | |
| B9 | **13** Unequal exchange (Amin) | ok | — | Arithmetic checked: machine 50 h × \$20 = \$1,000 cost, \$2,000 price → \$1,000 rent; coffee 200 h × \$2 = \$400/t → 5 t = 1,000 h; net 950 h. Consistent with 14 and the website | |
| B10 | **14** Emmanuel vs. Amin | link | "Other variants: Prebisch-Singer, …" | Link "Prebisch-Singer" to slide 24 (see G3) | |
| B11 | **15** The practical implication | wording | "Pragmatic reform (**ECLA**)"; slide 17 says "**CEPAL**"; "See next topic" | One acronym for both slides ("ECLA/CEPAL" once, then one of them). "See next topic" is ambiguous: dependency theory on 16, or session 9? | |
| B12 | **16** Dependency Theory (divider) | check | "…conditioned by the development and expansion of another.” Dos Santos (1970, p. 231) | The sentence in Dos Santos ends "…of **another economy to which the former is subjected**." The cut changes the grammar ("another" what?). Proposed: complete it, or end at "another [economy] …" with an ellipsis | |
| B13 | **17** From Europe to Latin America | typo + check | "Raul Prebisch"; "crises in the **1920s**, dependence on **colonial states**"; "‘catch-up’" | "Raúl Prebisch". The formative crisis was the Great Depression of the **1930s** (collapse of commodity prices). The Latin American states had been independent since the 1810s–20s, so "dependence on the industrial centres (Britain, later the US)". "catch up" as a verb | |
| B14 | **18** Exercise II | link | "follow instructions from webpage"; "Stay in your groups" | Link to `s_08_Exercise2.html`. "Stay in your groups" assumes the Exercise 1 groups from session 7; fine if that is the plan. Timer: G8 | |
| B15 | **20** Summary and conclusion | wording | Column "Mainstream (NIE)", row "Development is… Universal stages all can follow" | "Universal stages" is modernisation theory (Rostow) more than NIE. Header "Mainstream (modernisation, NIE)" would be more precise | |
| B16 | **21** What's at stake | typo | "backward" in straight quotes | Curly quotes | |
| B17 | **24** Prebisch–Singer hypothesis | wording + source | "**Small** ToT: export more to import same amount"; "1950: 100 t of coffee ~ 10 tractors", "2000: … ~ 5 tractors" without source | "**Falling** ToT: …": the level does not matter, the trend does. The tractor figures need a source, or the label "(stylised)". Cite Prebisch (1950) and Singer (1950) (G4) | |
| B18 | **25** Contemporary relevance | wording | "Development in LA" | "Latin America" written out | |

## C. Open issues — decisions I could not make

| # | Issue | Options | Your decision |
|---|---|---|---|
| OI-1 | Website link | As L05: publish after the lecture with `PublishSlides.command`, entering `08`. The script prefers the HTML deck over the old PDF, but the HTML is gitignored, so render it first | *as L05: (a), after the lecture* |
| OI-2 | Old PDF `DevEcon26_L08_GlobalPolEcon.pdf` | Delete once final, or keep | *as L05: you delete it yourself* |
| OI-3 | The Keynote package holds **five images that are on no slide**: a portrait of Rosa Luxemburg, a second Marx photo, a commemorative party-congress poster, a colour version of the octopus cartoon, and a "Wallerstein's World System Theory Model" graphic. They probably come from deleted slides | Ignore, or tell me where they belong | |
| OI-4 | Script file | Create `DevEcon26_L08_Script.md` once rows are marked `script` | *as L05/L06: yes, in the same shape as `DevEcon26_L06_Script.md`* |

## D. Before it goes live

- B12 (truncated Dos Santos quote), B13 (1920s, colonial states) and the typos
  are the visible problems.
- Re-render:
  `quarto render content/material/slides/DevEcon26_L08_GlobalPolEcon.qmd`.
- Overflow was checked by screenshotting every slide at 1600×900 with all
  fragments shown. Nothing overflows at present.
