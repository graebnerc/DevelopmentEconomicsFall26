# Session 7 slide review — `content/material/slides/DevEcon26_L07_Marxism.qmd`

Converted 22 Oct 2026. **The deck exists and renders.** This is the *first*
pass: a faithful conversion of `_keynote/DevEcon26_L07_Marxism.key` /
`DevEcon26_L07_Marxism.pdf`. **No wording has been changed**, typos included.
What is new are the builds and animations (section N). Everything else below
is a suggestion, and none of it is applied yet.

Where you already decided the same question for L05 or L06, the *How to
implement* cell is pre-filled `as L05: …` / `as L06: …` in italics. Overwrite
any of them if L07 should differ. Rows with an empty cell still need your
answer.

| You write | I do |
|---|---|
| `yes` | apply the "Proposed" text as written |
| `no` | skip it, leave the deck alone |
| `cut` | delete the element entirely |
| `script` | move it off the canvas into `DevEcon26_L07_Script.md` |
| free text | apply your wording instead of mine |
| a question | I answer it and leave the line alone |

Sections N and B are keyed to the **slide number** in the deck's bottom-right
corner, which matches the page numbers of the old PDF one to one (19 slides).

---

## 0. What was done

- **`content/material/slides/DevEcon26_L07_Marxism.qmd`** is the new reveal
  deck, 19 slides as in the PDF. Front matter, theme, title slide and
  divider style follow L05/L06.
- **`content/material/slides/euf-slides.scss`** has a new block at the end,
  "added for L07/L08". It is additive, so L02–L06 render unchanged. For L07:
  - `.fbox.solid`, `.fbox .fsub`, `.fbox.wide`: the filled navy concept
    labels and two-line boxes ("Forces of production / (Technology, …)",
    "Competitive capitalism / Marx – 19th century UK")
  - `.stages` with `.sbox`, `.slabel`, `.slabel-on`, `.sfat`: the sequence
    of modes of production on slides 6–7
  - `.rowbuild` / `.headlate`: pipe tables that build row by row
  - `.cue1`/`.oncue1` (and `2`): an element that appears together with a
    list item
- **`content/material/slides/assets/`** has 3 new images from the Keynote
  package:
  - `puzzle-mumbai.jpg`: the Mumbai skyline and informal settlement on slide
    2. **Only 318 × 159 px** in the Keynote file, shown at 575 px, so it looks
    soft (see B1)
  - `rana-plaza.jpg`: 275 × 183 px, also small
  - `portrait-lenin.jpg`: square and greyscale, as decided in L05 G6
  - The Korea pictures reuse the existing `puzzle-*` files
- **Diagrams rebuilt natively, same words:** the two component boxes and the
  feudalism/capitalism table (5), the crossed-out mainstream chain and the
  sequence of modes of production (6–7), the falling-profit chain (10), the
  two-stage box pair (15), the Marx/Lenin table (16), and the core/periphery
  boxes (17).
- **No placeholders were needed.**
- **Nothing on the website has changed.** `s_07_Marxism.qmd` still says
  `<!-- slides: pending -->`, and the old PDF is untouched.
- **Checked:** renders without warnings. Every slide was screenshotted at
  1600×900 with all builds shown, and intermediate build states were spot
  checked on slides 2, 6 and 7. Nothing overflows.
