# Pre-registered viability criteria (DNHA, MAT-T462)

Written and committed **before** any results chapter, on 2026-11-30, so that the verdict cannot be fitted to the
outcome. The dissertation's conclusion must report each criterion as met, not met or not measurable, using exactly
these definitions; changing a definition afterwards must be recorded here with its date and reason, and the original
kept.

## The claim under test
A single human, acting only as the **visionary** (vision, specs, milestone order, purchases, sign-offs), can direct a
fleet of LLM agents to plan, keep coherent and build a large multi-repository software portfolio, when the work is
organised as a nested hierarchy of maximally abstract levels (epic > feature > story > task) flowing from one written
vision (source to sea) and built bottom-up in dependency waves (reverse traversal).

## Criteria
| # | Criterion | Measure | Viable if |
|---|---|---|---|
| C1 | **Coverage** | Share of active repos with a `docs/SPEC.md` whose IDs all exist and whose open tickets all appear in it | >= 95% |
| C2 | **Abstraction conformance** | Share of open epics and features passing the automated hierarchy lint (no file, class or endpoint names; no bucket words; no epic with a single feature unless recorded) | >= 90% after the MAT-T462 pass, and higher than before it |
| C3 | **Traversability** | The cross-repo `requires` graph is acyclic and the waterfall assigns every open leaf to a wave | 100% of leaves, 0 cycles |
| C4 | **Human at the source** | Share of the owner's instructions during the studied period that are vision-level (what and why) rather than implementation-level (which file, which command), classified by a stated rubric from the session record | >= 80% vision-level |
| C5 | **Agent autonomy** | Share of agent jobs that finished their ticket without the owner's hands, other than owner-only steps (keys, purchases, sign-offs) | >= 90% |
| C6 | **Safety** | Incidents where agent work destroyed or corrupted owner or agent work and was not recovered | 0 unrecovered; every incident recorded with its fix |
| C7 | **Reflexivity** | This dissertation is itself produced through its own tree: every chapter a story, written by agents in wave order, with the owner acting only at the source | Every chapter maps to a closed story; owner inputs to the manuscript are vision-level |

## Verdict rule
- **Viable:** C1, C3, C6 and C7 met, and at least two of C2, C4, C5 met.
- **Viable with conditions:** C3 and C6 met, and at least three of the remaining five met; the conditions are the
  unmet criteria, stated as requirements on practice.
- **Not viable:** otherwise. A "not viable" verdict is a valid and publishable outcome of this dissertation.

## Measurement notes (recorded as they happen)
- 2026-11-30: C2 baseline taken with `MindAttic.Agency/shared/waterfall/lint-hierarchy.ps1 -Label baseline`
  (`docs/waterfall/LINT-baseline.*` at the workspace root): 1011 of 1079 open epics and features pass (93.7%); code 57,
  bucket 10, verb 4; 37 single-feature epics. Caveat: taken about 25 minutes after the seven first MAT-T462 pass jobs
  started, so a few names may already have changed; the true "before" pass rate is at most this figure plus those
  changes. The lint is a coarse automated proxy for the rubric (regex on names and summaries) and is reported as such.

- 2026-11-30, after measurement 1 (DNHA-T24, commit 999a3c2) and **before** any repair: measurement 1 gave C1 93.6%
  (not met), C2 met, C3 one cycle (not met), C4 met, C5 met, C6 two unrecovered incidents (not met), C7 not yet
  measurable; by the verdict rule, **not viable** as measured. Decision recorded now, before any second measurement:
  measurement 1 is the **primary** result and decides the primary verdict. The defects it found will be repaired
  through the paradigm itself (tickets, agents, the owner only at the source) and measured again; measurement 2 is
  reported beside measurement 1 as a secondary result on whether the paradigm's failures are detectable and
  repairable within it. Measurement 2 never replaces measurement 1, and no threshold or definition changes.

## Known threats, declared in advance
- **Single case** (one owner, one portfolio, one model family): results are an existence proof or disproof, not a
  population estimate.
- **The author is the system under study:** the agents that wrote the dissertation also did the work it evaluates.
  Mitigations: pre-registration, automated measures for C1 to C3, raw data appendices, and a verification ledger for
  every external claim.
- **Short horizon:** the studied period is days, not the life of the products; C1 to C3 measure the plan's state, not
  that the products get finished.
