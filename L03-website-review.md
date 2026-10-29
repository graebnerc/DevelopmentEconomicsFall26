# Session 3 website review — page, worksheets, and their fit with the deck

Written 1 Oct 2026, applied 1 Oct 2026. **Everything below is now in the
repo** — the notes after each decision say what happened. Files in scope:

- `content/material/s_03_HumanDev.qmd` — the session page
- `content/material/s_03_Exercise.qmd` — the in-class worksheet
- `content/material/s_03_ExercFollowUp.qmd` — the reflection worksheet

This also discharges **OI-7** in `L03-slide-review.md`, where you chose (c), a
proper rewrite of both worksheets.

Fill in the **How to implement** column and hand this back. Same shorthand:

| You write | I do |
|---|---|
| `yes` | apply the "Proposed" text as written |
| `no` | skip it |
| `cut` | delete the element entirely |
| free text | apply your wording instead of mine |
| a question | I answer it and leave the line alone |

Where a proposal is more than a line it is written out in full below the table,
ready to paste. Slide numbers refer to the deck as it stands (36 content
slides).

---

## A. The five mismatches with the deck

| # | Where | Issue | Proposed | How to implement |
|---|---|---|---|---|
| W1 | page, `## ✍️ Coursework` | Slide **36** says "**Do the exercises** for this session". The page puts them behind a fold, in a callout headed "Optional Exercises", introduced as "additional exercises I suggest for a recap" | Split the section: one named task you actually expect, and a collapsed block of exam practice. Full text in **W1** below | see W1 below — **Applied** — `## ✍️ Coursework` is now `## ✍️ After the session`, with the reflection worksheet as the named task and Exercises 1–2 in a collapsed *Further exercises for exam preparation (optional)*. |
| W2 | page, optional Exercise 3 | The reflection worksheet is reachable only as a link inside that collapsed callout. Nothing in the deck points at it any more (B22 removed the line). The loop the session is built on — your list → Nussbaum's ten → compare — has no third step | Promote it out of the callout; it becomes the named task in W1. No separate change needed if you take W1 | see W1 below — **Applied with W1** — the worksheet link is now the first thing in the section. |
| W3 | page blurb + worksheet closing note | Both say the exercise comes "before we introduce the formal frameworks". It does not: functionings, capabilities, conversion factors and agency are all section 02, *before* the exercise in section 03. What follows the exercise is the argument about **lists** | Two short rewrites — **W3a** (page) and **W3b** (worksheet) below | see below — **Applied** — your wording on the page (W3a); the worksheet note rewritten in the same spirit (W3b), see below. |
| W4 | page, optional Exercise 1 | Asks students to compare HDI rankings with "**GDP** per capita rankings" in the UNDP database. The HDI's income dimension is **GNI**, and the annex column is *GNI per capita rank minus HDI rank* — the column behind slide **28**. They will look for a GDP column and not find one | Rewrite the exercise — **W4** below. It also points them at the column the lecture figure uses, which makes the exercise much shorter | see below — **Applied as proposed.** |
| W5 | page, `## Abstract` | Describes HDI *before* the interactive exercise. The deck runs concepts → exercise → Sen–Nussbaum → HDI → gender | Rewrite the two paragraphs — **W5** below | see below — **Applied** — your edited version, not my first draft. |

### W1 — the coursework section

Now:

```markdown
## ✍️ Coursework

::: {.callout-tip collapse="true"}
## Optional Exercises

Here are some additional exercises I suggest for a recap of the session and exam preparation. ...

### Exercise 3: The Sen-Nussbaum Debate (300-350 words)

Reflect on the interactive exercise from class:

- [Interactive Exercise Follow-Up](/content/material/s_03_ExercFollowUp.html)

:::
```

Proposed:

```markdown
## ✍️ After the session

**Complete the reflection worksheet.** It puts your own list of capabilities
next to Nussbaum's ten and asks which of the two positions you hold — the step
the in-class exercise was building towards, and the one you cannot do until
you have seen both.

- [Reflection questions on the capabilities exercise](/content/material/s_03_ExercFollowUp.html)

::: {.callout-tip collapse="true"}
## Further exercises for exam preparation (optional)

These are for recap and exam practice. If questions emerge, feel free to post
on the Moodle forum.

### Exercise 1: Where income and human development disagree (350–400 words)

### Exercise 2: Capability Assessment (400 words)

:::

If you have questions or problems, please post them in the [Moodle](...) forum.
```

Exercise 3 disappears because it *becomes* the named task; Exercises 1 and 2
stay where they are, renumbered.

**How to implement:**

### W3a — the page blurb under "🎯 Interactive Exercise"

Now:

> This exercise will help you engage with the central debate in capabilities
> theory before we introduce the formal frameworks. You'll create your own list
> of essential capabilities and discuss whether development standards should be
> universal or context-specific.

