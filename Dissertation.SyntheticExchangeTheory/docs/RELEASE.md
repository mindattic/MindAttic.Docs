# Synthetic Exchange Theory — Release charter

> The one finish line this repo is working toward. Every open ticket in this repo sits under one of the epics
> below, and every epic is part of the milestone. Work that does not fit is out of scope until this milestone is
> reached (owner, 2026-11-27, MAT-T319).

## 1. What this is
*Synthetic Exchange Theory: Consent-Based Compute Economics and Blind-Convention Governance* is a dissertation
manuscript arguing that outcomes between people and synthetic intelligence are set by the terms of exchange
(consent, reciprocity, exit), implemented through a compute basic income and a blind constitutional convention.

## 2. The milestone: Synthetic Exchange Theory, submitted manuscript <a id="milestone"></a>
- **Milestone:** MS-46, "Synthetic Exchange Theory submitted manuscript"
- **Published means:** the manuscript, formatted to the chosen program's or venue's requirements and under a chosen
  license, is submitted, and its final PDF, Word and Markdown (with figures) are in `exports/` and on the Pages site.
- **The natural stopping point:** the text is already complete (ten chapters, four appendices, 255 references).
  What is left is the owner's submission decisions (program or venue, formatting rules, license, whether the
  earlier ethics paper is cited), closing or stating the open verification items in Appendix D, getting the
  generated figures into the exports, and formatting and submitting. That turns a finished draft into a submitted
  dissertation, and nothing more is needed for it to be done.

## 3. Done when (acceptance checks)
Each line is also a `tickets milestone check` (build | exists | harness | signoff).
1. exists — `LICENSE` at the repo root.
2. exists — `exports/Synthetic Exchange Theory.pdf` holds the final export, figures included.
3. signoff — the owner confirms the manuscript was submitted, naming where and when.

## 4. Epics, in priority order
| Priority | Epic (ticket) | What it delivers | Features |
|---|---|---|---|
| 900 | SET-T67 Submission decisions | Program or venue, formatting rules, license and the ethics-paper question settled | SET-T70 Venue and requirements (990), SET-T71 License and acknowledgements (980) |
| 800 | SET-T68 Final verification | Open Appendix D items closed or stated; figures reach the exports | SET-T72 Open verification items (890), SET-T73 Figures in exports (880) |
| 700 | SET-T69 Submission | Manuscript formatted, exported, published and submitted | SET-T74 Formatted submission (790) |

## 5. Out of scope (not before this milestone)
Ideas and systems deliberately left out. A new request that lands here is filed `proposed`, never approved
automatically.
- Running, funding, registering or ethics-approving the closed-space experiment (Chapter 8, Appendix C) or any
  study in `research/experiment-design/`; the manuscript specifies them and reports no result.
- Submitting the companion papers (Philosophy & Technology, free will and morality, popular science); they follow
  the dissertation and must stay in agreement with it, but their submission is not this milestone.
- Reintroducing the archived agrarian pilot.
- Further full-manuscript audit passes beyond closing the recorded open items: nine passes are recorded.
- Generic sweeps: "run the full suite" (SET-T8, there is no test project), "/simplify" clean-up (SET-T9),
  exhaustive bughunt (SET-T64).

## 6. Current verified state
- Complete manuscript, about 62,700 body words (counted 26 November 2026, README); closed-space experiment joined
  as Chapter 8 with its protocol as Appendix C (4bccf5b, 0a39f4e); exports regenerated to V35.
- Nine review and verification passes recorded in Appendix D; open verification items listed at the end of D.10.
- Figures are generated (`scripts/figures/`) and placed in the chapters, but MindAttic.Export drops Markdown images,
  so the PDF and Word exports carry no figures until M.EXPT-T32 lands.
- No license; degree program, institution, committee and formatting requirements unknown (AGENTS.md open items).

## 7. Decision record
- 2026-11-27 — charter drafted from README/AGENTS.md/ledger/git log/tickets; Legion vote: **Approve**, 9 of 9 voters (plurality quorum reached, consensus 1.0); dissent: none.
- Triage: 4 open → done 1 (SET-T10, 0a39f4e), duplicate 0, wont-do 3 (SET-T8, SET-T9, SET-T64), kept 0; new 15 (3 epics SET-T67..T69, 5 features SET-T70..T74, 7 tasks SET-T75..T81; SET-T79 requires M.EXPT-T32), all approved; MS-46 active with two exists checks and a signoff.
- 2026-11-30 — MAT-T360 consolidation (MAT-T377): 15 open → done 0, superseded 0, wont-do 0, kept 15; new SET-T107 (owner reviews the 2026-10-08 text decisions, under SET-T70); spec: built 27, active 8, next milestones 6 stories (MS-119 companion papers submitted, epic SET-T96 at 600, after SET-T81). The full product and its Never list are in `docs/SPEC.md`; the companion-paper item in §5 is now MS-119, the rest of §5 is permanent.
