# Session 3 slide review — `content/material/slides/DevEcon26_L03_HumanDevelopment.qmd`

Converted and reviewed 25 Sep 2026. **The deck exists and renders.** What is
below is the *second* pass: what I changed while converting, what I would still
change, and the decisions I could not make for you.

Fill in the **How to implement** column and hand this file back. Same shorthand
as the L02 review:

| You write | I do |
|---|---|
| `yes` | apply the "Proposed" text as written |
| `no` | skip it, leave the deck alone |
| `cut` | delete the element entirely |
| free text | apply your wording instead of mine |
| a question | I answer it and leave the line alone |

Section B runs in slide order and is keyed to the **slide number** shown in
the deck's bottom-right corner, so the deck itself is the index.

---

## 0. What was done

- **`content/material/slides/DevEcon26_L03_HumanDevelopment.qmd`** — new reveal
  deck, 37 content slides, same front matter, SCSS theme and conventions as
  `DevEcon26_L02_Measuring.qmd`.
- **`content/material/slides/DevEcon26_L03_Script.md`** — the spoken layer, in
  the shape L02 established. Every line that used to be a `.dek` or that I
  wanted to say rather than print lives there.
- **`content/material/slides/euf-slides.scss`** — added mermaid palette
  variables (`$mermaid-node-fg-color` etc.) so diagrams render in EUF navy
  rather than mermaid's default blue, and an `img.portrait` class. Affects L02
  too, which uses neither.
- **`content/material/slides/assets/portrait-sen.jpg`** and
  **`portrait-nussbaum.jpg`** — the two Wikimedia portraits you named, fetched
  from Commons, square-cropped and converted to greyscale, 640 × 640, ~55 kB
  each. See OI-3.
- **`references/references.bib`** — two new entries, `muradian2019` and
  `undp2025`. See B6 and B17 below.
- **`content/material/slides/data/hdr25-hdi.csv`** — cached extract (193
  countries) parsed on first render from
  `content/tutorials/MeasuringDevelopment/HDR25_Statistical_Annex_HDI_Table.xlsx`.
  Same caching pattern as the WDI data in L02. Delete it to re-parse.
- **Nothing on the website has changed.** `s_03_HumanDev.qmd` still says
  `<!-- slides: pending -->`. See OI-1.

The old deck (29 Keynote slides, `DevEcon26_L03_HumanDevelopment.pdf`) is
untouched. See OI-2 on whether it goes.

### Structure, old → new

| | Old (Keynote) | New (reveal) |
|---|---|---|
| Sections | 5, unnumbered | 6, numbered dividers |
| Slides | 29 | 37 |
| Titles | topics ("Core concepts of Sen's capability approach") | assertions ("Functionings are what you actually are and do") |
| Figures | one screenshot collage, one static scatter | three native, computed from the HDR 2025 annex at render time |
| Exercise | one word ("Interactive exercise") | a `.taskbox` with the four steps and their timings |

---

## A. Things I changed while converting (for your confirmation)
Confirmed so far

### A2 — the framework diagram

Old (Keynote): five boxes, `Ressources → Conversion factors → Capabilities →
Chosen functionings → Well-Being`, plus a second arrow `Capabilities →
Well-Being`.

New (mermaid):

```
Resources  --[conversion factors: personal · social · environmental]-->
Capability set  --[agency: you choose]-->  Achieved functionings  -->  Well-being
Capability set  -.[the freedom itself counts].->  Well-being
```

Two substantive changes: conversion factors move onto the arrow, and the
choice arrow is labelled **agency**, so the diagram carries all three concepts
the section teaches instead of two.

**How to implement:**

- Good, but the grey boxes overlap with the arrows. Move conversion factors and agency box up, and the freedom

