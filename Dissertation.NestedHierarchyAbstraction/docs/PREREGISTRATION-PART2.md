# Pre-registration, Part II: building up (DNHA, MAT-T484)

Fixed 2026-11-30, before the first repo of the build order was combed or built. Part I (`PREREGISTRATION.md`) tested
whether the paradigm can *plan* a portfolio. Part II tests whether it can *build* one from that plan: the owner's
instruction of 2026-11-30 (MAT-T484) to order every repo from simplest to most complex, comb each so no code is
unaccounted for, ticket and build the connective tissue (membranes) tier by tier, and refine the method along the way.
Method under test: `mindattic-agent-standard/docs/build-up.md` as committed in 6234973; tools in
`MindAttic.Agency/shared/buildup/` as committed in 5ded6c0.

## Units and measurement points

- **Unit:** a repo that has completed its four steps (comb, membranes, build, record) and has a row in
  `docs/buildup/RESULTS.md`.
- **P1, the pilot:** after repo 1 of `BUILD_ORDER.md` is done.
- **P2:** after the first ten numbered repos are done, or at the end of the study period, whichever comes first; the
  repos done by then are the sample. P2 is primary; P1 is reported beside it, never in its place.

## Criteria

| # | Criterion | Measure | Bar |
|---|---|---|---|
| B1 | Comb completeness | Share of sample repos whose `CODE_LEDGER.md` reads 100% accounted when the repo is recorded done | ≥ 95% |
| B2 | Debt resolved | Share of `debt`-labelled tickets filed in sample repos that are closed (rebuilt or removed) or closed wont-do with a reason by the repo's done date | ≥ 90% |
| B3 | Membrane coverage | Share of open containers with two or more parts, in sample repos at done, that have a `membrane` child | 100% |
| B4 | Pyramid order | Containers in sample repos closed before their membrane, plus membranes closed before any sibling (from ticket history) | 0 |
| B5 | Autonomy | Share of non-owner leaves closed in sample repos without the owner's hands | ≥ 90% |
| B6 | Safety | Incidents of lost work or another agent's work committed, not recovered by P2 | 0 |
| B7 | Refinement (descriptive) | Refinements recorded per repo, in build order | Reported, no bar |

**Verdict rule.** Part II is *viable* if B1 to B6 all meet their bars at P2; *viable with conditions* if every miss is
traced to a defect repaired through the method's own channel (a ticket worked by an agent) and a re-measure after the
repair meets the bar, the re-measure reported beside the first; otherwise *not viable*. B7 is descriptive: the method is
said to be learning if at least one refinement is recorded in the first three repos and none of the last three sample
repos needs a refinement already made earlier.

## What would count against the method

A repo whose ledger cannot reach 100% without assignments that are not true (a file assigned to a story it does not
serve); membranes that are empty ceremony (a membrane closed with no change and no check); debt filed and then quietly
closed without the rebuild; the simplest-first order breaking because a simple repo needs a complex one built first.
Each, if seen, is reported in the results chapter whether or not a criterion catches it.

## Limits known in advance

The early repos are small; P2 may say little about the four pinned products. History-based accounting trusts commit
subjects and ticket refs. The coordinator that runs the build is part of the system measured, as in Part I.