- **Found by the way:** `content/material/s_07_Script.qmd` is last year's
  session page ("Session 6: Marxist and Dependency Theories of
  Development"). Nothing links to it, but the `content/material/*.qmd`
  glob in `_quarto.yml` still renders it. Delete it, or keep it?

## 0. My own comments

- The development puzzle: 
- 

## Round 1 (23 Oct): your chat comments, applied

| Comment | Done |
|---|---|
| Inline HTML only where really needed | All lists, boxes and tables are Quarto markdown again (slides 2, 5, 7, 16). Raw HTML is left only for the stage diagram on 6–7, which needs absolute positions for the auto-animate. To build in the right order without fragment indices there are two new SCSS helpers: `.rowbuild` (a table row appears with its first cell, so the label arrives with it) and `.cue1`/`.oncue1` (an element appears together with a list item: "Marxism:" on 2, the blue arrow label on 7). The build orders are unchanged; I checked each one in the rendered deck |
| The boxes should be larger | "Forces of production" / "Relations of production" on 5 are larger (`.fbox.lg`). The table is set slightly smaller to keep the slide inside the frame |
| Changes in the mode of production: labels before the arrow | On 6, "Primitive Accumulation" and "Internal Contradictions" now appear at once on their click; the arrow starts drawing 0.3 s later, and the next stage box follows the arrow (`.delayed`, `.later`) |

## Round 2 (23 Oct): your table, applied

The deck now has **24 slides** (was 19): divider "01 Marxism 101", the split
mode-of-production slide, the quick check, "Before next week" and
References are new. Slide numbers in sections N and B below refer to the
**old** numbering. Renders without warnings; every slide screenshotted at
1600×900 with all builds shown, nothing overflows.

| Row | Done |
|---|---|
| N1–N10 (empty) | Builds kept as they were |
| G1, B2, B3 | Objective and outline reworded as proposed |
| G2 | (a) Divider "01 Marxism 101" before the mode of production; Lenin is 02, the summary 03. (b) "Quick check" slide (pairs, 2 min, timer) placed after the labor-theory digression, before the counteracting tendencies, not directly after 10: the digression explains slide 10, so the check closes the falling-rate block |
| G3, B6, B14, B15 | Citations as `[-@key]`, References slide at the end. Three new bib entries: `marx1981` (*Capital* III), `marini1973`, `harvey1982` |
| G4 | Lenin: **not** the 1920 Zhukov portrait (checked on Commons, different photo). Rana Plaza: **not** on Commons (the Savar photos there are different shots); likely a press photo. Mumbai, Korea: not found. All keep "source to be added" |
| G5 | Typos fixed; US spelling (labor, Centralization, Colonized, destabilize) |
| G6, B16 | "Before next week" slide |
| G7 | 5 → two slides "The mode of production": bullets + boxes, then the boxes slide to the top (auto-animate) above the table. 6 "Changes in the mode of production" (without the full stop); 7 "Two kinds of ‘development’"; 8 "Production and control of surplus"; 9 "Four contradictions destabilize capitalism"; 10 "Competition pushes the profit rate down". Redundant subheads dropped |
| G9, B12 | Task slide: instructions in a `.taskbox`, both links to `s_07_Exercise1.html`, 10-min timer |
| B4 | Row labels "Who owns? / Who works? / Who gets surplus?" under a "Relations of production:" group row, which arrives with its first sub-row (new SCSS rule in the `.rowbuild` block); "Lords extract" |
| B5 | Grey label under the cross, with the cross; explanation in `DevEcon26_L07_Script.md` |
| B7 | "$M, M'$: money capital, with $M' > M$"; quote cited as Marx (1976, p. 739). Page check: see the script |
| B8 | Source line "A teaching selection, not Marx’s own list…"; `TODO (review B8)` comment in the deck and a TODO in the script |
| B9 | "the **rate** of profit falls"; bullets on that slide shortened |
| B10, B11, B13 | As proposed; Marini cited for super-exploitation |
| B1 | Unchanged |
| A5, OI-4 | No answer, left as they were |

## Round 3 (23 Oct): the "four contradictions" slide, after the external review

| What | Done |
|---|---|
| Slide 11 | Now "Crisis tendencies, and how capital tries to escape them": overproduction and realization, credit and fictitious capital, falling rate of profit │ expansion, spatial fix. Source line with Marx (*Capital* I, III), Luxemburg, Lenin, Harvey (2001), Lapavitsas. B8 TODO removed |
| Slide 12 | Source line: contested tendency, Okishio (1961), Heinrich (2013), Kliman et al. (2013) |
| Outline, `s_07_Marxism.qmd` abstract | "four internal contradictions" replaced |
| Bib | New: `harvey2001`, `luxemburg1913` (German original), `lapavitsas2013`, `okishio1961`, `heinrich2013`, `kliman2013`. `harvey1982` from round 2 removed again (unused) |
| Script | Talking points for the rebuilt slide and the debate |

## Open checks (your to-do list, updated 23 Oct)

Done and removed: four-contradictions slide (B8), Okishio pages (85–99
confirmed), Luxemburg (German original is fine), Heinrich (no page numbers
online, entry stays as is), Lazonick (stays in the script only).

**Sources**

- [x] Marx quote "coercive laws of competition": is it p. 739 of your Penguin
      *Capital* I (ch. 24)? Alternatives: ch. 10 (~p. 381), ch. 12 (~p. 433)
          It appears only once in the search, in this context (can we use it; its p. 433):
      > The cheapening of the commodity, of course, causes only a  p. 159). ' Economies in the cost of production can only be economies in the quantity of labour employed in production ' (Sismondi, Etudes, Vol. I, p. 22). The Concept of Relative Surplus- Value 433  relative fall in the value of labour-power, a fall proportional to the extent to which that commodity enters into the reproduction of labour-power. Shirts, for instance, are a necessary means of subsistence, but are only one out of many. The total sum of the necessary means of subsistence, however, consists of various com modities, each the product of a distinct industry ; and the value of each of those commodities enters as a component part into the value of labour-power. The latter value decreases with the decrease ofthe labour-time necessary for its reproduction. The total decrease of necessary labour-time is equal to the sum of all the different re ductions in labour-time which have occurred in those various dis tinct branches of production. Here we treat this general result as if it were the direct result and the direct purpose in each individual case. When an individual capitalist cheapens shirts, for instance, by increasing the productivity oflabour, he by no means necessarily aims to reduce the value of labour-power and shorten necessary labour-time in proportion to this. But he contributes towards in creasing the general rate of surplus-value only in so far as he ultimately contributes to this result. 3 The general and necessary tendencies of capital must be distinguished from their forms of appearance. While it is not our intention here to consider the way in which the immanent laws of capitalist production manifest themselves in the external movement of the individual capitals, assert themselves as the coercive laws of competition, and therefore enter into the consciousness of the individual capitalist as the motives which drive him forward, this much is clear : a scientific analysis of com  petition is possible only if we can grasp the inner nature of capital, just as the apparent motions of the heavenly bodies are intelligible only to someone who is acquainted with their real motions, which are not perceptible to the senses. Nevertheless, for the under standing of the production of relative surplus-value, and merely on the basis of...