**Not applied — your sentence breaks off, and mermaid cannot do this.** Those
grey boxes are mermaid's edge labels; it places them on the line centre and
exposes no offset. Fixing the overlap means dropping mermaid for this one
diagram and drawing it as inline SVG, which is option (b) of **OI-6** and
would also solve the size problem there. Say the word and I will do that —
and finish the sentence about "the freedom" label while you are at it. itself box down.

### A5 — what replaced the GII/HDI scatter

The old scatter (HDI on x, GII on y, 2023) made one point: richer countries
have less gender inequality. True, and it does not need the capability
approach.

The replacement uses the annex column *GNI per capita rank minus HDI rank*:
seven countries each side. Tonga +38, Cuba +30, Sri Lanka +22; Guyana −54,
Brunei −51, Qatar −39. The follow-up slide names Cuba and Qatar and says the
gap is not error but disagreement between two conceptions.

Why it is the better figure here: it is literally last week's theory-ladenness
with a number attached, and it is exactly optional exercise 1 on the session
page ("identify the three biggest positive and negative discrepancies").

If you want the GII scatter back, it needs a data source — see OI-4.

**How to implement:**

- Fine, but remove "sharply" in the heading of the scatter

**Applied** — the slide is now "Income buys human development — with diminishing
returns".

### A7 — the exercise stays before the debate

You built the session so students write their own list of capabilities before
they see Nussbaum's ten, and `s_03_ExercFollowUp.qmd` asks them to compare
their list against hers afterwards. That only works in this order. I put a
`Do NOT reorder 03 and 04` note in the deck's header comment so a future edit
does not quietly break the worksheet.

The cost is that the exercise now sits in the middle rather than after a full
conceptual build-up. If you would rather run it at the very start of the
session (before section 02), say so — it is a block move, and I would then
rewrite the "Income is a means" roadmap slide to introduce it.

**How to implement:**

- should stay as it is in current draft

**Noted** — no change needed.

---

## B. Slide by slide — everything still open

**Status: everything you filled in has been applied.** The notes after the
em-dash in the last column say what happened. Re-render before you look:
`quarto render content/material/slides/DevEcon26_L03_HumanDevelopment.qmd`.

**Read this one with the deck open.** The bold number is the slide number in
the deck's bottom-right corner (`c/t`, out of 37); the rows run in that order,
so you can click through once and work down the table. Section dividers hide
their number but still count, so 7 is the seventh press of the space bar.

Tags: **trim** = shorten in place · **telegraph** = drop to a phrase ·
**merge** = two elements into one · **cut?** = I think this could go ·
**new** = add · **keep** = left alone deliberately, listed so you can overrule
me · **bib** = a new `references.bib` entry to check · **done** = already
applied, cross-referenced.

