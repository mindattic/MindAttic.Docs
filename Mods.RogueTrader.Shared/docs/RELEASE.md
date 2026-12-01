# Mods.RogueTrader.Shared — Release charter

> The one finish line this repo is working toward. Every open ticket in this repo sits under one of the epics
> below, and every epic is part of the milestone. Work that does not fit is out of scope until this milestone is
> reached (owner, 2026-11-27, MAT-T319).

## 1. What this is
Shared MSBuild setup and source helpers that MindAttic's Rogue Trader mods (Overwatch, Brevity) compile into
their own assemblies.

## 2. The milestone: Shared 1.0.0, both mods building on it <a id="milestone"></a>
- **Milestone:** MS-81, "Shared 1.0.0 baseline"
- **Published means:** not shipped — a finished internal source library, tagged `v1.0.0` on GitHub, that both
  mods build against from a sibling checkout.
- **The natural stopping point:** the build kit already catches the three Owlcat-mod traps and packages both
  mods. Once both consumers are confirmed to build on it, the README names the current repos, and the commit is
  tagged, it is done: new helpers come only when a second mod needs them.

## 3. Done when (acceptance checks)
1. build — `dotnet build -c Release` of Overwatch's `src/RogueTrader.Overwatch` and Brevity's `src/BrevityMod`
   and `tools/DialogueExport` builds clean against Shared's main.
2. exists — the `v1.0.0` tag on mindattic/Mods.RogueTrader.Shared.

## 4. Epics, in priority order
| Priority | Epic (ticket) | What it delivers | Features |
|---|---|---|---|
| 900 | RTS-T16 Shared 1.0.0 baseline | Verified consumers, current docs, a tag | RTS-T17 Consumer build check (990), RTS-T18 README current (980) |

One epic: the library is functionally done. The complete product is in [SPEC.md](SPEC.md); this milestone
finishes it.

## 5. Out of scope (not before this milestone)
Permanent rejections (a DLL or NuGet package, single-mod helpers, bughunt passes) are on SPEC.md's **Never in the
product** list. Nothing is deferred: MS-81 is the finished product.

## 6. Current verified state
- Game paths, references, release packaging and the three Owlcat-mod build checks are in place
  (RTS-T4, RTS-T5, RTS-T9); runtime helpers `ModLog`, `Sprites`, `LocalizationOverlay`; tool helper
  `BlueprintArchive` (bughunt fixes RTS-T8).
- 2026-11-30 — MS-81 reached: Overwatch `src/RogueTrader.Overwatch`, Brevity `src/BrevityMod` and
  `tools/DialogueExport` build clean with `-c Release` against 3327d07, which carries the renamed-repo docs (RTS-T20)
  and is tagged `v1.0.0` on GitHub (RTS-T19); both checks in §3 pass (membrane RTS-T29).

## 7. Decision record
- 2026-11-27 — charter drafted from README/AGENTS/tickets; Legion vote: Approve, 6/9, Plurality quorum; dissent (3 xai-backed voters) misread the NEW gap tasks as wont-do items, no change needed.
- Triage: 1 open → wont-do 1 (RTS-T15 bughunt); 2 new tasks (RTS-T19 verify consumers and tag v1.0.0, RTS-T20 README repo names).
- 2026-11-30 — MAT-T360 consolidation: 5 open → done 0, superseded 0, wont-do 0, kept 5 (RTS-T20 now targets
  docs/overview.md and AGENTS.md, the README being a generated pointer); spec: built 6, active 2, next milestones 0
  stories (MS-81 is the finished product).