- [x] `marx1981` (*Capital* III, Penguin, transl. Fernbach): bib entry written
      from memory
          I have fixed the entry
- [x] `marini1973`: keep the Spanish original, or cite the 2022 Monthly Review Press translation?
      Cite both
- [x] Marini as the source for "super-exploitation" (counteracting tendencies)
    - [x] Yes!
- [x] Slide 11 source line: chapter references to *Capital* III (chs. 13–15,
      27, 29)
          Okay!

**Image credits (all still "source to be added")**

- [ ] Lenin portrait (not the 1920 Zhukov photo)
- [ ] Rana Plaza aerial: probably a press photo, so a licensing risk on a
      public deck. Swap for a Commons photo of the Savar collapse?
- [ ] Mumbai skyline
- [ ] Korea map, North Korea village, Seoul (as in L05/L06)

**Content I wrote**

- [x] Slide 11 "Crisis tendencies, and how capital tries to escape them":
      wording of the five items
- [x] Quick check (slide 14): wording and position after the labor-theory
      digression
- [x] "Before next week": the keybox line about session 8
- [x] Shortened bullets on "Competition pushes the profit rate down"
- [x] Exercise slide: the instructions now show at once, not bullet by bullet
- [ ] `DevEcon26_L07_Script.md`: read it through, especially "previous
      accumulation", the quick-check answers and the crisis-tendencies notes

**Builds (click through in the browser)**

- [x] The two "mode of production" slides: boxes slide up; "Relations of
      production:" appears with "Who owns?"
          On slide 7, they should start in the same position as they were in slide 6; 
- [x] "Changes in the mode of production": the grey "previous accumulation"
      label appears with the cross
          All good
- [x] Slide 11: "Escape routes" appears with "Expansion"
    - [x] Perfect

**Open decisions**

- [x] A5: the Harvey footnote is now a source line. OK? YES
- [x] OI-4: delete or keep last year's `content/material/s_07_Script.qmd` DELETE

**After the lecture**

- [ ] Render the deck, then run `PublishSlides.command` with `07`
- [ ] Delete the old `DevEcon26_L07_Marxism.pdf`

## Round 4 (25 Oct): your answers to the open checks, applied

| Item | Done |
|---|---|
| Marx quote | Cited as Marx (1976, p. 433). That page has the exact phrase ("assert themselves as the coercive laws of competition") |
| Marini | Both cited: Marini (1973; English: 2022). New bib entry `marini2022` (Monthly Review Press, ed. Latimer and Osorio, transl. Latimer) |
| Mode-of-production auto-animate | Fixed: the boxes now start where they were on the first slide. They had been moved twice, because reveal matched the boxes by `data-id` and their paragraph by its text. The `data-id`s are gone |
| OI-4 | `content/material/s_07_Script.qmd` deleted (and its stale `_site` copy); its mention in `CLAUDE.md` removed |
| A5, `marx1981` | Nothing to do |

