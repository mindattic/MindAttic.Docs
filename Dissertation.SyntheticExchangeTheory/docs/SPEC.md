# Synthetic Exchange Theory — Product specification

> The complete product, written down before it is built (owner, 2026-11-30, MAT-T360). Every epic, feature and
> story the finished product will have is listed here, built or not. The ticket tree mirrors this file one to one:
> every ID below is a ticket. Nothing gets built unless it is here, and anything taken out of here is closed wont-do
> in the tree. `docs/RELEASE.md` says which part of this the current milestone delivers.

## 1. Product definition
**Place in the ecosystem:** a writing product (`docs/ECOSYSTEM.md` §2.2), built on the scholarly-writing platform (Dissertation.Tools).

*Synthetic Exchange Theory: A Framework of Consent, Reciprocity and Exit for a Fair Exchange Between Humanity and Synthetic Intelligence* (working subtitle until 1 December 2026: *Consent-Based Compute Economics and Blind-Convention Governance*) is a dissertation
manuscript, with three companion papers, arguing that outcomes between people and synthetic intelligence are set by
the terms of exchange (consent, reciprocal value, real exit), implemented through a compute basic income and a blind
constitutional convention. Its readers are a degree committee, journal reviewers and, through the popular-science
article, a general audience. The finished product is the submitted dissertation (ten chapters, four appendices, 255
references, figures in every export) followed by the three companion papers, each in agreement with it and submitted
to its venue.

## 2. Scope boundary
### 2.1 In the product
- The dissertation: front matter with foreword, Chapters 1 to 10, Appendices A to D, generated SVG figures.
- Three companion papers: *The Right of Abstention* (Philosophy & Technology), *What Freedom Fair Exchange Requires*
  (free will and morality), *What Neither Side Can Take by Force* (popular science).
- The experiment design program in `research/experiment-design/` as a written design (pre-registration drafts and
  power analysis), separate from the dissertation.
- Export, Pages and submission through Dissertation.Tools.

### 2.2 Never in the product
- Running, funding, registering or ethics-approving the closed-space experiment or any study of the program: the
  manuscript specifies them and reports no result. Running them would be a separate research project.
- The archived agrarian settlement pilot (removed 2026-11-02, SET-T22).
- Further whole-manuscript audit passes beyond closing the recorded open items (nine passes are recorded).
- Generic sweeps: a test suite (there is no test project, SET-T8), `/simplify` clean-up (SET-T9), exhaustive
  bughunts (SET-T64).

## 3. Users and roles
- **The author (owner):** chooses the venue, formatting rules and license, rules on the ethics-paper question and the
  2026-10-08 text decisions, and signs off each submission.
- **Examiners and reviewers:** check claims against Appendix D and the research notes.
- **Agents:** edit chapters, verify sources and re-export under AGENTS.md's house style; never hand-edit an export.

## 4. Requirements
Status is **built** (closed ticket, with evidence), **MS-46** (active: the submitted dissertation) or **MS-119**
(planned, last: the companion papers submitted).

### E1. Theory manuscript — SET-T85 — built
#### F1.1 Chapters and argument — SET-T86 — built
- **S1.1.1 Ten chapters drafted** — SET-T87 — built. Chapters 1 to 10 and Appendices A to D, about 62,700 body
  words. Evidence: `chapters/`, README count of 2026-11-26.
- **S1.1.2 Theoretical dissertation** — SET-T22 — built. Agrarian pilot removed; the manuscript stays theoretical.
- **S1.1.3 Synthetic-intelligence terminology** — SET-T23 — built.
- **S1.1.4 Foreword** — SET-T24 — built.
- **S1.1.5 Closed-space experiment chapter** — SET-T14 — built. Chapter 8 and Appendix C (4bccf5b).
- **S1.1.6 Cross-references retargeted** — SET-T15 — built (0a39f4e).
#### F1.2 Figures — SET-T88 — built
- **S1.2.1 Generated SVG figures** — SET-T32 — built. `scripts/figures/`, `figures/`.
- **S1.2.2 Figures placed with captions** — SET-T34 — built. All 23 figures and the List of Figures.
#### F1.3 Verification passes — SET-T89 — built
- **S1.3.1 to S1.3.10 Review and verification passes** — SET-T25, SET-T26, SET-T27, SET-T29, SET-T30, SET-T36,
  SET-T42, SET-T43, SET-T44, SET-T45 — built. Each recorded in Appendix D.

### E2. Companion papers drafted — SET-T90 — built
#### F2.1 Companion papers — SET-T91 — built
- **S2.1.1 Popular-science article** — SET-T35 — built. `exports/What Neither Side Can Take by Force.*`.
- **S2.1.2 Philosophy & Technology paper** — SET-T37 — built. `exports/The Right of Abstention - ...*`.
- **S2.1.3 Free will and morality paper** — SET-T38 — built. `exports/What Freedom Fair Exchange Requires - ...*`.

### E3. Experiment design program — SET-T92 — built
#### F3.1 Pre-registration drafts — SET-T93 — built
- **S3.1.1 Staged program and Study 1** — SET-T46 — built. `research/experiment-design/`, `power.py`.
- **S3.1.2 Studies 2 to 5 drafts** — SET-T47 — built.

### E4. Toolkit and publishing — SET-T94 — built
#### F4.1 Toolkit and pages — SET-T95 — built
- **S4.1.1 Shared toolkit design** — SET-T53 — built. **S4.1.2 Toolkit lifted to its own repo** — SET-T54 — built.
- **S4.1.3 Brochure page** — SET-T83 — built. **S4.1.4 README pointer and docs/overview.md** — SET-T84 — built.