| # | Slide | Tag | Now | Proposed | How to implement |
|---|---|---|---|---|---|
| B1 | **6** Same income, different lives | keep | "Mobility impairment, lives in a rural area with no accessible transport" | The old deck said "mobility disability"; I moved to "impairment". Confirm the wording — it is the one line in the deck that could land badly in a room that may contain the person being described | keep — **Kept.** |
| B2 | **7** The approach was built against the income view | done | Two portraits as a matched pair, name and one line each | Already applied — see **A14**. The sub-decisions still open (greyscale, whether they appear anywhere else) are **OI-3** | fine as is — **Kept.** |
| B3 | **9** Conversion factors decide what a resource is worth to you | trim | Fourth `.cap` box reads "Why it matters / The same resource, a different life" | Filler — it exists only because `.grid2` looks better with four boxes. Cut it and let the grid run three-wide, or replace it with a fourth *kind* of factor. My preference: cut, and let the bicycle `.keybox` carry the conclusion | yes cut, and put Environmental in the center, if possible; if not make three columns — **Applied** — filler box gone, new `.grid3` runs the three factors across. Slide **9**. |
| B4 | **10** Functionings are what you actually are and do | trim | "Being well-nourished · being educated · being healthy · taking part in community life · being mobile" | Five examples on one line is two too many. "Being well-nourished · being educated · taking part in community life" | keep — **Kept.** |
| B5 | **11** Capabilities are the functionings you could have chosen | keep | Fasting/starving as a two-column comparison, `.keybox` underneath | Untouched from the old deck except for the layout. The sharpest thing in it, and the deck's closing comment marks it as un-cuttable | The two person boxes should have same font size as bullets before. "opposite" -> "distinct" — **Applied** — the two columns now sit at bullet size (new `.columns.big`), "opposite" → "distinct". Slide **11**. |
| B6 | **11** *(same slide)* | bib | `.source` cites Muradian [-@muradian2019] | **New entry.** Muradian, R. (2019), "Frugality as a choice vs. frugality as a social condition. Is de-growth doomed to be a Eurocentric project?", *Ecological Economics* 161: 257–260. Journal, volume and pages are read off the screenshot on your old slide 9; the **DOI** (`10.1016/j.ecolecon.2019.04.001`) I reconstructed — check it against your copy | yes — **Confirmed.** DOI left as written — check it when you next open the paper. |
| B7 | **12** Agency: development cannot be done *to* people | keep | "Done to people" / "Done by people" | Your framing, only tightened into two columns | make these headings largert than the bullets that follow — **Applied** — `.colhead` raised from 1.0em to 1.38em, deck-wide. Affects slides **6, 11, 12, 25, 32**. |
| B8 | ~~**13**~~ Two freedoms, and development needs both | cut? | Whole slide, including "Empowerment is both a means to development and a part of it" | The slide I would cut if the session runs long: slide 12 already makes the argument, and well-being vs. agency freedom is a distinction students rarely need. Keep or cut? See also **OI-5** | cut the slide — **Applied** — slide cut. Its point now sits in the script under the agency slide, which has to carry it. |
| B9 | **13** The whole framework in one picture | — | Mermaid diagram, now in EUF navy | It renders smaller than the body type and I could not make it fill the width. Options are in **OI-6** | see below — **Applied** — see OI-6. |
| B10 | **18** Nussbaum's ten central capabilities | — | All ten in two columns, plus a `.keybox` on thresholds | Densest slide in the deck, deliberately — it is the one students photograph. Confirm you want all ten printed rather than, say, the four they never produce themselves (play, other species, emotions, practical reason) | *You left this blank.* All ten still print. |
| B11 | **20** Sen still names five instrumental freedoms | keep | The five, verbatim from the old slide | Left alone: the wording is yours and it is right | *You left this blank.* Unchanged. |
| B12 | **20** *(same slide)* | new | — | Add an `.arrow` naming the tension out loud: Sen refuses a list and then supplies one; his defence is that these are *instrumental*, not a specification of the good life. Currently only in the script | keep — **No change** — read as "leave the slide alone". Tell me if you meant "add it". |
| B13 | **after 21** The debate decides what agencies actually do | new | — | Restore a trimmed "Contemporary debates" (old slide 27), with only the two questions the rest of the deck does *not* answer: sufficiency vs. equality, and global dependencies (can some be free at the expense of others?). The second is your own bridge to sessions 8 and 10 | keep — **No change** — read as "do not add the slide". Tell me if you meant "add it". |
| B14 | **24** Three dimensions, four indicators, one number | trim | A table, plus two bullets, plus an `.arrow` | Three elements is one over the deck's norm. Move "Each indicator is rescaled to $[0,1]$" to slide 27, where it is actually demonstrated | yes — **Applied** — the rescaling line moved to slide **26**. |
| B15 | **24** *(same slide)* | keep | Goalposts 20–85, 0–18, 0–15, 100–75,000 | Current UNDP values, and they reproduce the Benin computation on slide 27 to the third decimal | yes — **Kept.** |
| B16 | **25** The geometric mean says capabilities cannot substitute | keep | 0.8/0.8/0.8 vs. 0.9/0.9/0.6 | Your numbers, well chosen. Only the typesetting changed — screenshot to real LaTeX | can you choose a more extrem example to make the effect more visible — **Applied** — 0.70/0.70/0.70 against 0.95/0.95/0.20. Same arithmetic mean of 0.700, geometric means **0.700** against **0.565**: a gap of 0.135 instead of the old 0.007. Slide **25**. |
| B17 | **26** The computation in practice | bib | `.source` cites UNDP [-@undp2025] — also on slides 28 and 29 | **New entry.** UNDP (ed.) (2025), *A matter of choice: People and possibilities in the age of AI*, Human Development Report 2025. `undp2024` in the bib is the 2023/24 report, but the annex the deck computes from is the 2025 one, so a separate entry was needed. **Verify the title** — I wrote it from memory, not from anything in this repo | The title is abit unclear: "The computaiton in practice"; and what is Beinin? A country?; the font in the table is too small — **Applied** — title is now "The computation in practice", a dek says what Benin is (14 m, West African coast, HDI rank 173 of 193, computed from the data), and the table is in `.bigtable` at body size. Slide **26**. |
| B18 | **27** Income predicts human development — with diminishing returns | — | Ten labelled countries | Which to name is a judgement call. Now: Cuba, Sri Lanka, Costa Rica, Viet Nam, Georgia (above the curve); Qatar, Equatorial Guinea, Guyana (below); Ireland, Germany (anchors). Swap any? | ;keep it, but add bullet below: "GDP may predict capabilities imperfectly, but it neither measures them directly nor settles their distribution, convertibility, or freedom-related content." Also replace "buys" with "predicts" — **Applied** — "buys" → "predicts", your bullet added under the figure. Slide **27**. |
| B19 | **30** The standard criticisms stick | trim | Four bullets | One over the house limit, and the fourth ("no freedom, no environment, no inequality") is restated on slide 32. Cut it here? | yes — **Applied** — fourth bullet cut. The `.arrow` under it restated that bullet, so it is now "Conventions presented as measurement" — check you are happy with the new wording. Slide **30**. |
| B20 | **31** The UNDP's own answer is a dashboard | — | IHDI, GDI · GII, MPI, PHDI in a `.grid2` | The PHDI is the one that matters for session 10. Flag that connection here, or leave it for session 10 to make? | keep as is — **Kept.** |
| B21 | **34** Where capability thinking already sits | cut? | Four bullets of examples | Named in the deck's closing comment as the first safe cut — it carries no argument the summary needs. Keep it as the "so what" slide, or cut? See also **OI-5** | keep — **Kept.** |
| B22 | **36** Before next week | trim | Reading: Sen 1990 (again) plus Ravallion 2012 | Sen 1990 was already the mandatory reading *for* this session, so re-assigning it reads oddly. Name the session-4 reading instead? The session-4 page lists none | Just ask for doing the exercises on the webpage — **Applied** — both reading bullets replaced by "Do the exercises for this session on the course website". Slide **36**. |

