# Claudia — Release charter

> The one finish line this repo is working toward. Every open ticket in this repo sits under one of the epics
> below, and every epic is part of the milestone. Work that does not fit is out of scope until this milestone is
> reached (owner, 2026-11-27, MAT-T319).

## 1. What this is
A buildable guide, scripts and config for a private, always-on voice assistant: a Raspberry Pi Zero 2 WH with a
USB mic, USB speaker and a Hiwonder WonderEcho wake-word module, wired to the Claude API.

## 2. The milestone: Claudia 1.0, first device talking <a id="milestone"></a>
- **Milestone:** MS-72, "one Claudia built by the guide and answering out loud"
- **Published means:** the guide is the GitHub README plus its GitHub Pages docs site
  (https://mindattic.github.io/Claudia/); the unit is one physical device on the owner's shelf.
- **The natural stopping point:** the guide, installer, healthcheck and wake bridge are written and reviewed but
  have never run on a Pi. One device built with the default options (wall power, basic USB mic, local Vosk and
  Piper), installed by `install-claudia.sh`, passing all five healthcheck sections and answering "Claudia, ..." out
  loud from boot proves the whole guide. After that, options are additions, not foundations.

## 3. Done when (acceptance checks)
1. exists — `scripts/pi/install-claudia.sh`, `healthcheck.sh` and `wonderecho-wake.py` pass `bash -n` /
   `python -m py_compile` on main.
2. signoff — on a real Pi Zero 2 WH, the installer completes and `healthcheck.sh` shows all five sections green.
3. signoff — after a reboot, saying "Claudia" and a question gets a spoken Claude answer; the BIBLE §6 hardware row
   moves to verified with the date and the learned wake result ID recorded.

## 4. Epics, in priority order
| Priority | Epic (ticket) | What it delivers | Features |
|---|---|---|---|
| 900 | HC-T4 Hardware in hand | Default-build parts ordered, WonderEcho taught and verified | HC-T5 Parts ordered (990), HC-T8 WonderEcho taught (980) |
| 800 | HC-T11 Talking device | Installer and healthcheck green on a real Pi, answers from boot, docs verified | HC-T12 Install and healthcheck (890), HC-T15 As-built docs (880) |

## 5. Out of scope (not before this milestone)
The complete product and its release sequence are in `docs/SPEC.md`. Permanent rejections (forking upstream, an
interactive configurator, bughunt sweeps) are on its Never list. Deferred to the next milestone, not dropped:
- Every build option verified on hardware — MS-126: the far-field reSpeaker array, OpenAI and ElevenLabs speech,
  the PiSugar 3 battery build, printed cases and smart-home plug control.

## 6. Current verified state
- Default build defined end to end: USB speaker + OTG hub, WonderEcho wake bridge at 0x34, local Vosk/Piper
  (c8a76c2, CLA-T21).
- Installer, healthcheck and wake bridge hardened by review (CLA-T12..T18, CLA-T24); settings and keys in MindAttic
  Vault via `scripts/claudia_vault.py` (CLA-T22).
- Docs site on GitHub Pages (CLA-T10). `tools/codex.ps1 doctor` is the in-repo docs gate.
- No device has been built; nothing has run on a Pi.

## 7. Decision record
- 2026-11-27 — charter drafted from README, BIBLE and tickets (FOR-T41); Legion vote: Approve, plurality quorum reached, 5/5 answering voters approve (4 providers failed or lacked keys), no dissent.
- Triage: 1 open → done 0, duplicate 0, wont-do 1 (HC-T3 generic bughunt), kept 0, new tasks 8.
- 2026-11-30 — MAT-T360 consolidation: 14 open → done 0, superseded 0, wont-do 0, kept 14 (six summaries reworded
  from README to docs/overview.md); spec: built 7, active 8 tasks, next milestone 7 stories (MS-126).
  See `docs/SPEC.md`.