Proposed:

> You build your own list before you see anybody else's. That order is
> deliberate: by the time we reach Nussbaum's ten central capabilities and
> Sen's objection to having a list at all, you will already have taken a
> position — and the overlap between your list and hers is the thing worth
> arguing about.

**How to implement:**

> This exercise will help you engage with the central debate in capabilities. You'll create your own list of essential capabilities and discuss whether development standards should be
> universal or context-specific. This is the best preparation for entering the important debate between Sen and Nussbaum about which capabilities - if any - are central.

### W3b — the worksheet's closing note

Now:

> **Note:** This exercise is designed to help you engage with the central debate
> in capabilities theory before we introduce the formal frameworks. There are no
> "right" or "wrong" answers - the goal is to think critically about what
> constitutes human development.

Proposed:

> **Note:** You do this before you see Nussbaum's list of ten central
> capabilities, not after. There are no right or wrong answers here — the point
> is that you commit to a position of your own, so that the debate later in the
> session is one you are already in.

**How to implement:**
> See W3a above

**Applied, with one judgement call.** "See W3a above" cannot be pasted straight
into a worksheet note, so I kept your framing and dropped the false claim:

> **Note:** There are no right or wrong answers here. The point is that you
> commit to a position of your own, so that you enter the debate between Sen
> and Nussbaum about which capabilities — if any — are central already holding
> one.

Change the wording if that is not what you meant.

### W4 — optional Exercise 1

Now:

```markdown
### Exercise 1: HDI Discrepancy Analysis (350-400 words)

Compare HDI rankings with GDP per capita rankings for 10 countries of your
choice using the [UNDP database](http://hdr.undp.org/en/data).

- Identify the 3 biggest positive discrepancies (countries ranking higher on HDI than GDP)
- Identify the 3 biggest negative discrepancies (countries ranking lower on HDI than GDP)
- Explain these differences using capabilities theory concepts (functionings, conversion factors, instrumental freedoms)
```

Proposed:

```markdown
### Exercise 1: Where income and human development disagree (350–400 words)

Take 10 countries of your choice from the
[UNDP Human Development Data Center](https://hdr.undp.org/data-center){target="_blank"}
and compare their HDI rank with their **GNI per capita** rank. Note that the
income dimension of the HDI is GNI, not GDP; the statistical annex gives you
the difference directly, in the column *GNI per capita rank minus HDI rank*.
That is the same column behind the figure you saw in the lecture.

- Which 3 of your countries do **best** on the HDI relative to their income?
- Which 3 do **worst**?
- Explain the gaps using the concepts from the session: conversion factors,
  functionings, and Sen's instrumental freedoms. A country can convert income
  into capabilities well or badly, and the gap is a measure of which.
```

**How to implement:**

> as proposed

### W5 — the abstract

Now: two paragraphs that put the HDI before the exercise.

Proposed:

```markdown
This session shifts the focus from income and economic growth to what people
are actually able to do and be. We work through Amartya Sen's framework —
resources, conversion factors, functionings, capabilities and agency — and
then you build your own list of essential capabilities.

That list is the way into the central disagreement of the field. Martha
Nussbaum argues for a universal and binding list of capabilities; Sen argues
that fixing one is paternalism, and that the selection belongs to public
reasoning. We close on what the compromise looks like in practice: the Human
Development Index, how it is actually computed, the criticisms that stick, and
the dashboard of further indices the UNDP has built around it.
```

**How to implement:**

> As proposed above.

---

## B. The worksheet rewrite (OI-7)

Neither worksheet is broken; both are wordier than they need to be for a sheet
students fill in under time pressure, and both carry dead text. Proposals, in
file order:

