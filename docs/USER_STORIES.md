---
codex: 1
project: MindAttic.Docs
code: MAD
layer: stories
status: living
updated: 2026-11-30
---
<!-- GENERATED from MindAttic.Tickets/data/Tickets.db by `tickets db render`. Do not edit: this file is rewritten from the database; change stories and tickets with the tickets CLI. -->

# MindAttic.Docs — User Stories
> ✅ done (shipped & tested) · 🟡 partial · ⬜ planned. Every ✅ cites the test.

## Priority backlog
_Nothing recorded yet._

## Tickets
> Permanent log of every change and fix — this repo's ticket system. Rows are append-only: never
> delete or reword one; only move its Status (open → closed / wont-do) and fill in Ref. Status is
> a word, not a glyph, so tickets don't count toward the story index. Keep this section last.

| ID | Date | Type | Status | Summary | Ref |
|---|---|---|---|---|---|
| MAD-T1 | 2026-11-30 | docs | closed | Start the permanent ticket log in the ticket database | — |
| MAD-T2 | 2026-11-30 | feature | closed | Every public MindAttic repo's README and docs gathered into one hub | built: 4440b00 (MAT-T351) |
| MAD-T3 | 2026-11-30 | feature | closed | Front page and docs of every public wip repo copied with links and images intact | built: 4440b00, cbf9081 |
| MAD-T4 | 2026-11-30 | feature | closed | As a reader, I want each repo's front page (docs/overview.md for pointer repos), so that the wiki opens on the real overview | built: cbf9081 (MAT-T355) |
| MAD-T5 | 2026-11-30 | feature | closed | As a reader, I want every docs page with working links and images, so that nothing is broken in the hub | built: tools/build-hub.ps1, 4440b00 |
| MAD-T6 | 2026-11-30 | feature | closed | Secret scan before any write; private repos never published | built: tools/build-hub.ps1 |
| MAD-T7 | 2026-11-30 | feature | closed | As the owner, I want every file scanned for credentials before it is written to the hub, so that no secret is published | built: tools/build-hub.ps1 |
| MAD-T8 | 2026-11-30 | feature | closed | As the owner, I want private repos left out of the hub, so that private work stays private | built: build stats show 14 private repos excluded |
| MAD-T9 | 2026-11-30 | feature | closed | The hub reflects a docs change within minutes, with a daily full rebuild | built: b4b9518 (MAT-T352) |
| MAD-T10 | 2026-11-30 | feature | closed | Only changed repos restaged; push, daily and on-demand triggers | built: b4b9518 |
| MAD-T11 | 2026-11-30 | feature | closed | As a writer, I want my docs change in the hub within minutes, so that the wiki is current | built: tools/docs-signatures.ps1, .github/workflows/docs.yml, b4b9518 |
| MAD-T12 | 2026-11-30 | feature | open | The hub documents itself, carries the source vision and covers every active public repo | — |
| MAD-T13 | 2026-11-30 | feature | closed | The hub's own build, settings and operations are documented and on the wiki | children done |
| MAD-T14 | 2026-11-30 | docs | closed | Write docs/overview.md, docs/architecture.md and docs/operations.md for build-hub.ps1, docs-signatures.ps1 and the workflow; make the hub include itself so https://mindattic.com/wiki/docs/index.php?title=MindAttic.Docs exists (404 on 2026-11-30) | 4439b4f |
| MAD-T15 | 2026-11-30 | feature | closed | The ecosystem vision and the waterfall are readable from the hub's front page | children done |
| MAD-T16 | 2026-11-30 | feature | closed | build-hub.ps1 copies the workspace docs/ECOSYSTEM.md and docs/waterfall/WATERFALL.md into the hub and links them from the hub front page, alongside the portfolio snapshot | 3911097 |
| MAD-T17 | 2026-11-30 | feature | closed | The build reports coverage so a missing public repo is seen | children done |
| MAD-T18 | 2026-11-30 | feature | closed | build-hub.ps1 lists public wip repos without a front page or docs in the build stats, and newly tagged repos (AssetForge, Dissertation.NestedHierarchyAbstraction) appear in the hub | 330753e |
| MAD-T19 | 2026-11-30 | feature | open | Owner accepts the hub | — |
| MAD-T20 | 2026-11-30 | chore | open | Owner hands-on: open the wiki front page, follow the ecosystem and waterfall links, search for a repo and accept the hub | — |
| MAD-T21 | 2026-11-30 | feature | wont-do | MS-165 check #1 (exists) fails: The wiki page MindAttic.Docs exists | build-up plan: covered by the milestone's own task MAD-T14 (hub docs reach the wiki page); the check passes when it is done (RN-T25, MAU-T34 precedent) |
| MAD-T22 | 2026-11-30 | feature | wont-do | MS-165 check #2 (exists) fails: The hub front page links ECOSYSTEM and the waterfall | build-up plan: covered by the milestone's own task MAD-T16 (ECOSYSTEM and waterfall linked from the front page); the check passes when it is done |
| MAD-T23 | 2026-11-30 | fix | closed | tools/build-hub.ps1 (Rebuild hub aggregation, MAT-T352, commit f1b64a3) deletes MindAttic.Docs' own docs/SPEC.md, RELEASE.md, overview.md and USER_STORIES.md that MAT-T476 wrote in 908c40a; the rebuild must leave the hub's own docs/ alone (or the hub's docs must live where the rebuild never writes), then restore them from 908c40a and land the two local MAT-T478 commits | e4f7966 (also landed MAT-T478 eee9ffb, a6ce385, eafa100, 747d7c7) |
| MAD-T24 | 2026-12-01 | feature | closed | As a reader, I want the hub's front page to show every public repo as a card grouped by the portfolio's categories, with the same groups in the top nav, so the whole ecosystem reads at a glance | 4440b00 (tools/build-hub.ps1 step 6, tools/hub-template/public/hub.css) |
| MAD-T25 | 2026-12-01 | chore | closed | Built membrane (R13, R17): tools/build-hub.ps1 is one pipeline joining E1 (aggregation, secret scan, homepage) and E2 (incremental restage) into one DocFX site | 4440b00, b4b9518 (tools/build-hub.ps1) |
| MAD-T26 | 2026-12-01 | chore | open | Abstract and rebuild the hub's secret scan: drop Protect-Secrets and its pattern table from build-hub.ps1 and call the owner repo's shared scanner in redact mode (one of three drifted copies, R35) | — |
| MAD-T27 | 2026-12-01 | feature | closed | Membrane of MAD-T12: the hub's own docs (MAD-T13), the source pages (MAD-T15) and the coverage report (MAD-T17) meet in one full rebuild and one front page; the owner's sign-off follows it | 2b6dbbf (full rebuild run 46659814464) |
| MAD-T28 | 2026-12-03 | fix | closed | Match the mindattic.com .ma-btn button look for hub cards: red outline, black back, no hover lift (section container, not a button) | — |
| MAD-T29 | 2026-12-03 | chore | open | Where a non-epic ticket filed without a parent is seated and flagged, so none enters the plan unseated; move its children to where they really belong | — |
| MAD-T30 | 2026-12-03 | chore | open | Where a non-epic ticket filed without a parent is seated and flagged, so none enters the plan unseated; move its children to where they really belong | — |
| MAD-T31 | 2026-12-04 | docs | open | Docs mirror names the old Orchestrator install path | — |
| MAD-T32 | 2026-12-13 | docs | closed | Hub guide: releasing an Android app on Google Play (from TrekUI's release), linked from the hub front page and overview | 7d38544; hub build 49168704824 staged MindAttic.Docs/docs/guides/PLAY_STORE_RELEASE_GUIDE.md and the front-page link |
| MAD-T33 | 2026-12-13 | docs | closed | Hub guide: taking Play store screenshots on emulators (all sections, demo mode, demo data, test one section first, the pitfalls found on TrekUI's v52 shots), linked from the hub and the Play guide | 01b7cab |
