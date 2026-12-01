# GTFO.CrashTestDummies — Project Bible

> Single source of truth for what GTFO.CrashTestDummies IS, is NOT, and the rules that keep it
> coherent. README says how to build and run it; this says how to think about it. The finish line
> lives in `docs/RELEASE.md`.

## 1. The one sentence <a id="CTD-§1"></a>
A BepInEx mod for GTFO that keeps up to 100 sleeping Strikers alive around you, spawned and
recycled out of sight, so you always have targets while testing other mods.

## 2. The product promise <a id="CTD-§2"></a>
- A hundred sleeping targets 10–100 m away on drop, more past every alarm door and a steady trickle.
- Nothing pops in or out where any player can see.
- It manages itself: a population cap of 100, cleanup of untouched old dummies, and a framerate
  guard that recycles unseen dummies when FPS drops below 45.
- One config line switches it off.

## 3. What it is NOT <a id="CTD-§3"></a>
- Not a difficulty or content mod; no Insert/Delete toggles (dropped in v17 with the
  GTFO.EZ.Shared submodule).
- Not part of the GTFO.EZ lockstep `/publish`.

## 4. Architecture canon <a id="CTD-§4"></a>
```
 Plugin.cs ── each feature's own Bind ── LevelPatches / LevelRoutines (host only, level-scoped, CoroutineSafety)
   ├─ EnemySpawner (drop scatter)   ├─ DoorAmbush (alarm doors)   ├─ AmbientSpawner (every 60 s)
   ├─ Visibility (hidden from every player)
   ├─ EnemyCleanup (every 30 s)     └─ PerformanceGuard (every 5 s)
   (AmbientSpawner, EnemyCleanup and PerformanceGuard each supply one pass to LevelLoop)
 GTFO.CrashTestDummies.Core (pure, tested: DummySelector, SpawnGate, SpawnPicker)
```

## 5. The Laws <a id="CTD-§5"></a>
Inherits `MindAttic.HouseRules.md` by reference.
1. <a id="CTD-LAW-1"></a> Host only: only the host spawns or recycles enemies.
2. <a id="CTD-LAW-2"></a> Never spawn or despawn where any player can see.
3. <a id="CTD-LAW-3"></a> The mod must never be the reason the game chugs (cap plus performance guard).
4. <a id="CTD-LAW-4"></a> Every routine stops at level end and survives a checkpoint reload.

## 6. Verified state <a id="CTD-§6"></a>
GtfoCrashTestDummies 20.0.0 is live on Thunderstore (API, 2026-11-27).

## 7. Active frontier <a id="CTD-§7"></a>
See `docs/RELEASE.md`.

## 8. Quality bar <a id="CTD-§8"></a>
Builds clean with `build.ps1`; Core tests cover selection and gating logic; the log shows the
plugin loaded and dummies spawn on drop.

## 9. Glossary <a id="CTD-§9"></a>
- **Dummy** — a sleeping Striker spawned by this mod.
- **Population cap** — at most 100 of this mod's dummies alive at once.
