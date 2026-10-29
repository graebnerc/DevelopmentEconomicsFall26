# Session 5 slide review — `content/material/slides/DevEcon26_L05_Institutions-I.qmd`

Converted 21 Oct 2026 as a faithful conversion of the Keynote deck, then
revised the same day along your answers. See *Second pass* below for what was
applied. The tables further down are the original suggestions with your
answers.

Fill in the **How to implement** column and hand this file back. The shorthand
is the same as for L02/L03:

| You write | I do |
|---|---|
| `yes` | apply the "Proposed" text as written |
| `no` | skip it, leave the deck alone |
| `cut` | delete the element entirely |
| `script` | move it off the canvas into `DevEcon26_L05_Script.md` |
| free text | apply your wording instead of mine |
| a question | I answer it and leave the line alone |

Section B runs in slide order. It is keyed to the **slide number** in the
deck's bottom-right corner, which matches the page numbers of the old PDF one
to one.

---

## After the first run, 23 Oct 2026

| Item | Status |
|---|---|
| Outlook slide | Removed (skipped in class). Its question now closes the new NIE recap at the start of L06 |
| Upward and downward effects | Reordered to the way the story was told: both boxes on entry, downward effect and example, then upward effect and example |
| New slide | "Breaking the cycle: new routines enter and spread": a new routine enters, spreads, and shifts the institution (Bangladesh garment factories, Heath and Mobarak 2015; Nelson and Winter 1982) |
| Take-aways | Recorded in `NOTES/takeaways-next-iteration.md` |

## Second pass, 21 Oct 2026: status

All rows with an answer are applied. The deck now has 24 slides instead of
18. New slides: the second "Evolutionary Approach" slide, "Upward and
downward effects", the pair exercise, "Outlook", "Before next week" and
"References". Slide numbers in section B below therefore refer to the **old**
deck. It renders without warnings, and every slide was screenshotted at
1600×900 with all builds shown, plus spot checks of intermediate build states
(puzzle, table, upward/downward, life cycle, foci). Nothing overflows.

| Item | Status |
|---|---|
| Own suggestions | All applied. The puzzle builds Korea → Nogales → line by line. Definitions build one at a time. On the Examples slide the box comes last. The line break before "social embeddedness" is in. The table builds row label + OIE cell, then the NIE cell. Examples are in two columns at full type size. The new upward/downward diagram slide builds in 7 steps. The life-cycle boxes build with their incoming arrows. "An Evolutionary Approach" is split into two slides, with one example per bullet. Old-to-new portraits and the four foci build one at a time |
| A1 | Deadline is now **4 November, 16:00 CET** on the slide, on "Before next week" and in `SeminarDescription.qmd`. The registration line now reads: "You should already be registered for the *Vorleistung*. Please check the registration deadline for the final exam yourself!" |
| A2–A4, G7, G8 | Applied. `.dense` is gone from the Examples slide and from both evolutionary slides. It stays only on the term-paper list and the two-paradigms slide |
| G1 | **Open, proposal:** do not discuss Nogales in L05 (students do not know the case yet). Set Spithoven (2026, *JEI* 60(2), open access) as preparation for L06, with one reading question, and stage Acemoglu & Robinson (2012, ch. 1) against Spithoven in L06's "Critical debate" section. Awaiting your go |
| G3 | New slide "Outlook: institutions and global inequality": the AJR question, the AJR chain as one build, and the Nobel illustration. L06 is untouched |
| G4 | No answer, so the titles are unchanged. The one exception is B13, where you approved the proposed title |
| G5 | Credit lines added where the source was found. **See the image-sources table below; 10 images are still unsourced** |
| G6 | All 11 portraits are now square greyscale files (originals were overwritten in `assets/`). L06 uses none of them |
| G9 | Citations use `[-@key]`, plus a References slide. 14 new bib entries: `north1990`, `calvert1995`, `veblen1898`, `veblen1899`, `myrdal1957`, `nelson1982`, `bloch2004`, `david1985`, `jedwab2017`, `jayachandran2015`, `jack2014`, `field2007`, `macchiavello2015`, `duflo2012`. All except Calvert, Myrdal and Nelson & Winter were checked against Crossref |
| G10 | "Before next week": the reading, the optional exercise, the term-paper deadline, and a pointer to L06 |
| B1 | 1000–1200 kept. `SeminarDescription.qmd` is changed to "1000–1200 words" |
| B2 | "claims", on the slide and in the abstract of `s_05_Institutions1.qmd` (which said "pretents") |
| B3 | The three middle items are grey, with a "Grey: next session" note. All three are L06 dividers 01–03. "Summary and Outlook" stays black because today ends with one too |
| B6 | Typos fixed, names under the portraits, and Schumpeter and Ostrom in a middle column, "In between" |
| B8 | All bullets kept. "New School for Social Research". The Veblen portrait is replaced by the 814×1024 public-domain Commons scan (`Veblen3a.jpg`) |
| B9 | Done as in your own suggestion (two slides plus the diagram). The longer explanations are in `DevEcon26_L05_Script.md` |
| B10 | Typo fixed. New slide "Your turn: place an institution on the cycle" with a 5-minute timer |
| B11, OI-3 | Names under all six portraits on the schools tree; the radical tradition is William Waller |
| B12 | Left as is |
| B13 | Title applied. Each box builds, then its case. **Change from my proposal:** "Incomplete contracts" now uses Kenyan rose exports (Macchiavello & Morjaria 2015) instead of sharecropping, because I had no published case for sharecropping and it is really a principal–agent problem. What to say on each case is in the script file |
| B14 | Last bullet: "Back to the puzzle: how would OIE and NIE explain Nogales and the two Koreas?" |
| OI-4 | `content/material/slides/DevEcon26_L05_Script.md` is created |
| Third round (your chat comments) | Upward/downward: the arrows draw themselves, and each example follows its arrow directly. Life cycle: all three arrows are one SVG of the same size, and the vertical gap between the rows is now 80 px. Schools tree: Veblen on entry, then three clicks (OIE in the strict sense → Evolutionary/Neo-Schumpeterian → the three traditions); each branch draws itself and its labels follow. New SCSS helpers `.draw` and `.late` |
| **Found by the way** | `portrait-acemoglu.jpg` showed James Robinson and `portrait-robinson.jpg` showed Acemoglu. The files are swapped back. The old deck had the order wrong, but its joint caption hid it |

