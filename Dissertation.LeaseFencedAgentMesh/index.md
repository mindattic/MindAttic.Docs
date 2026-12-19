# Lease-Fenced Agent Mesh

<!-- mindattic:showcase -->
**[&#9654; Watch the tour and see screenshots on mindattic.com](https://mindattic.com/projects/dissertation-leasefencedagentmesh/)**
<!-- /mindattic:showcase -->

*Coordinating Autonomous AI Coding Agents Across Personal Machines with a Single Serialized Writer* (subtitle draft)

**Author:** MindAttic.
**Status:** Scaffold (DNHA-T52). Chapters 3, 4, 6 to 9 and 11 hold material moved from *Vision Down, Build Up* (its former Chapter 6, "Hardware Is a Level Too", DNHA-T50) with its seventeen sources; Chapter 2 (literature review, research pass 1) and the reference list are drafted, and the TODOs in Chapters 3, 4, 6, 7 and 9 that depended on them are filled (DNHA-T52). Chapter 10 (interface state across machines) is drafted from a research pass as a design, with fourteen further sources (M.ORCH-T2914). Chapters 1 and 5 and the front matter are still placeholders, and the pre-registration in Chapter 8 is still to be written.

## Thesis in one paragraph (draft)

The capacity that executes a plan of nested tickets (a mesh of one owner's machines, each hosting agent sessions under model accounts, each running agents) can be coordinated without consensus: because the plan is decomposed into independent tasks that any idle agent may take, leases with fencing tokens and one serialized writer for the plan suffice, and the plan never needs to name a machine. The dissertation states that design, sets it against the standards of distributed systems, and designs the measurements that would test it.

## Read it

| File | Contents |
|---|---|
| `00-front-matter.md` | Title, abstract (placeholder), relation to *Vision Down, Build Up*, supplementary data |
| `01-introduction.md` | Chapter 1: Introduction (placeholder) |
| `02-literature.md` | Chapter 2: Literature Review (11 areas and the gaps) |
| `03-system-model.md` | Chapter 3: System Model (moved material) |
| `04-coordination.md` | Chapter 4: Coordination: Leases, Fencing and a Single Writer (moved material) |
| `05-membership-and-failure.md` | Chapter 5: Membership and Failure (placeholder) |
| `06-pacing.md` | Chapter 6: Pacing Across Machines (moved material, partial) |
| `07-security.md` | Chapter 7: Security and the Overlay Network (moved material, partial) |
| `08-evaluation.md` | Chapter 8: Evaluation (moved material) |
| `09-limitations.md` | Chapter 9: Limitations (moved material) |
| `10-interface-state.md` | Chapter 10: One Interface on Many Machines (research pass, M.ORCH-T2914) |
| `11-conclusion.md` | Chapter 11: Conclusion (moved material) |
| `80-references.md` | References |
| `90-appendix-verification-ledger.md` | Appendix A: Source Verification Ledger |

## Export

`powershell -File scripts\export.ps1` (the shim finds `Dissertation.Tools` beside this repo). Settings: `export.json`; word counts and publishing: `academic.json`.
