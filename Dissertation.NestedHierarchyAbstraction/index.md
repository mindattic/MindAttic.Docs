# Dissertation.NestedHierarchyAbstraction — Product specification

> The complete product on paper (MAT-T360 rule); the tree mirrors it one to one. Writing order is set by `requires` links (theory and background first, the introduction last).

## 1. Product definition
Writing, in `docs/ECOSYSTEM.md`'s terms: a scholarly manuscript, "Vision Down, Build Up: Nested-Hierarchy Abstraction, Reverse
Traversal and the Human Visionary in LLM-Agent Software Development". It states a development paradigm in which one
human directs a fleet of LLM agents from a written vision, tests it on the MindAttic portfolio, and is itself built by
that paradigm, so the finished manuscript is evidence for (or against) its own claim. The viability criteria are fixed
in `docs/PREREGISTRATION.md`.

## 2. Scope boundary
### 2.1 In the product
The paradigm stated formally; the related literature with a verification ledger; a case study of the MindAttic
portfolio (reset MAT-T319, consolidation MAT-T360, single-source pass MAT-T462); the reflexive case of the
manuscript's own making; a verdict against the pre-registered criteria; exports in PDF, Word and Markdown.
### 2.2 Never in the product
- Claims about other organisations or populations beyond what one case can support.
- Any credential, private data of people other than the owner, or customer data.

## 3. Users and roles
The owner (visionary, final sign-off); examiners or reviewers (readers); the agents (authors of record for the text,
named as such in the front matter).

## 4. Requirements
Status: built, or the milestone that delivers it (MS active: "Submitted manuscript").

### E1. The paradigm stated — DNHA-T2 — MS
#### F1.1 The human at the source — DNHA-T7
- S1.1.1 DNHA-T17 Introduction: why the human must move to the source (chapter 01).
#### F1.2 Nested hierarchy and abstraction — DNHA-T8
- S1.2.1 DNHA-T18 Formal model: levels as abstraction functions, covers and disjoint as conditions on a tree (chapter 03).
#### F1.3 Reverse traversal — DNHA-T9
- S1.3.1 DNHA-T19 The waterfall: the requires graph, waves as topological layers, asynchronous building (chapter 04).
#### F1.4 Single source — DNHA-T10
- S1.4.1 DNHA-T20 One vision and one owner per concern as conditions for coherence across repos (chapter 05).
#### F1.5 One shape at every level — DNHA-T54
- S1.5.1 DNHA-T54 The Vision Pyramid (the Visionary's sketch, Figure 1.1) as the central figure; the hierarchy's
  bounded self-similarity (structure, parent-child contract, process), where it stops (task floor, one Visionary,
  joints), why "fractal" is only an analogy, and the rules drawn from it (chapter 06). The former chapter 06 on
  hardware (DNHA-T50) moved to the mesh dissertation, *Lease-Fenced Agent Mesh* (DNHA-T52; repo Dissertation.LeaseFencedAgentMesh).

### E2. The paradigm placed in the literature — DNHA-T3 — MS
#### F2.1 Related work, verified — DNHA-T11
- S2.1.1 DNHA-T21 Background chapter: work breakdown structures and waterfall, agile epics and stories, hierarchical task
  networks, requirements engineering, LLM agent and multi-agent frameworks, Conway's law (chapter 02).
- S2.1.2 DNHA-T22 Verification ledger: every cited source and how far it was verified (appendix 90).

### E3. The paradigm tested on a portfolio — DNHA-T4 — MS
#### F3.1 Case-study method — DNHA-T12
- S3.1.1 DNHA-T23 Case-study design, data sources and the measures for C1 to C7 (chapter 06).
- S3.1.2 DNHA-T24 Measures computed with the hierarchy lint (requires Agency's lint story) and the waterfall generator.
- S3.1.3 DNHA-T31 Measurement 2 after repair: the same measures re-run after MAT-T478, reported beside measurement 1, never replacing it.
#### F3.2 Portfolio results — DNHA-T13
- S3.2.1 DNHA-T25 Results chapter: the three passes measured against C1 to C6, with raw data appendices (chapter 07).
#### F3.3 Failures (inside F3.2: incidents are reported with the results) — DNHA-T13
- S3.3.1 (part of DNHA-T25) Incidents and threats: what went wrong and how it was recovered (within chapter 07 and chapter 09).

### E4. The dissertation as its own proof — DNHA-T5 — MS
#### F4.1 The reflexive case — DNHA-T14
- S4.1.1 DNHA-T26 This manuscript's own tree, waves and sessions, measured against C7 (chapter 08).
#### F4.2 The verdict — DNHA-T15
- S4.2.1 DNHA-T27 Discussion, limitations and the verdict by the pre-registered rule (chapter 09, conclusion).

### E5. Submitted manuscript — DNHA-T6 — MS
#### F5.1 Polish and release — DNHA-T16
- S5.1.1 DNHA-T28 Front matter, references, exports (PDF, Word, Markdown) in `exports/`.
- S5.1.2 DNHA-T29 Owner sign-off: the owner reads the export and accepts or returns it.

## 5. Non-functional requirements
Plain academic English; every external claim cited and ledgered (Dissertation.Tools convention); figures as text or
SVG; no credential or private data.

## 6. Interfaces and dependencies
Dissertation.Tools (manuscript toolkit and exports), MindAttic.Export (rendering), MindAttic.Tickets (data),
MindAttic.Agency (standard, waterfall generator, hierarchy lint).

## 7. Release sequence
One milestone: the submitted manuscript. The finished product is the manuscript with its verdict.

## 8. Change log
| Date | Change | Ticket |
|---|---|---|
| 2026-11-30 | Specification and pre-registered criteria written before any results | MAT-T462 |
| 2026-11-30 | Measurement 2 story added (filed after the spec; its absence was the one C1 gap measurement 2 found) | DNHA-T31 |
| 2026-12-02 | Hardware as a level of the hierarchy added as chapter 06 at the owner's request; chapters 06 to 10 renumbered 07 to 11 | DNHA-T50 |
| 2026-12-03 | Refocused on nested ticket hierarchies and the Vision Pyramid: hardware chapter moved to Mesh Network Orchestration with its 17 sources; chapter 06 is now the self-similarity of the hierarchy | DNHA-T54 |
