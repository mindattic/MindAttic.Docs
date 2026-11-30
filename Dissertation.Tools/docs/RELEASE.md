# Dissertation.Tools — Release charter

> The one finish line this repo is working toward. Every open ticket in this repo sits under one of the epics
> below, and every epic is part of the milestone. Work that does not fit is out of scope until this milestone is
> reached (owner, 2026-11-27, MAT-T319).

## 1. What this is
Dissertation.Tools is the PowerShell toolkit and template that the two MindAttic dissertations share: scaffold,
export through MindAttic.Export, publish to `exports/` and the Pages article, count words by one rule, and keep a
source-verification ledger.

## 2. The milestone: Dissertation.Tools 1.0 <a id="milestone"></a>
- **Milestone:** MS-54, "Dissertation.Tools 1.0"
- **Published means:** not shipped as a package; a tagged `v1.0.0` on GitHub that both manuscripts
  (Dissertation.SyntheticExchangeTheory and Dissertation.ElenchusAtScale) use from `..\Dissertation.Tools`.
- **The natural stopping point:** the half-built Pages "Download" line is finished and committed, the README and
  DESIGN name the repos, URLs and ledger appendix as they are today, and the version both manuscripts use through
  submission is tagged. The toolkit then does everything the manuscripts need; anything new is a request from one
  of them.

## 3. Done when (acceptance checks)
Each line is also a `tickets milestone check` (build | exists | harness | signoff).
1. exists — a `v1.0.0` tag on main with `CHANGELOG.md`.
2. harness — `scripts\export.ps1 -Publish` in Dissertation.SyntheticExchangeTheory writes the Pages article with a
   Download line linking the PDF and Word copies.
3. signoff — the owner opens a manuscript's Pages article and downloads the PDF from it.

## 4. Epics, in priority order
| Priority | Epic (ticket) | What it delivers | Features |
|---|---|---|---|
| 900 | DT-T4 Publish pipeline | The Pages article links out to the downloadable formats | DT-T6 Pages download line (990) |
| 800 | DT-T5 Docs and 1.0 | Docs that match today's repos and a tagged 1.0 | DT-T7 Docs match the repos (890), DT-T8 1.0 tag (880) |

## 5. Out of scope (not before this milestone)
Ideas and systems deliberately left out. A new request that lands here is filed `proposed`, never approved
automatically.
- Rendering (MindAttic.Export owns it, including figures: M.EXPT-T32) and the Pages build (MindAttic.Agency's
  `docs-pages.yml`).
- A checker that verifies ledger levels automatically; the ledger stays a convention.
- Cross-platform (non-Windows PowerShell) support.
- Figure generation; SET's `scripts/figures/` stays SET-specific.
- Open-ended bughunts (DT-T3).

## 6. Current verified state
- Lifted out of SET as Provenance (07b922a, SET-T54), renamed to Dissertation.Tools (96a1365, 4e986fe); both
  manuscripts use it through their `scripts/export.ps1` shim.
- DT-T2's Download line is written but uncommitted in the working tree (`scripts/Academic.Common.ps1`
  `Get-AcademicGitHubRawBase`, `scripts/Publish-Exports.ps1`).
- README and DESIGN still name the old repos (`mindattic/SyntheticExchangeTheory`, `mindattic/ElenchusAtScale`)
  and old Pages URLs; DESIGN says SET's ledger is Appendix C (it is Appendix D) and SET's body is chapters 01–09
  (it is 01–10).
- No AGENTS.md until this charter (added with it).

## 7. Decision record
- 2026-11-27 — charter drafted from README/DESIGN/git log/working tree/tickets; Legion vote: **Approve**, 5 of 9 voters answering (plurality quorum reached, consensus 1.0 among them; 4 voters failed); dissent: none.
- Triage: 2 open → done 0, duplicate 0, wont-do 1 (DT-T3 bughunt), kept 1 (DT-T2, reworded to finish the uncommitted code); new 7 (2 epics DT-T4..T5, 3 features DT-T6..T8, tasks DT-T9..T10), all approved; MS-54 active with exists, harness and signoff checks.
- 2026-11-30 — MAT-T360 consolidation (MAT-T377): 8 open → done 0, superseded 0, wont-do 0, kept 8 (DT-T9 retargeted to docs/overview.md); spec: built 8, active 3, next milestones 0 stories. The full product and its Never list are in `docs/SPEC.md`; MS-54 is also the last milestone.
