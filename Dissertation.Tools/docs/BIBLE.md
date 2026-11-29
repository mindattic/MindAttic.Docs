# Dissertation.Tools — Project Bible

> Single source of truth for what Dissertation.Tools IS, is NOT, and the rules that keep it coherent.
> README says how to use it; `DESIGN.md` is the convention of record; the finish line lives in `docs/RELEASE.md`.

## 1. The one sentence <a id="DT-§1"></a>
Dissertation.Tools is the PowerShell toolkit and template that lets a Markdown dissertation record how far every
cited source was verified and export to PDF, Word, ePub and a GitHub Pages article.

## 2. The product promise <a id="DT-§2"></a>
- One command exports a numbered, archived bundle; never hand-edit an export.
- One written word-count rule, body and total.
- A second manuscript starts with the same conventions instead of a fork.

## 3. What it is NOT <a id="DT-§3"></a>
- Not a renderer (MindAttic.Export renders) and not the Pages build (MindAttic.Agency's `docs-pages.yml`).
- Not a ledger checker: the ledger is a convention.
- Not cross-platform: Windows PowerShell 5.1.
- Not a home for manuscript text or figures.

## 4. Architecture canon <a id="DT-§4"></a>
```
<manuscript>\scripts\export.ps1 (shim) ──► Dissertation.Tools\scripts\Export-Manuscript.ps1 ──► MindAttic.Export CLI
                                                       └─► Publish-Exports.ps1 ──► exports\ + Pages article
Measure-Words.ps1        New-AcademicProject.ps1 ──► template\
```
### 4.1 Files
`scripts/Academic.Common.ps1` (helpers), `Export-Manuscript.ps1`, `Publish-Exports.ps1`, `Measure-Words.ps1`,
`New-AcademicProject.ps1`; `template/` (academic.json, export.json, shim, front matter, ledger, references, docs.yml).

### 4.2 Domain model
Project root (holds `academic.json`, `export.json`, `chapters/`, `references/`); bundle `<Base> V<N>.*`;
verification level (full text, abstract or publisher page, record); ledger appendix.

### 4.3 Consumers
Dissertation.SyntheticExchangeTheory and Dissertation.ElenchusAtScale, both finding the toolkit at
`..\Dissertation.Tools` (or `$env:DISSERTATION_TOOLS_HOME`).

## 5. The Laws <a id="DT-§5"></a>
Inherits `MindAttic.HouseRules.md` by reference.
1. <a id="DT-LAW-1"></a> A change must keep both manuscripts exporting; the shim's lookup order is a contract.
2. <a id="DT-LAW-2"></a> The scaffold never overwrites an existing file.
3. <a id="DT-LAW-3"></a> Archive previous bundles, never delete them.
4. <a id="DT-LAW-4"></a> DESIGN.md is updated with any convention change.

## 6. Verified state <a id="DT-§6"></a>
Lifted out of SET (07b922a), renamed (96a1365, 4e986fe); used by both manuscripts. DT-T2's Download line is
written but uncommitted.

## 7. Active frontier <a id="DT-§7"></a>
`docs/RELEASE.md`: MS-54 "Dissertation.Tools 1.0".

## 8. Quality bar <a id="DT-§8"></a>
A change is done when `scripts\export.ps1 -Publish` still runs in both manuscripts (or the dry run,
`DISSERTATION_TOOLS_DRYRUN=1`, finds the toolkit) and README/DESIGN describe it.

## 9. Glossary <a id="DT-§9"></a>
- **Shim** — the per-manuscript `scripts/export.ps1` that finds the toolkit.
- **Bundle** — one versioned export set with `description.txt` and `keywords.txt`.
- **Ledger** — the manuscript's last appendix recording verification levels and corrections.
