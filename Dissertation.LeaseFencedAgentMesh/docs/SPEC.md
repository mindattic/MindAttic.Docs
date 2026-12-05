# Lease-Fenced Agent Mesh — Product specification

> The complete product, written down before it is built. `docs/RELEASE.md` says which part of it the milestone
> delivers. Ticket IDs are assigned when the manuscript's tickets are filed in this repo; until then
> the work is tracked under DNHA-T52.

## 1. Product definition
A dissertation manuscript: front matter, eleven chapters, references and a verification ledger, exported to PDF, Word
and Markdown and submitted.

## 2. Chapters
| # | Chapter | State |
|---|---|---|
| 01 | Introduction | placeholder |
| 02 | Literature review | drafted from research pass 1 (11 areas, 2.1 to 2.11) and gaps (2.12) |
| 03 | System model | moved from *Vision Down, Build Up* ch. 6 (6.1–6.4, 6.5.1, 6.5.6) |
| 04 | Coordination: leases, fencing, single writer | moved (6.5.2, 6.5.3) plus 4.3 |
| 05 | Membership and failure | placeholder |
| 06 | Pacing across machines | moved (6.5.5) plus 6.2 |
| 07 | Security and the overlay network | moved (6.5.4) plus 7.2 |
| 08 | Evaluation | moved (6.7) plus pre-registration TODO |
| 09 | Limitations | moved (6.6) |
| 10 | One interface on many machines | drafted from the M.ORCH-T2914 research pass (design only) |
| 11 | Conclusion | moved (6.8) |
| 80 | References | 17 moved + 3 re-used + 46 from the literature review + 14 for Chapter 10 |
| 90 | Appendix A: verification ledger | moved section A.1; literature review section A.2; interface-state sources section A.3 |

## 3. Change log
| Date | Change | Ticket |
|---|---|---|
| 2026-12-03 | Scaffolded; hardware chapter of *Vision Down, Build Up* moved in with its sources | DNHA-T52 / DNHA-T54 |
| 2026-12-03 | Moved out of the Dissertations monorepo into its own repo, Dissertation.LeaseFencedAgentMesh, like every other dissertation (title still to be settled); research log added | DNHA-T56 |
| 2026-12-04 | Chapter 10 added: replicating operator interface state across the mesh (design, cited); Conclusion renumbered 11 | M.ORCH-T2914 |