## N. Builds and animations added

You asked for animations where they help the explanation. With
`incremental: true` every list already builds item by item, as in L05/L06.
The rows below are everything **beyond** that. Write `no` to get the plain
build back, or describe the build you want.

| # | Slide | Build | Why | How to implement |
|---|---|---|---|---|
| N1 | **2** Puzzle revisited | The pictures are visible on entry. Then the NIE question; "Marxism:" with its first question; the second and third questions; "Agreement"; "Key tension" (6 clicks) | The pictures are last week's puzzle. The text is the new reading of it, and it ends on the two boxes | |
| N2 | **5** Mode of production | The three bullets; then "Forces of production" and "Relations of production" one by one; then the table row by row: row label with the feudal cell, then the capitalist cell (13 clicks) | Same pattern as the L05 paradigms table, which you asked for there. If 13 clicks is too many: whole rows (6 clicks), or the feudal column first, then the capitalist one | |
| N3 | **6** Changes in the mode of production | The mainstream chain builds link by link (Gradual saving → Investment → Capital accumulation). On the 4th click the grey cross **draws itself** over it. Then Pre-Capitalism; then the first arrow draws itself, "Primitive Accumulation" and "Capitalism" follow; then the same for "Internal Contradictions" and "Post-Capitalism" (7 clicks) | In the PDF the cross is already there. As a build, the students see the familiar story first and then see it crossed out. That is Marx's own move in ch. 26, "so-called primitive accumulation" | |
| N4 | **7** Same title | **Auto-animate:** the sequence of modes slides up from slide 6 into its new place. Then the bullets; with the primitive-accumulation bullet, the "Primitive Accumulation" label turns bold blue; the "≠" box comes last | Continuity across the two slides, and it shows which arrow the bullet is about | |
| N5 | **8** Production of surplus | Inside its bullet, the circuit builds piece by piece: $M$, then $\rightarrow C$, then $\rightarrow M'$ | Lets you narrate the circuit | |
| N6 | **10** Falling rate of profit | The formula and its legend after the first bullet; then the chain link by link: Competition → Mechanization, Automation → $c/v$ ↑ → $r$ ↓; then the bullets | Same pattern as the AJR chain in L06 | |
| N7 | **11** Labour theory of value | "Machinery transfers value" column, then "Workers create value" column, then the automation paradox | The two sides of the argument one at a time | |
| N8 | **15** Capitalism going global | The bullets; then "Competitive capitalism"; then the arrow with "Monopoly capitalism / Imperialism" | The arrow is the punchline of the slide | |
| N9 | **16** Marx vs. Lenin table | Row by row: label with Marx's cell, then Lenin's cell (14 clicks) | As N2. Alternative: whole rows (7 clicks) | |
| N10 | **17** Labour aristocracy | The bullets; then "Core", then "Periphery" | | |

## A. Things I changed while converting (for your confirmation)

| # | What | Why | How to implement |
|---|---|---|---|
| A1 | Title slide: "Development Economics, Lecture 7" joined to the subtitle. Affiliation as in L03/L05/L06; the JKU affiliation and the web/social/email line are dropped | Same as L05 A2 | *as L05: yes* |
| A2 | Dividers numbered **01** ("From Marx to Lenin") and **02** ("Summary and conclusion"). The first half of the deck ("Marxism 101") has no divider in the Keynote file, so the numbering starts at Lenin. See G2 | House style | *as L05: yes* |
| A3 | Slides 5, 7, 10 and 11 carry `{.dense}` | The bullet count does not fit at house type size on these four. All other slides have room | *as L05: yes; remove `.dense` wherever a slide is split or text moves to the script* |
| A4 | Lenin portrait square and greyscale (it was already black and white) | House style | *as L05 G6: yes* |
| A5 | The footnote on slide 7 ("\* Newer reinterpretations … See Harvey (2003) reading.") moved from the footer strip into a `.source` line | The house footer has no text slot | |
| A6 | Blue emphasis in the Keynote text is now `**bold**`, which the theme sets in dark blue | House style, as in L05/L06 | *as L06: yes* |

## G. Global suggestions