### Image sources (G5)

| Image | Source found | On the slide |
|---|---|---|
| Veblen | Commons `Veblen3a.jpg`, public domain | yes |
| Commons | Commons `JohnCommons.jpg`, US Dept. of Labor, public domain | yes |
| Ayres | Commons `Clarence Edwin Ayres.jpg`, public domain | yes |
| Ostrom | Commons, Nobel Prize 2009 press conference (KVA-30), Holger Motzkau, CC BY-SA 3.0 | yes |
| Williamson | Commons, Nobel Prize 2009 press conference (KVA-42), Prolineserver (Holger Motzkau), CC BY-SA 3.0 | yes |
| Nogales fence | Commons `Mexican-American border at Nogales.jpg`, Sgt. 1st Class Gordon Hyde (US Army), public domain | yes |
| AJR illustration | Nobel Prize Outreach, illustration Niklas Elmehed | yes |
| Schumpeter, Coase, North | **not found.** Commons has similar but different photos (Coase b&w by U Chicago Law School, attribution licence; North by UNU-WIDER, CC BY 2.0; Schumpeter, public domain) | "sources to be added" |
| Acemoglu, Robinson, Waller | **not found** on Commons; probably press or university photos | "sources to be added" |
| Korea map, Nogales map | **not found.** They look like commercial or news graphics (the Nogales map is a Google-style map) | "sources to be added" |
| North Korea village, Seoul skyline | **not found** on Commons | "sources to be added" |

Nothing has been replaced silently. For the not-found images, either tell me
where they came from, or say `replace` and I'll swap in the closest Commons
image (all three portraits listed above have clean alternatives).

---

## 0. What was done

- **`content/material/slides/DevEcon26_L05_Institutions-I.qmd`** is the new
  reveal deck. It has 18 slides, as in the PDF. Front matter, SCSS theme and
  divider style follow L02/L03.
