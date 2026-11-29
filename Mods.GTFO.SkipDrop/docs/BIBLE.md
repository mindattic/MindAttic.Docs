# GTFO.SkipDrop — Project Bible

> Single source of truth for what GTFO.SkipDrop IS, is NOT, and the rules that keep it coherent.
> README says how to build and run it; this says how to think about it. The finish line lives in
> `docs/RELEASE.md`.

## 1. The one sentence <a id="GSD-§1"></a>
A BepInEx IL2CPP plugin for GTFO that skips the opening elevator animation and shortens the fall at
the start of every expedition.

## 2. The product promise <a id="GSD-§2"></a>
- You reach the level as fast as the game can build it, with no skip button to hold.
- One job and nothing else: the config holds a single on/off switch.
- Safe across game updates: if the hooked elevator code is renamed, it logs an error and leaves the
  drop alone.

## 3. What it is NOT <a id="GSD-§3"></a>
- Not part of the GTFO.EZ lockstep `/publish` (it shares the vN number scheme only).
- Not a level-generation speed-up: level generation time is the floor.

## 4. Architecture canon <a id="GSD-§4"></a>
```
 Plugin.cs
   ├─ calls ElevatorRide.SkipPreReleaseSequence() (the in-game skip)
   ├─ removes forced minimum fall time, release wait and engine delay; brake 0.1 s
   ├─ turns the game's fast-elevator flag on for the drop, restores it after
   └─ logs "Drop took N.Ns." and a per-phase breakdown
```
Projects: `src/GTFO.SkipDrop`, `tests/GTFO.SkipDrop.Tests`, `package/` (manifest name `GtfoSkipDrop`).

## 5. The Laws <a id="GSD-§5"></a>
Inherits `MindAttic.HouseRules.md` by reference.
1. <a id="GSD-LAW-1"></a> Put the game back the way it was: the fast-elevator flag is restored after every
   drop, including one cut short.
2. <a id="GSD-LAW-2"></a> Fail safe: a missing hook logs and leaves vanilla behaviour.
3. <a id="GSD-LAW-3"></a> No features beyond the drop.

## 6. Verified state <a id="GSD-§6"></a>
GtfoSkipDrop 20.0.0 is live on Thunderstore (API, 2026-11-27).

## 7. Active frontier <a id="GSD-§7"></a>
See `docs/RELEASE.md`.

## 8. Quality bar <a id="GSD-§8"></a>
Builds clean with `build.ps1`; a drop is skipped and the log shows `Drop took N.Ns.`.

## 9. Glossary <a id="GSD-§9"></a>
- **Drop** — the elevator ride from the lobby into the level.