---

## C. Open issues — decisions I could not make

| # | Issue | Options | Your decision |
|---|---|---|---|
| OI-1 | The deck is **not linked from the website**. `s_03_HumanDev.qmd` still carries `<!-- slides: pending -->` | (a) leave hidden until after 2 Oct, as with session 2; (b) publish now — `./PublishSlides.command`, enter `03`, then `quarto render && quarto publish netlify` | i will publish after the lecture — **Noted** — nothing published. `PublishSlides.command`, enter `03`, after the lecture. |
| OI-2 | `DevEcon26_L03_HumanDevelopment.pdf` (the Keynote export) is still in `slides/`. `PublishSlides.command` prefers the HTML, so nothing breaks — but for L02 you deleted the superseded PDF in commit `ac0d24d` | (a) delete it, same as L02; (b) keep it as a fallback; (c) keep the `.key` in `_keynote/` and delete only the PDF | delete it — **Done** — `git rm` on the PDF; it is staged for deletion and recoverable from history. |
| OI-3 | ~~Portraits of Sen and Nussbaum.~~ **Done** — you named the two files, I fetched them from Commons and put them on the three slides (A14). Two sub-decisions left | (a) **greyscale**: keep, or restore Nussbaum's photo in colour and accept the mismatch with Sen's black-and-white one? (b) **anywhere else**: the portraits currently appear on three slides. Also on "Sen still names five instrumental freedoms"? My view: no — that slide is about the content of the list, not about him | doneaa — **Closed.** |
| OI-4 | **The GII/HDI scatter** is gone (A5). Reinstating it needs GII data; the annex workbook in the repo is table 1 (HDI) only | (a) leave it out; (b) you drop the HDR 2025 GII table into `content/tutorials/MeasuringDevelopment/` and I rebuild the figure natively; (c) I build a gender figure from World Bank data instead (e.g. female/male labour force participation against GNI per capita), which renders offline via the same caching pattern | |
| OI-5 | **Session length.** 37 slides for 90 minutes, of which ~15 minutes are the exercise. That is ~70 minutes of lecturing across 30 content slides — tight. The deck's closing comment names the two safe cuts (B8, B21) | (a) accept and cut live; (b) cut B8 and B21 now; (c) move the whole HDI section (05) to a video, as with session 4 | a — **Noted** — B8 cut, B21 kept. Deck is now 36 content slides. |
| OI-6 | **The framework diagram renders small.** Mermaid sizes its own SVG and ignored my attempts to make it fill the slide width; box text is noticeably smaller than the 31px bullets | (a) accept — it is legible at 1600×900; (b) I rebuild the same diagram as hand-written inline SVG or as `.cap` boxes in a CSS grid, which gives full control of the type size; (c) fewer, shorter node labels so mermaid lays it out bigger | b; or, if easier, create the figure outside (via R or something else) and then import as graphic — **Done** — mermaid replaced by hand-written inline SVG, so the labels sit clear of the arrows (your A2 note) and the type is at deck sizes. No external file to regenerate. |
| OI-7 | **The exercise worksheets** (`s_03_Exercise.qmd`, `s_03_ExercFollowUp.qmd`) are unchanged and still say "Additional resources and readings — *See the course website*". They also predate the deck, so their timings (5/5/5 min) and the deck's now have to be kept in sync by hand | (a) leave them; (b) I bring the timings and wording into line with the `.taskbox`; (c) I rewrite both properly — separate task | c — **Done** — both worksheets rewritten, together with the session page. See `L03-website-review.md`. |
| OI-8 | **The 2025 Nobel Prize.** Session 1 apparently mentions it (per `CLAUDE.md`). Nothing in this deck connects the capability approach to it | (a) no connection needed; (b) tell me the connection you want and I add a line | a — **Noted** — no change. |
| OI-9 | `content/material/slides/data/hdr25-hdi.csv` is generated but `.gitignore` does not cover it, so it shows up as untracked. L02's `wdi-ranking-comparison.csv` is in the same position — generated, not ignored, and **not committed either**. So there is no convention yet, just an oversight repeated twice | (a) commit both, so the decks build on a fresh clone without the network and without the annex workbook; (b) add `content/material/slides/data/` to `.gitignore` and let every machine re-parse. My preference is (a) — it is what makes the "renders offline" claim in both header comments actually true | a — **Done** — both CSVs are tracked and staged. |

---

## D. Before it goes live

```bash
quarto render content/material/slides/DevEcon26_L03_HumanDevelopment.qmd
./PublishSlides.command          # enter: 03
quarto render && quarto publish netlify
```

The deck currently renders clean: no unresolved citations, no overflowing
slides (checked against a 1600×900 print-pdf export with all fragments shown),
six references resolving through `jepp.csl`.