- **`content/material/slides/euf-slides.scss`** has a new block at the end,
  "added for L05/L06". It adds layout classes the earlier decks did not need:
  - `.subhead`: the master's bold subtitle under a topic title
  - `.iquote`: inline quotations
  - `.imgrow` / `.pic`: rows of captioned portraits
  - `.flow`: box-and-arrow chains
  - `.cycle`: the four-box life cycle
  - `.gridspan`, `.grid5`, `.grid3 .sm`: the centre label, five-across and
    compact box grids
  - coloured `.cap` variants
  - `section.dense`: tighter list spacing on text-heavy slides; see G2

  It is all additive, so L02/L03 render unchanged.
- **`content/material/slides/assets/`** has 16 new images, extracted from
  `_keynote/DevEcon25_L05_Institutions-I.key` and re-saved as JPEG without
  upscaling:
  - `puzzle-*.jpg` (5): the Korea/Nogales collage, shared with L06
  - `portrait-*.jpg` (11): Veblen, Commons, Ayres, Schumpeter, Ostrom, Coase,
    North, Williamson, Acemoglu, Robinson, and an unnamed portrait for the
    radical tradition (see OI-3)
- **No placeholders were needed.** Every picture on the old slides was in the
  Keynote package.
- **Nothing on the website has changed.** `s_05_Institutions1.qmd` still says
  `<!-- slides: pending -->`, and the old PDF is untouched.
  
## 0. My own suggestions

- DEvelopment puzzle: 3 Korea pics - click - Two Nogales pics - click - the three lines of text separated by clicks
- Influential defeinitions: separated by clicks
- Examples: Box only after click at the end
- Two competing paradigms: can you do a line break before "social embeddedness"
- Two paradigms: I want this table to develop click by click: always first the entry in the OIE colums (fix also the typo in the header), then the entry in the NIE column
- Slide 6: Make it two columns, then you can recover the larger font size
- After slide 11: create a new slide illustrating the upward and downward effects via a diagram, with animations, to make this more tractable
- Institutional life cycle: boxes should come click by click, arrows come with boxes to which they point to
- An Evolutionary appraoch: split into two slides, one for each of the two level one bullets and the last level one on the second slide as well; then make second level to first level bullets and add examples if possible
- From old to new: pictures and names should come click by click
- Four traditional foci should also come click by click


## A. Things I changed while converting (for your confirmation)

| # | What | Why | How to implement |
|---|---|---|---|
| A1 | **Term paper dates (slide 2):** deadline changed from "November 22, 16:00 CET" to **"November 1, 16:00 CET"**. The two registration deadlines ("until November 8" for the *Vorleistung*, "until December 1st" for the exam) are now **"until [date TBC]"** | The take-home is due 1 November 2026 according to `SeminarDescription.qmd`. I found no 2026 source for the time of day or the two registration deadlines. The old dates would be wrong, so I left visible gaps rather than guess. **Please give me the three missing items:** time, *Vorleistung* registration and exam registration. Also note that the old Vorleistung deadline (8 Nov) came *after* the new submission date | Vorleistung already passed, so they should be registered. Regarding exam I do not know, just ask them to check themselfes. Adjust everything to allw submission until November 4 |
| A2 | Title slide: "Development Economics, Lecture 5" is joined to the subtitle ("Theoretical Foundations — Development Economics, Lecture 5"). The affiliation is now L03's ("Department of Pluralist Economics, Europa-Universität Flensburg"). The JKU/ICAE affiliation and the web/social/email line are dropped | Quarto's title slide has a single subtitle field, and L02/L03 already dropped the second affiliation and the contact line. Say so if you want them back | yes|
| A3 | The section dividers are numbered 01–03 in the L02/L03 style. The Keynote dividers were unnumbered | House style; the divider wording is unchanged |yes |
| A4 | Slides 6, 7, 11 (and the requirements list on 2) carry `{.dense}`: smaller type and tighter spacing | The house bullet spacing (1.2em, generous gaps) cannot hold the Keynote bullet count on these slides. See G2 | yes, see also specific comments on the slides|

## G. Global suggestions

