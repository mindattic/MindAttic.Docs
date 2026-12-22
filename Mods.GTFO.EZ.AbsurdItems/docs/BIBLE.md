# GTFO.EZ.AbsurdItems — Project Bible

> Single source of truth for what GTFO.EZ.AbsurdItems IS, is NOT, and the rules that keep it
> coherent. README says how to build and run it; this says how to think about it. The finish line
> lives in `docs/RELEASE.md`.

## 1. The one sentence <a id="GAI-§1"></a>
A GTFO.EZ companion mod that changes items and pickups: artifact buffs, Halo 3 Frag and Plasma
Grenades, an overheal Stim Pack, and loot made of a few small kits.

## 2. The product promise <a id="GAI-§2"></a>
- Artifacts buff whoever picks them up for the rest of the level, announced to the team.
- New consumables are thrown or used instantly and synced to every player.
- Every feature has its own switch; `[0. Mod] Enabled` turns the whole mod off.
- In someone else's lobby the loot settings are the host's (HostLevelSettings).

## 3. What it is NOT <a id="GAI-§3"></a>
- Not a difficulty mod (GTFO.EZ) or a weapons mod (GTFO.EZ.AbsurdWeapons).
- Not merged into GTFO.EZ: it stays its own repo, plugin and config, but GTFO.EZ installs it as a
  Thunderstore dependency.

## 4. Architecture canon <a id="GAI-§4"></a>
```
 Plugin.cs ── DataBlocks (items 1203 Frag, 1204 Stim, 1205 Plasma, always registered)
   ├─ ArtifactBuffs / ArtifactGlow / Breadcrumbs
   ├─ Grenades / HaloGrenade / GrenadePanic / GrenadeBlast   (Pure/HaloGrenades.cs constants)
   ├─ StimPack
   ├─ ConsumablesAreKits (+ KitLoot)
   └─ HostLevelSettings (host's [Loot] values, handed over by GTFO.EZ)
 external/GTFO.EZ.Shared (SharedOwner, InfiniteToggles, MessageHelper, RemoteEvents, Blast, OwnPlayer, DataBlockCopy)
```
### 4.1 Projects
`src/GTFO.EZ.AbsurdItems` (plugin, `Pure/` formulas), `tests/GTFO.EZ.AbsurdItems.Tests`, `package/`.
### 4.2 Domain nouns
Artifact (Bold, Aggressive, Muted), kit, Loot Mix, Frag Grenade, Plasma Grenade, Stim Pack.
### 4.3 Key verbs
Register items, re-run kit loot with the host's values, broadcast throw/stick/detonate events,
announce artifact pickups and the team tally.

## 5. The Laws <a id="GAI-§5"></a>
Inherits `MindAttic.HouseRules.md` by reference.
1. <a id="GAI-LAW-1"></a> Items are registered whatever their `Enabled`; `Enabled` only controls spawning.
2. <a id="GAI-LAW-2"></a> GTFO.EZ compatibility: explicit Harmony ordering by GUID on shared patch targets,
   no colliding config keys, and a version bump is flagged so GTFO.EZ's dependency pin follows.
3. <a id="GAI-LAW-3"></a> Shared code changes in GTFO.EZ.Shared, then the submodule moves.
4. <a id="GAI-LAW-4"></a> Releases go out in lockstep with the GTFO.EZ family.

## 6. Verified state <a id="GAI-§6"></a>
GtfoEZAbsurdItems 21.0.0 is live on Thunderstore (API, 2026-11-27) and pinned by GtfoEZ 21.0.0.

## 7. Active frontier <a id="GAI-§7"></a>
See `docs/RELEASE.md`: the v22 family release.

## 8. Quality bar <a id="GAI-§8"></a>
Builds clean with `build.ps1`; the feature has a switch; it matches across host and clients;
`package/README.md` and the CHANGELOG describe it.

## 9. Glossary <a id="GAI-§9"></a>
- **Kit** — a small health, tool or ammo pack with 1–2 charges, replacing mixed consumables.
- **Loot Mix** — adds grenades and stims to the kit loot.
