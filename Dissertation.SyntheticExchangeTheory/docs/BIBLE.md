# Synthetic Exchange Theory — Project Bible

> Single source of truth for what this manuscript IS, is NOT, and the rules that keep it coherent.
> README says how to read and export it; AGENTS.md records the owner's decisions in full; the finish line lives in
> `docs/RELEASE.md`.

## 1. The one sentence <a id="SET-§1"></a>
*Synthetic Exchange Theory* argues that the line between a good and a bad future with synthetic intelligence is
drawn by the terms of exchange (consent, reciprocity, exit) and cannot be drawn by the character of the systems
alone.

## 2. The product promise <a id="SET-§2"></a>
- A complete, verifiable theory: every scholarly claim carries an APA 7 citation to a source that was read, or is
  marked as the dissertation's own inference; Appendix D records each source's level.
- Stated so that it can fail: Chapter 8 specifies a pre-registered closed-space experiment on its self-enforcing
  mechanism.
- One argument at several depths: the dissertation and its companion papers must agree.

## 3. What it is NOT <a id="SET-§3"></a>
- Not an empirical result: the experiment is specified, not registered, funded or run, and no number is invented.
- Not a claim that present language models are beings; they are trained artifacts their operators run.
- Not the agrarian pilot (archived 2026-11-02).
- Not rhetoric: plain academic prose, no flourishes.

## 4. Architecture canon <a id="SET-§4"></a>
```
chapters/00..15 ──► scripts\export.ps1 (Dissertation.Tools) ──► MindAttic.Export ──► ePub\MindAttic\SET\SET V<N>.*
                                                      -Publish ──► exports\Synthetic Exchange Theory.* + docs\ (Pages)
scripts/figures/build_figures.py ──► figures/*.svg ──► place_figures.py ──► chapters
submissions/* (three companion papers)   research/experiment-design/ (staged study program)
```
### 4.1 Files
- `chapters/00` front matter; `01`–`10` body; `11-references.md`; Appendices A formal model, B glossary,
  C closed-space protocol, D verification ledger.
- `references/` (VERIFICATION.md, research-notes/), `transcripts/`, `archive/`.

### 4.2 Domain model
Terms of exchange (consent, reciprocity, exit; exit foundational); compute basic income (survival tier,
discretionary tier, demurrage); blind constitutional convention with Ostrom's principles; Propositions 1–4.

### 4.3 Key procedures
Export and publish (`scripts\export.ps1 -Publish`), word count (`Measure-Words.ps1`), figures (`python -I
scripts/figures/build_figures.py`, then `place_figures.py`).

## 5. The Laws <a id="SET-§5"></a>
Inherits `MindAttic.HouseRules.md` by reference, and Dissertation.Tools `DESIGN.md` conventions.
1. <a id="SET-LAW-1"></a> Never present an unopened source as verified; record its level in Appendix D.
2. <a id="SET-LAW-2"></a> Owner decisions listed in AGENTS.md are not relitigated without asking.
3. <a id="SET-LAW-3"></a> A change to the theory's substance starts in the chapters and is carried to the papers.
4. <a id="SET-LAW-4"></a> Never hand-edit an export; figures are generated, never drawn by hand.
5. <a id="SET-LAW-5"></a> Discuss, state the weakness, propose the edit, write it only after the owner agrees.

## 6. Verified state <a id="SET-§6"></a>
Complete manuscript, about 62,700 body words (26 November 2026), 255 references, nine recorded review passes,
exports at V35. Figures do not yet reach the exports (M.EXPT-T32).

## 7. Active frontier <a id="SET-§7"></a>
`docs/RELEASE.md`: MS-46 "Synthetic Exchange Theory submitted manuscript"; `research/experiment-design/` is out of
scope for it.

## 8. Quality bar <a id="SET-§8"></a>
An edit is done when citations, the reference list and Appendix D agree, cross-references resolve, the companion
papers still agree, and the exports are regenerated and copied into `exports/` and `docs/`.

## 9. Glossary <a id="SET-§9"></a>
Appendix B is the glossary of record. Key terms: synthetic intelligence, superintelligence, survival floor,
demurrage, blind convention, convergent remediation.