| # | Topic | Proposed | How to implement |
|---|---|---|---|
| G1 | **Too abstract (your concern from last year).** The deck has 14 content slides and no concrete development case after slide 3. Definitions, two paradigms, a schools tree, four foci: students meet the vocabulary but never see it work | Bring the **Nogales/Korea puzzle back at the end** and make each tradition answer it, e.g. a closing slide "How would OIE and NIE explain Nogales?". Attach **one development example to each of the four NIE foci** (see B13). Turn the **life cycle (slide 12) into a 5-minute pair exercise** (see B10). That uses the slack this short deck has (G3) | can you find publications representative for each tradition on the same case, which could aid the analysis? i would like to lean towards published material in the applications; make suggestions in the chat first before chaning the slides |
| G2 | **Text density.** Four slides needed `.dense` to fit at house type size | Treat `.dense` as a to-do list. The candidates for moving to the script are the Veblen biography (B8), the methodological bullets on slide 11 (B9) and the examples list on slide 6 (B5). Once those move, `.dense` can go | see my comments above. |
| G3 | **Length.** 18 slides for 90 minutes is light, compared with 34 for L06 next week. The Overview (slide 4) also lists all six topics, four of which are next week's | Either use the time for the exercise(s) in G1, or move the four NIE foci and the Acemoglu/Robinson material forward from L06. That would cut L06's recap slides 4–5 | yes, get them back here as an outlook. |
| G4 | **Assertion titles.** L02/L03 use claims as titles ("Income is a means. Today is about the end"); this deck uses topics ("Institutional economics"). Several titles repeat ("What are institutions?" ×2, "Institutional economics" ×2) | Optional and independent of everything else. Proposed titles are given in the **Proposed** column where they help; leave them out with `no` | |
| G5 | **Image credits.** None of the 16 images carries a source line; the Keynote deck had none. L03 puts photographer and licence in a `.source` line on every slide with a portrait | Let me look up the origin and licence of each image, mostly Wikimedia Commons, and add `.source` lines. Replace any I cannot clear with a Commons alternative |yes, look up the sources, but do not replace silently. keep them but let me know. |
| G6 | **Portrait style.** The portraits are kept as in Keynote: mixed colour and greyscale, mixed crops. L03 uses square, greyscale portraits (`img.portrait`) | Convert them all to square greyscale for a uniform look across decks | yes |
| G7 | **Typos are kept verbatim** (rows tagged *typo* in B) | One `yes` on this row fixes all of them | yes |
| G8 | **Builds.** `incremental: true` is inherited from L02/L03, so every list builds bullet by bullet. The PDF does not show whether the Keynote deck had builds | Keep it, or mark slides with long lists (e.g. 6) `.nonincremental` | yes |
| G9 | **No citations / reference slide.** Authors are given in plain text ("Douglass North (1990)"). L03 cites with `@key` and ends on a References slide | Convert to `[-@key]` and add a References slide. `hodgson2006` exists; **North (1990)** and **Calvert (1995)** need new bib entries | yes |
| G10 | **No "Before next week" slide**, unlike L03 | Add one: the mandatory reading Hodgson [-@hodgson18], the optional exercise on the website, and a pointer to L06 | yes |

## B. Slide by slide

