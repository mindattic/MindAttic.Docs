# Code ledger: Mods.GTFO.SkipDrop

Every tracked source file and the ticket in this repo's tree that accounts for it (MAT-T484; method:
`mindattic-agent-standard/docs/build-up.md`). Regenerate with
`powershell -File MindAttic.Agency/shared/buildup/code-ledger.ps1 -Repo Mods.GTFO.SkipDrop`. Rows marked `assigned`
are written by agents and kept on regeneration; a folder row (ending in `/`) covers every file under it.

**Accounted: 3 of 3 files (100%).** Unseated: 0. Unaccounted: 0.

## Assigned

| Path | Ticket | How | Note |
|---|---|---|---|
| `build.ps1` | G.SD-T42 | assigned | developer build and package |
| `src/` | G.SD-T35 | assigned | Plugin.cs implements all five stories of F1.1 (S1.1.1-S1.1.5) |
| `tests/` | G.SD-T35 | assigned | tests of F1.1's drop hook |

## Every file

| Path | Status | Ticket | From | Other tickets in its history |
|---|---|---|---|---|
| `build.ps1` | accounted | G.SD-T42 | assigned |  |
| `src/GTFO.SkipDrop/Plugin.cs` | accounted | G.SD-T35 | assigned |  |
| `tests/GTFO.SkipDrop.Tests/DropHookTests.cs` | accounted | G.SD-T35 | assigned |  |
