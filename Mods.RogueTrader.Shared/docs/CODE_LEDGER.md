# Code ledger: Mods.RogueTrader.Shared

Every tracked source file and the ticket in this repo's tree that accounts for it (MAT-T484; method:
`mindattic-agent-standard/docs/build-up.md`). Regenerate with
`powershell -File MindAttic.Agency/shared/buildup/code-ledger.ps1 -Repo Mods.RogueTrader.Shared`. Rows marked `assigned`
are written by agents and kept on regeneration; a folder row (ending in `/`) covers every file under it.

**Accounted: 9 of 9 files (100%).** Unseated: 0. Unaccounted: 0.

## Assigned

| Path | Ticket | How | Note |
|---|---|---|---|
| `RogueTrader.Game.props` | RTS-T25 | assigned | game and save paths both imports start from (S1.1.1, S1.1.3) |
| `RogueTrader.Mod.props` | RTS-T30 | assigned | E1's membrane: the one import joining references, helpers, packaging and checks |
| `RogueTrader.OwlcatMod.targets` | RTS-T26 | assigned | all three Owlcat-mod checks and the Bundles guarantee (S1.2.1-S1.2.3) |
| `RogueTrader.Package.targets` | RTS-T25 | assigned | dist zip and kept empty folders: serves S1.1.1 and S1.1.2 |
| `RogueTrader.Tools.props` | RTS-T28 | assigned | the one import that builds a tool (S1.1.3) |
| `src/Runtime/` | RTS-T27 | assigned | ModLog, Sprites, LocalizationOverlay: F1.3 (history credits RTS-T2, the commit that created them) |
| `src/Tools/` | RTS-T27 | assigned | BlueprintArchive: F1.3 |

## Every file

| Path | Status | Ticket | From | Other tickets in its history |
|---|---|---|---|---|
| `RogueTrader.Game.props` | accounted | RTS-T25 | assigned |  |
| `RogueTrader.Mod.props` | accounted | RTS-T30 | assigned |  |
| `RogueTrader.OwlcatMod.targets` | accounted | RTS-T26 | assigned |  |
| `RogueTrader.Package.targets` | accounted | RTS-T25 | assigned |  |
| `RogueTrader.Tools.props` | accounted | RTS-T28 | assigned |  |
| `src/Runtime/LocalizationOverlay.cs` | accounted | RTS-T27 | assigned |  |
| `src/Runtime/ModLog.cs` | accounted | RTS-T27 | assigned |  |
| `src/Runtime/Sprites.cs` | accounted | RTS-T27 | assigned |  |
| `src/Tools/BlueprintArchive.cs` | accounted | RTS-T27 | assigned |  |