| # | Slide | Tag | Now | Proposed | How to implement |
|---|---|---|---|---|---|
| B1 | **2** Digression: the term paper | check | Essay question, "Word count: 1000 - 1200 words" | Confirm that the **question** is the 2026 one. `SeminarDescription.qmd` says "a 1000 words essay"; this slide says 1000–1200. One of the two needs to change | yes. 1000 - 1200 |
| B2 | **3** The Development Puzzle | wording | "Institutional economics pretends to have the answer…." | In English *pretends* means "falsely claims", which is stronger than the German *vorgeben*. If the irony is intended, keep it. Otherwise: "Institutional economics claims to have the answer…". The website abstract has the same sentence, misspelt "pretents" | claims |
| B3 | **4** Overview | structure | Six items, four of them next week's | Mark the first two as "today" and the rest as "next session", or show only today's two (see G3) | grey out the ones for next week and verify they indeed come |
| B4 | **5** What are institutions? / Influential definitions | abstract | Three definitions side by side | Add a question as a `.fragment`: **"Which definition belongs to which tradition?"** Calvert's equilibrium view is the NIE game-theoretic reading, Hodgson's is OIE. Slide 7 then answers it. Title: **"Three definitions, and they do not agree"** | no |
| B5 | **6** What are institutions? / Examples | script | Nine bullets in three groups | Keep the three group headings on the slide and say the examples aloud, or keep two examples per group. Title: **"Institutions range from contracts to the whole economic structure"** | |
| B6 | **7** Institutional economics / Two competing paradigms | typo + content | "Economcis" (×2); "transactions costs"; portraits without names | "Economics"; "transaction costs". **Name the portraits**: students cannot tell who is who. Also check the line-up. **Schumpeter** is usually counted as evolutionary/neo-Schumpeterian rather than OIE (as on your own slide 13), and **Ostrom** is often read as close to NIE (Bloomington school) | yes, and put Schumpeter/Ostrom in the center in between the two schools|
| B7 | **8** Two competing paradigms - an (simplistic?) overview | typo | "an (simplistic?)", "Original instituionalism", "New Institutional Economcis", "equilibriua" | "a (simplistic?)", "Original institutionalism", "New Institutional Economics", "equilibria" | yes |
| B8 | **10** The beginning of OIE | script | Four biographical bullets (immigrant family, New School, …) | Keep only the two books on the slide and say the biography aloud. Also: "New School **of** Social Research" → "New School **for** Social Research", the institution's name. The Veblen portrait is only 200×262 px and is shown at 400 px height, so it looks soft; replace it with a higher-resolution Commons version | yes, but keep all bullets |
| B9 | **11** An Evolutionary Approach | script / abstract | Seven bullets of methodological vocabulary (cumulative causation, selection, systemist, …) | This is the most abstract slide in the deck. Keep the three bold concepts, and give one example each in the script: conspicuous consumption, path dependency (e.g. QWERTY), upward/downward causation | yes, but also do the illustration i suggest above |
| B10 | **12** Institutions and their life cycle | typo + exercise | "Obsolent/degenerated institution" | "Obsolete/degenerated institution". **Exercise (G1):** pairs pick one institution they know (from home, the university, development policy) and place it on the cycle. 5 minutes, using the timer from L03 | yes |
| B11 | **13** Different schools of evolutionary economics | image | Radical tradition portrait unnamed (see OI-3) | Add names under all four portraits, as on slide 15 | yes |
| B12 | **15** From old to new (?) | ok | Five portraits with captions | Ostrom (Nobel 2009, with Williamson) sits on slide 7 but not here. Confirm that this is intended | yes |
| B13 | **16** The four traditional foci of NIE | abstract | Four definitional boxes | Give each box one development case, as a `.fragment` or in the script. **Transaction costs:** mobile money in Kenya (Jack & Suri 2014). **Property rights:** land titling in Peru (Field 2007). **Incomplete contracts:** sharecropping. **Principal–agent:** teacher absence and camera monitoring (Duflo, Hanna & Ryan 2012). All four need bib entries. Title: **"NIE asks one question four times: what does a rule save?"** | yes, but explain to me what i should say on this slide, i do not fully understand your points |
| B14 | **18** Summary | structure | "Next week:" with two items | Keep. Add the Nogales question from G1 as the last bullet, so that next week opens with the same puzzle (L06 slide 2 already does) | yes |

## C. Open issues — decisions I could not make

| # | Issue | Options | Your decision |
|---|---|---|---|
| OI-1 | The deck is **not linked from the website**. `s_05_Institutions1.qmd` still carries `<!-- slides: pending -->` | (a) as with sessions 2 and 3: publish after the lecture with `./PublishSlides.command`, entering `05`; (b) publish now | a |
| OI-2 | The old PDF `DevEcon26-L05_Institutions-I.pdf` is still in `slides/` | (a) delete it once the reveal deck is final, as with L02/L03; (b) keep it | I will delete it myself once we finished |
| OI-3 | **Who is the radical-tradition portrait on slide 13?** (`portrait-radical.jpg`: bald, glasses, beard). I did not want to guess a name | Tell me the name and I add it as a caption plus credit IT IS WILLIAM WALLER | |
| OI-4 | Script file | Create `DevEcon26_L05_Script.md` once you have marked rows `script`, in the L02/L03 shape | |

## D. Before it goes live

- Fill the three gaps on slide 2 (A1).
- Re-render: `quarto render content/material/slides/DevEcon26_L05_Institutions-I.qmd`.
- Overflow was checked by screenshotting every slide at 1600×900 with all
  fragments shown: there is no overflow at present. Re-check after any
  `script`/`yes` round.