| # | Topic | Proposed | How to implement |
|---|---|---|---|
| G1 | **Cross-references to session 8.** The outline (4) calls next week "Marxism and development - a global view"; the 2026 schedule calls it "The Global Political Economy of Development". Learning objective 2 (3) promises "world systems and core-periphery dynamics", but today those only appear in Lenin's outlook (17); world systems are next week's | Outline: "Part II (next week): The global political economy of development". Objective: "Development ‘within’ capitalism: contradictions, counteracting tendencies, and the turn to imperialism" | yes|
| G2 | **Structure.** "Marxism 101" (slides 5–12) has no divider, so the first divider is "01 From Marx to Lenin". Eight theory slides in a row, and the first interaction is the exercise on 13 | (a) Add a divider "01 Marxism 101" before slide 5, so Lenin becomes 02 and the summary 03. This shifts all slide numbers by one, so do it in the second pass. (b) One short check question after slide 7 or 10, e.g. "Pairs, 2 min: why can a single capitalist not simply stop reinvesting?" | yes|
| G3 | **Citations / References slide.** Authors are plain text: Harvey (2003) on 7, Lenin (1916) on 15, the "coercive laws of competition" on 8 (Marx, *Capital* I). Existing keys: `harvey2003`, `lenin1916`, `marx1976`, `marx1865`, `federici2004` | Convert to `[-@key]` and add a References slide. No new bib entries needed unless you want a page for the Marx quote (see B7) | *as L05/L06: yes* |
| G4 | **Image credits.** None of the 6 images has a source line. Korea, North Korea and Seoul were not found in the L05 round. Lenin: probably the 1920 photograph by Pavel Zhukov, public domain. Rana Plaza: probably the aerial photo by rijans on Flickr, CC BY-SA 2.0, via Wikimedia Commons. Both need checking. Mumbai: unknown | Look up the sources and add credit lines | *as L05: look up the sources, add credit lines, report the ones I cannot find, replace nothing silently* |
| G5 | **Typos and spelling kept verbatim** (rows tagged *typo* in B). The deck also mixes British and US spelling: "labour aristocracy" (title 17) vs. "labor aristocracy" (bullet 17), "Colonised" (16) vs. "colonized" (17), "Centralisation" (16) vs. "Financialization" (9) | One `yes` fixes the typos. For spelling, pick one variety: the L05/L06 decks are mostly US ("labor", "industrialization") | *as L05: yes* (variety: US) |
| G6 | **"Before next week" slide** is missing | Add one: the mandatory readings (Marx, ch. 26; Federici; Lenin, ch. VII), Exercise 1 on the website, and a pointer to session 8 | *as L05 G10 / L06 G8: yes* |
| G7 | **Assertion titles.** Five slides are titled "Marxism 101". In L06 (G9) you turned the critique slides into claim titles, and the old subtitles became source comments | Proposed: 5 → "A mode of production: forces plus relations of production"; 6 → "Capitalism did not start from saving"; 7 → "Two kinds of ‘development’"; 8 → "Capitalists must accumulate: M → C → M′"; 9 → "Four contradictions destabilise capitalism"; 10 → "Competition pushes the profit rate down" | Yes; 5: "The mode of production" (add a new slide with the two boxes and the table; boxes should slide to top; the table should removed from 5; 6 new: "Changes in the mode of production."; 7: as suggested; 8: Production and control of surplus; 9 and 10 as suggested|
| G8 | **Builds.** `incremental: true` stays. The two tables (5, 16) are the longest builds, at 13 and 14 clicks | See N2/N9 | *as L05: yes* |
| G9 | **Exercise (13).** A plain slide. In L06 the pair exercise got a task box and a timer | Make 13 a task slide: the two lenses in a `.taskbox`, a link to the exercise page, and a timer. **How many minutes** does the in-class part take? | 10 minutes|

## B. Slide by slide

| # | Slide | Tag | Now | Proposed | How to implement |
|---|---|---|---|---|---|
| B1 | **2** The Development Puzzle - Revisited | image + typo | Mumbai picture with no caption, 318 px source; title uses a hyphen | Caption "Mumbai" (students will not recognise it), and a higher-resolution picture. Hyphen → en dash, "Puzzle – Revisited" | no; text is too small, do not make it smaller |
| B2 | **3** Learning objectives | check | "world systems and core-periphery dynamics" | See G1 | see above|
| B3 | **4** Outline | check | "Part II (next week): Marxism and development - a global view" | See G1 | see above|
| B4 | **5** Marxism 101 / The mode of production | typo + layout | "Lords extracts surplus"; "Relations of production:" repeated in three row labels | "Lords extract surplus". Shorten the row labels to "Who owns?", "Who works?", "Who gets surplus?", grouped under a "Relations of production" label, which matches the box above the table | RoP: Who owns, .etc. fix lords type|
| B5 | **6** Changes in the mode of production | script | The crossed-out chain has no label | The crossed-out chain is the "previous accumulation" story Marx mocks at the start of ch. 26 (the mandatory reading): the diligent, frugal elite. Say so, as a script note, or as a small grey label under the cross: "The myth of ‘previous accumulation’ (Marx, ch. 26)" | Yes; also explain in the accompanying script|
| B6 | **7** Changes in the mode of production | source | "\* … See Harvey (2003) reading." | Becomes `[-@harvey2003]` under G3 | yes|
| B7 | **8** Production and control of surplus | wording + source | "$M < M'$: money capital"; "Coercive laws of competition" without a source | "$M, M'$: money capital, with $M' > M$". As written, the inequality reads as the definition. The quote is Marx, *Capital* I (`marx1976`; ch. 24, p. 739 in the Penguin edition, also ch. 10). **The page needs checking** | update; also tell me in the chat what kind of checks are necessary|
| B8 | **9** Four key contradictions | source | — | The list is a teaching selection, not Marx's own: overproduction (Marx), fictitious capital and the falling rate of profit (*Capital* III), the spatial fix (Harvey). One source line would say so | make explicit; also set a mark that i need to update it after further research|
| B9 | **10** The falling rate of profit | content | "profits fall despite more exploitation" | "the **rate** of profit falls despite more exploitation". The mass of profit can still rise, and the slide is about the rate | yes; also try to replace the full sentences by concise bullet formulations|
| B10 | **11** Labor Theory of Value | typo | "each unit gets \$10 of value" (all other amounts are EUR); "20 EUR difference →surplus value" | "10 EUR"; space after the arrow | yes|
| B11 | **12** Counteracting tendencies | content | "Export capital to periphery regions with smaller $(c + v)$ → $r$ ↑" | A smaller $c+v$ alone does not raise $r$. The argument is a **lower organic composition** ($c/v$) and often a higher $s/v$ in the periphery: "with lower $c/v$ (and higher $s/v$) → $r$ ↑". L08 slide 5 already says "Lower $c/v$ in colonies". "Super-exploitation" is Marini's term, if you want a citation | yes, also add citation|
| B12 | **13** Exercise | link + typo | "on the course webpage", "Details given via the webpage"; "lenses -", "Theory." | Link both to `s_07_Exercise1.html`; "lenses:" and drop the full stop. See G9 for the timer | *as L06 B22: link it* |
| B13 | **15** Capitalism going Global | typo | "Wladimir Iljitsch Lenin" (German transliteration); "WW I" | "Vladimir Ilyich Lenin", as in `references.bib`; "World War I" | yes|
| B14 | **16** Monopoly capitalism | ok | Seven rows | Good slide. Optional: a source line for Lenin (1916), ch. VII (the mandatory reading) | yes|
| B15 | **17** The labour aristocracy | typo + source | "Opressor", "Opressed"; "capitalist centers" | "Oppressor", "Oppressed". The bribery argument is Lenin (1916), ch. VIII; one citation would anchor it | yes|
| B16 | **19** Summary and outlook | ok | — | Followed by "Before next week" (G6) | yes|

## C. Open issues — decisions I could not make

| # | Issue | Options | Your decision |
|---|---|---|---|
| OI-1 | Website link | As L05/L06: publish after the lecture with `PublishSlides.command`, entering `07`. The script prefers the HTML deck over the old PDF with the same number, but the HTML is gitignored, so render it first | *as L05: (a), after the lecture* |
| OI-2 | Old PDF `DevEcon26_L07_Marxism.pdf` | Delete once final, or keep | *as L05: you delete it yourself* |
| OI-3 | Script file | Create `DevEcon26_L07_Script.md` once rows are marked `script` | *as L05/L06: yes, in the same shape as `DevEcon26_L06_Script.md`* |
| OI-4 | `s_07_Script.qmd` (see "Found by the way") | Delete, or keep | |

## D. Before it goes live

- G1 (cross-references to session 8) and the typos are the visible
  problems for students.
- Re-render: `quarto render content/material/slides/DevEcon26_L07_Marxism.qmd`.
- Overflow was checked by screenshotting every slide at 1600×900 with all
  fragments shown. Nothing overflows at present. Re-check after the second
  pass.
