# GTFO.SkipDrop — Release charter

> The one finish line this repo is working toward. Every open ticket in this repo sits under one of the epics
> below, and every epic is part of the milestone. Work that does not fit is out of scope until this milestone is
> reached (owner, 2026-11-27, MAT-T319).

## 1. What this is
A one-job GTFO mod that skips the opening elevator animation and shortens the drop.

## 2. The milestone: SkipDrop v20 on Thunderstore <a id="milestone"></a>
- **Milestone:** MS-67, "Mods.GTFO.SkipDrop v20 on Thunderstore"
- **Published means:** GtfoSkipDrop on Thunderstore (https://thunderstore.io/c/gtfo/p/MindAttic/GtfoSkipDrop/),
  live at 20.0.0.
- **The natural stopping point:** the mod already does its one job and is published. It is done once the
  README sends players to the listing and the owner confirms the skip on the current game build.

## 3. Done when (acceptance checks)
1. build — `src/GTFO.SkipDrop/GTFO.SkipDrop.csproj` builds clean with `build.ps1` on main.
2. exists — the Thunderstore listing MindAttic/GtfoSkipDrop.
3. signoff — installed from Thunderstore, a drop is skipped on the current game build.

## 4. Epics, in priority order
| Priority | Epic (ticket) | What it delivers | Features |
|---|---|---|---|
| 900 | G.SD-T28 Thunderstore listing current | Players install from the listing | G.SD-T29 README points at listing (990): G.SD-T30 |

## 5. Out of scope (not before this milestone)
- Any feature beyond skipping the drop.
- Joining the GTFO.EZ lockstep `/publish`.
- Open-ended bug hunts.

## 6. Current verified state
GtfoSkipDrop 20.0.0 is live on Thunderstore (API, 2026-11-27); v20 bump 88b55bb, README audit dfb7890.

## 7. Decision record
- 2026-11-27 — charter drafted from README/git log/tickets; Legion vote: Approve, plurality quorum reached,
  5 of 9 voters answered, consensus 1.0, no dissent.
- Triage (G.EZ-T147): 3 open → done 2 (T22, T23), duplicate 0, wont-do 1 (T27), kept 0, new tasks 1 (T30).
