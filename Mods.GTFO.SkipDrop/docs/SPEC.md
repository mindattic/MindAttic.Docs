# Mods.GTFO.SkipDrop — Product specification

> The complete product, written down before it is built (owner, 2026-11-30, MAT-T360). Every epic, feature and
> story the finished product will have is listed here, built or not. The ticket tree mirrors this file one to one:
> every ID below is a ticket. Nothing gets built unless it is here, and anything taken out of here is closed wont-do
> in the tree. `docs/RELEASE.md` says which part of this the current milestone delivers.

## 1. Product definition
In `docs/ECOSYSTEM.md` (the workspace's source), this repo is a product in the Mods family, a standalone GTFO mod released on its own, outside the GTFO.EZ family.

GTFO.SkipDrop is a one-job BepInEx mod for GTFO: it skips the elevator drop's opening animation and shortens the
fall, then puts the game back. It is published on Thunderstore as GtfoSkipDrop at 20.0.0. The finished product: the
docs send players to the listing, and the owner confirms the skip on the current game build.

## 2. Scope boundary
### 2.1 In the product
- Skipping the opening animation, shortening the fall, restoring the game flag, drop timings in the log, a master switch.
### 2.2 Never in the product
- Any feature beyond skipping the drop.
- Joining the GTFO.EZ lockstep `/publish`.
- Open-ended bug hunts or soaks.

## 3. Users and roles
- **Player:** installs it from Thunderstore and drops into levels faster.

## 4. Requirements

### E1. Skip the drop — G.SD-T34 — built
#### F1.1 Fast drop — G.SD-T35 — built
- **S1.1.1 Skip the opening animation** — G.SD-T36 — built
  Acceptance: Given a level start, when the drop begins, then the pre-release sequence is skipped through `ElevatorRide.SkipPreReleaseSequence()`.
- **S1.1.2 Shorten the fall** — G.SD-T37 — built
- **S1.1.3 Game put back** — G.SD-T38 — built
- **S1.1.4 Drop timings in the log** — G.SD-T39 — built
- **S1.1.5 Master switch** — G.SD-T40 — built
#### F1.2 Published — G.SD-T41 — built
- **S1.2.1 v20.0.0 on Thunderstore** — G.SD-T22 — built. Evidence: 88b55bb.
- **S1.2.2 Developer build and package** — G.SD-T42 — built. Evidence: f32290a (`build.ps1`).

### E2. Players install from the listing — G.SD-T28 — MS-67
#### F2.1 Docs send players to the listing — G.SD-T29 — MS-67
- **S2.1.1 Try-it line points at Thunderstore** — G.SD-T30 — MS-67
  Acceptance: Given `docs/overview.md`, when read, then installing from https://thunderstore.io/c/gtfo/p/MindAttic/GtfoSkipDrop/ is the player path and `build.ps1` the developer path.
The milestone's owner sign-off (the skip works on the current game build) is a milestone check, not a ticket.

## 5. Non-functional requirements
- BepInExPack_GTFO on the current GTFO build; the game-wide fast-elevator flag is always restored.

## 6. Interfaces and dependencies
- **Platform (per `docs/ECOSYSTEM.md`):** shipping: its own `/publish` to Thunderstore; the plan: MindAttic.Tickets. It shares no code with the GTFO.EZ family, so it does not use Mods.GTFO.EZ.Shared.
- None in MindAttic; released on its own, not with the GTFO.EZ family.

## 7. Release sequence
1. **MS-67 — SkipDrop v20 on Thunderstore** (active): E2. This is the finished product.

## 8. Change log
| Date | Change to scope | Ticket |
|---|---|---|
| 2026-11-30 | Specification written from overview, BIBLE, RELEASE, code and ticket history | MAT-T399 |
| 2026-11-30 | MAT-T462 single-source pass: 1 renamed (G.SD-T29), 0 buckets dissolved, 0 requires added, 0 platform re-points | MAT-T474 |
| 2026-11-30 | Build-up comb: S1.2.2 filed as built for `build.ps1`, the one source file no story covered | MAT-T484 |