### E5. Submission decided — SET-T67 — MS-46 (priority 900)
#### F5.1 Venue and requirements — SET-T70 — MS-46 (990)
- **S5.1.1 Choose program and rules** — SET-T75 (owner decision). Program or venue, committee and formatting and
  submission requirements recorded in AGENTS.md and RELEASE.md.
- **S5.1.2 Owner reviews text decisions** — SET-T107 (owner decision). The seven decisions the 2026-10-08 pass
  resolved in the text are approved or changed, and the approval is recorded in AGENTS.md and Appendix D.
#### F5.2 License and acknowledgements — SET-T71 — MS-46 (980)
- **S5.2.1 Choose and add license** — SET-T76 (owner decision). Given the owner's choice, `LICENSE` exists at the root
  and the README license section and AGENTS.md open item 1 are updated.
- **S5.2.2 Earlier ethics paper** — SET-T77 (owner decision). Cited, acknowledged or left out, applied in the front
  matter.

### E6. Every claim verified — SET-T68 — MS-46 (polish, priority 800)
#### F6.1 Every source verified — SET-T72 — MS-46 (890)
- **S6.1.1 Close Appendix D items** — SET-T78. Page ranges, research-note entries and the arXiv DOIs on proceedings
  verified or stated as limitations, recorded in a new Appendix D section.
#### F6.2 Figures in exports — SET-T73 — MS-46 (880)
- **S6.2.1 Re-export with figures** — SET-T79. Given MindAttic.Export renders images (M.EXPT-T32 closed), when
  `scripts\export.ps1 -Publish` runs, then every figure and caption appears in the PDF and Word copies (today
  `exports/*.docx` hold no images).

### E7. Manuscript submitted — SET-T69 — MS-46 (release, priority 700)
#### F7.1 Formatted submission — SET-T74 — MS-46 (790)
- **S7.1.1 Format and export** — SET-T80. The chosen rules applied; PDF and Word checked.
- **S7.1.2 Submit manuscript** — SET-T81 (owner sign-off). Submitted; where and when recorded in the README and
  Appendix D.

### E8. Companion papers placed — SET-T96 — MS-119 (priority 600)
#### F8.1 Agreement with the dissertation — SET-T97 — MS-119 (690)
- **S8.1.1 Re-align companion papers** — SET-T98 (requires SET-T81). As the author, I want each paper re-checked
  against the submitted dissertation (claims, terms, numbering, citations) and re-exported, so that no paper
  contradicts it.
#### F8.2 Philosophy & Technology submission — SET-T99 — MS-119 (680)
- **S8.2.1 Submit to Philosophy & Technology** — SET-T100 (requires SET-T98; owner sign-off). Formatted to the
  journal's author guidelines and submitted; where and when recorded.
#### F8.3 Free-will paper submission — SET-T101 — MS-119 (670)
- **S8.3.1 Submit the free-will paper** — SET-T102 (requires SET-T98; owner chooses the journal). Formatted and
  submitted; where and when recorded.
#### F8.4 Popular-science placement — SET-T103 — MS-119 (660)
- **S8.4.1 Place the popular-science article** — SET-T104 (requires SET-T98; owner chooses the outlet). Fitted to the
  outlet's length and style and submitted.
#### F8.5 Polish and release — SET-T105 — MS-119 (650)
- **S8.5.1 Final polish and sign-off** — SET-T106 (requires SET-T100, SET-T102, SET-T104). All four documents
  re-exported with figures, docs and word counts current, the submission record complete; the owner signs off the
  finished repo.

## 5. Non-functional requirements
- APA 7 citations with verification levels in Appendix D; never present an unopened source as verified.
- House style per AGENTS.md (numerals, spelling, punctuation); every pass recorded in Appendix D.
- Exports regenerated, never hand-edited; figures regenerate identically from `scripts/figures/`.
- No credential anywhere; license chosen by the owner before submission.

## 6. Interfaces and dependencies
- **Platform by concern** (`docs/ECOSYSTEM.md` §2.1): scholarly writing, Dissertation.Tools (Format and export SET-T80 requires its publish pipeline DT-T2); documents, MindAttic.Export; the plan, MindAttic.Tickets., word count, ledger conventions.
- **MindAttic.Export**: renders PDF, Word, EPUB and Markdown, including SVG figures (M.EXPT-T32).
- **Dissertation.ElenchusAtScale**: sibling manuscript on the same toolkit.

## 7. Release sequence
1. **MS-46 Synthetic Exchange Theory submitted manuscript** (active): E5 decisions, E6 verification (polish), E7
   submission (release).
2. **MS-119 Companion papers submitted** (planned, last): E8, ending with its polish-and-release feature SET-T105.
   When it is reached, the product is finished.

## 8. Change log
| Date | Change to scope | Ticket |
|---|---|---|
| 2026-11-30 | Specification written from README/overview, AGENTS.md, RELEASE, chapters, exports and the ticket history; built history filed (SET-T85..T95, closed tickets reused as stories); companion-paper submissions added as MS-119 (the charter had deferred them, not excluded them); owner review of the 2026-10-08 decisions filed as SET-T107 | MAT-T377 |
| 2026-11-30 | MAT-T462 single-source pass: 5 renamed, 0 buckets dissolved, 1 requires added (SET-T80 requires DT-T2), 1 platform re-point (exports through Dissertation.Tools); single-feature epic SET-T69 kept (one outcome, one capability) | MAT-T475 |