| # | File | Issue | Proposed | How to implement |
|---|---|---|---|---|
| X1 | both | Each ends with a section "Additional resources and readings — *See the course website*". It is a placeholder that says nothing | Cut it from both. The sheets are handed out in a session whose page the students already have open | yes — **Applied** — cut from both sheets. |
| X2 | `s_03_Exercise.qmd` | Title is "Interactive Exercise: Building Your Capabilities List"; slide **15** is titled "Advise the UN: which capabilities are essential?" | Retitle to **"Advise the UN: your own list of capabilities"**, so the sheet and the slide name the same thing | yes — **Applied** — the sheet is now *Advise the UN: your own list of capabilities*. |
| X3 | `s_03_Exercise.qmd`, "Background: What are Capabilities?" | Written as a primer, but the deck now covers functionings, capabilities and the fasting/starving pair *before* the exercise, so on the day it is a recap | Keep it — on a printed sheet a reminder earns its place — but retitle to **"Reminder: functionings and capabilities"** and cut the closing sentence, which repeats the definition a third time | yes — **Applied** — now *Reminder: functionings and capabilities*, closing sentence cut. |
| X4 | `s_03_Exercise.qmd`, Part 1 | "Think carefully about what makes a life truly human and dignified" followed by three prompting questions, then the list. Three layers of instruction before any writing | Cut the three bullet prompts; keep the one-line framing and the universal/culturally-specific question, which is the one that matters | yes — **Applied** — three prompts cut, one line of framing left. |
| X5 | `s_03_ExercFollowUp.qmd`, opening | "reflect on the exercise we did **at the beginning of class**" — it is in the middle, after about half an hour | "the exercise from earlier in the session" | yes — **Applied.** |
| X6 | `s_03_ExercFollowUp.qmd` | Five questions, each with four or five blank lines. For a 300–350-word reflection that is more scaffolding than the task needs, and Q5 ("did your thinking change?") largely repeats Q3 | Merge Q4 and Q5 into one question about the limits of the position you chose and whether the discussion moved you | yes — **Applied** — Q4 and Q5 merged into one Question 4; the sheet now has four questions. |
| X7 | `s_03_ExercFollowUp.qmd`, closing | "**Optional:** Submit your reflections to the Moodle forum or keep them for your own study notes" — but under W1 this sheet becomes the named task | Decide whether it is submitted — see **Q2** below | see below — **Applied via Q2(c)** — both the sheet and the page now say you *can* post it in the Moodle forum but are not required to. |

---

## C. Minor

| # | Where | Issue | Proposed | How to implement |
|---|---|---|---|---|
| M1 | page, Additional Resources | "Interactive dashboards for HDI, IHDI, GII, MPI" — slide **31** also has GDI and PHDI, and PHDI is the bridge to session 10 | "…for HDI, IHDI, GDI, GII, MPI and PHDI" | yes — **Applied.** |
| M2 | page, twice | Uses the old `http://hdr.undp.org/en/data`; session 2 uses `https://hdr.undp.org/data-center`. Both resolve, so this is tidiness only | Switch both to `https://hdr.undp.org/data-center` | yes — **Applied** — both links. |
| M3 | page, slides marker | `s_03_HumanDev.qmd` is still in the legacy single-marker format (no `<!-- /slides -->`), unlike `s_02` and `s_07` | Leave it. `PublishSlides.command` upgrades it automatically the first time you publish | yes — **Left as is**, as agreed. |

---

## D. Questions only you can answer

| # | Question | Options | Your decision |
|---|---|---|---|
| Q1 | **Where does the task live?** Session 2 puts the whole in-class task *on the page* (countries, indicators, the three traps) and has no separate worksheet. Session 3 puts a one-paragraph blurb on the page and everything else in a downloadable worksheet. Two different patterns in consecutive weeks | (a) leave them different — session 3's task needs a form to fill in, session 2's does not; (b) move session 3's task onto the page too and keep the worksheet as the printable version; (c) move session 2's onto a worksheet | a — **Noted** — nothing changed; the two sessions keep their different patterns. |
| Q2 | **Is the reflection worksheet submitted?** Under W1 it becomes the one named post-session task, but the sheet still says "Optional: submit to the Moodle forum or keep for your own study notes" | (a) keep it unsubmitted — it is preparation, not coursework; (b) ask for it in the Moodle forum; (c) something else | c: you _can_ submit it to the forum, but it is not required — **Applied** — wording used on the sheet and the page: "You *can* post your reflections in the Moodle forum if you would like feedback or a discussion, but this is not required." |
| Q3 | **Does the page need to mention the empirics?** The deck now has two figures built from the HDR 2025 annex (income against HDI, and the rank gap). Nothing on the page tells students the data are reproducible, or where the annex is — although a copy sits in `content/tutorials/MeasuringDevelopment/` | (a) no, the slides are enough once published; (b) add a line under Additional Resources pointing at the annex and saying the lecture figures come from it | a — **Noted** — nothing added. |
| Q4 | **Mandatory reading.** Slide **36** now assigns no reading at all, and the session-4 page lists none either. Session 4 is the video session on growth models | (a) fine, nothing to assign; (b) name a session-4 reading on slide 36; (c) separate question, deal with it when you do session 4 | Update the page of session 4 and mention the _Overview_ of World Bank (2024) as the mandatory reading, and mention this on slide 36 as well; Put the 2026 Rerport into further readings (and add it to references): https://openknowledge.worldbank.org/entities/publication/8d048ad2-5cc3-4fc0-ba22-2e1f82f5d7de — **Applied** — session 4's mandatory reading now names the **Overview**; WDR 2026 added to its further readings; `worldbank2026` added to `references.bib` (title and DOI taken from the World Bank's own metadata API, not from memory); slide **36** now also names the session-4 reading. |

---


