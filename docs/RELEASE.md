---
layer: release
status: living
---
# MindAttic.Docs — Release charter

> The one finish line this repo is working toward (MAT-T319 rule; written by MAT-T476).

## 1. What this is
The content half of the MindAttic documentation hub: every public, active repo's docs gathered for the wiki.

## 2. The milestone: MindAttic.Docs 1.0 {#milestone}
- **Milestone:** MS-165, "MindAttic.Docs 1.0: the hub explains the whole ecosystem"
- **Published means:** this repo's `main`, synced into https://mindattic.com/wiki/docs/ every 15 minutes.
- **The natural stopping point:** aggregation and fast rebuilds are built; 1.0 adds the hub's own docs, the source
  vision and waterfall, and a coverage report, so the wiki explains the whole ecosystem.

## 3. Done when (acceptance checks)
1. exists — the wiki page `MindAttic.Docs`.
2. exists — the hub front page links ECOSYSTEM and the waterfall.
3. signoff — the owner opens the hub, follows those links and finds a repo by search.

## 4. Epics, in priority order
| Priority | Epic (ticket) | What it delivers | Features |
|---|---|---|---|
| 900 | MAD-T12 The hub explains the whole ecosystem | Self-documented hub with the source vision and coverage | MAD-T13 (990), MAD-T15 (980), MAD-T17 (970), MAD-T19 Polish and release 1.0 (960) |

## 5. Out of scope (not before this milestone)
Permanent exclusions are in `SPEC.md` §2.2.

## 6. Current verified state
Last build: 79 repos, 748 pages, 14 private repos excluded (README). Incremental rebuild landed in b4b9518 (MAT-T352).

## 7. Decision record
- 2026-11-30 — MAT-T476 consolidation: 0 open before (the repo was not in the ticket database); built work recorded
  as 2 closed epics, 5 stories; 1 open epic with 4 features and 4 tasks; one milestone, the finished product.
