
<!-- GENERATED — do not hand-edit. Regenerate with: prose --generate-canon-md --type EngineGuide -->

## The Prime Rule — Fix It In Code <a id="SS-ENGINE-0"></a>

> **Scope: everything. This is DCM tier 0 — it loads above CRAFT.md and above every universe
> document, on every beat, always.** Lower tiers may add rules; none may contradict this one.

**A defect is fixed in C#. It is never "fixed" by writing a paragraph about it.**

Documentation does not execute. A rule written into a canon document binds only if some service
checks it; a bug described in a note still ships. The engine is the enforcement layer — markdown
is a record of what the code already guarantees, never a substitute for it.

**How this is applied, in order:**

1. Reproduce the defect as a failing unit test.
2. Fix it in the service that owns it.
3. Only then write the doc — and write it *from* the code, naming the class that enforces it.

**A finding that recurs is a missing check, not a missing note.** If the same class of defect is
caught twice by a human, that is evidence the engine has a gap. Close the gap.

**Corollary — countable rules are checked by counting.** Any rule expressible as a number (a
density, a rate, a literal phrase, a spacing) is implemented as a deterministic rule, not as a
question put to a model. Deterministic checks are free, repeatable, and cannot be talked out of a
verdict. Reserve model judgement for genuinely semantic questions.

This document is the standing record of what the engine enforces automatically, so no future
session re-discovers by hand a rule the code already owns.


## What the Engine Checks Automatically <a id="SS-ENGINE-1"></a>

Do not re-run these by hand. Each is a real rule in a real service; if one is wrong, fix the
service.

**Logic sweep — `LogicSweepService` (`ss --logic-sweep`).** Seven dimensions, each an independent
rule on `AuditRunner`:

| Rule key | Checks |
|---|---|
| `causality` | every event has an established cause |
| `knowledge_states` | nobody acts on knowledge they were not shown to have |
| `timeline` | the book clock holds |
| `plant_payoff` | two-way: every plant pays, every payoff was planted |
| `orphan_refs` | nothing references removed or disabled content |
| `bible_agreement` | prose and `Nodes.NodeBible` tell the same story |
| `inserted_beat_drift` | **beats added later must not contradict the beats they were wedged between** — see [SS-ENGINE-2](#SS-ENGINE-2) |

**Craft audit — `CraftRuleAuditService` (`ss --craft-audit`).** Every numbered item in CRAFT §8 is
parsed live from `CanonDocumentSections` and becomes its own rule, so editing §8 changes what is
checked. Two additional rules are deterministic because they are countable:

- `interiority_density` — counts italic inner-monologue spans per beat. Fires MODERATE above
  1.0 per beat (CRAFT §2 budgets italics as a last resort; §8.6 bans them as a recurring device),
  and MINOR on any single beat carrying three or more. Bold (`**…**`) is excluded.
- `retired_tics` — literal match for the retired cognitive-architecture and observation tics of
  CRAFT §8.2/§8.3 ("does the arithmetic", "did the math", "filed it", "ledger in his head").
  MINOR by design: **literal diegetic bookkeeping is not a violation and is frequently the plot** —
  a real ledger, a clerk actually doing sums, a toll-master counting coins. The rule points at a
  phrase with its surrounding sentence; a human decides. "did the sum" is deliberately not matched.

**Findings lifecycle — `AuditRunner` + `FindingsService`.** Audit findings are deleted and
recreated per rule per run, so a rule that stops firing does not leave stale rows. Separately, any
audit run calls `FindingsService.DismissStaleBeatFindingsAsync`, which dismisses open findings
anchored to a beat that is no longer enabled anywhere — beat-scoped findings written by the prose
pipeline are otherwise never revisited and survive forever, quoting prose that has left the book.

**inserted_beat_drift existing does not mean a book is clean without actually running it
(caught live 2026-08-14).** A manual 12-agent grammar/continuity read of BCODA (505 beats) and a
5-agent read of VIGL found roughly 95 concrete drift defects the rule is meant to catch -
durations ("eleven years" vs "a decade" for the same span), dates/times contradicting an
established clock, currency amounts, ammo counts, mile markers, a POV pronoun pointing at the
wrong character, and a corrupted beat where a **ProsePatternGuard violation's Suggestion text
("Break some of these into separate sentences, or use a comma/parenthetical instead") had been
spliced directly into the middle of a word in the actual saved prose** - almost certainly from an
old auto-fix pass that treated an advisory Suggestion string as literal replacement text instead
of guidance. Before trusting "this book passed inserted_beat_drift," confirm the rule was actually
run against the CURRENT live text (not a stale prior run), and treat any suggestedFix/
Suggestion field anywhere in the findings pipeline as text to READ, never text to blindly insert
into Beats.Text - no code path should do that without a human or LLM actually rewriting the
sentence around it.

**PunctuationStyle - ProsePatternGuard.CheckDashStyleConsistency (added 2026-08-14, always
on, NOT gated behind AiTellChecksEnabled).** Flags a hyphen with a space on both sides ( - ) as
a likely stand-in for the house em-dash (â€”) convention. Same BCODA/VIGL read found this exact
substitution recurring across a dozen-plus separately inserted/edited beats in both books - the
punctuation-side twin of inserted_beat_drift: an edited beat silently falls out of an
established convention and nothing catches it until a human reads the whole book end to end.

**GlossaryTerms.Term does double duty (fixed 2026-08-14) — it is both the display headword AND
the literal string GlossaryService.AppearsInText searches for inside a book's prose to decide
whether that term belongs in the book's per-book glossary subset.** Renaming a Term for display
purposes (e.g. the back-of-book alphabetization convention "Liturgy, The" instead of "the
Liturgy") breaks detection silently unless the search side is taught to strip the added suffix
first -- AppearsInText now strips a trailing ", The" before stemming, so "Liturgy, The" still
matches literal "the Liturgy" in prose. GlossaryService.ListAsync already does a plain
.OrderBy(g => g.Term) -- alphabetization has never needed a separate SortKey pass; fixing the
Term text alone is enough once detection is taught to compensate. After any bulk Term rename,
rebuild and re-run prose --generate-glossary --universe <u> (all universes) AND
prose --generate-book-glossary --all --universe <u> (all universes) -- the master glossary
picks up display/order changes immediately, but each book's own glossary mirror only reflects a
detection-logic fix once regenerated.

**NodeBible stopped being pure hand-authored content, then was fixed (2026-08-14).**
NodeDocService.GenerateAsync merges hand-authored Nodes.NodeBible + NodeStructuralBlueprints
+ per-beat Beats.Description into one Book Context Document -- correct by design, since
docs/nodes/{CODE}.md and its MarkdownFiles sync are exactly what DocContextService injects
at generation time. The bug: it also wrote that SAME merged blob back into Nodes.NodeBible
itself, so the DB column literally named "the bible" stopped meaning only the bible after the
first regenerate -- any code or person reading NodeBible directly got hand-authored content
blended with machine-generated structural decisions and a beat-by-beat index, under a name that
promised only the first ingredient. Fixed: NodeBible now always holds pure hand-authored
content; the merged view is written ONLY to the disk mirror + MarkdownFiles. ExtractHandAuthored
already knew how to strip the generated tail back out, so every book self-healed the moment its
doc doc was next regenerated -- no manual per-book cleanup needed, just re-ran
--generate-node-doc --all once per universe. There is NO real duplicate-fact overlap between
NodeBible and the structural blueprint (disjoint fields, disjoint authors -- human vs Stage-6
generator); don't merge those two tables, the "two sources of truth" feeling was a storage/naming
bug in NodeDocService, not a schema design flaw.

## Beat Structure - What SortKey Actually Means (IsEnabled is RETIRED) <a id="SS-ENGINE-2"></a>

Two things about BeatNodes carry meaning beyond what they look like. Both have produced shipped
defects.

**SortKey is structural history, not a display index.** Beats written in one pass sit on an even
grid (50, 100, 150...). A beat added later is wedged between two existing ones at their midpoint,
so repeated insertion leaves a binary-subdivision trail - 75, then 87.5, then 93.75, then 96.875.

That trail is the only surviving evidence of which beats were written against an already-fixed
neighbourhood. An inserted beat's author is not forced to re-read what the surrounding prose
already asserted, so **inserted beats are where state contradictions accumulate**: money and
possessions carried, injuries, where an object is stored, who is present, time of day - and
retrospective references ("an hour ago...") pointing at events that only happen later.

InsertedBeatDriftRule computes this in code and sends only the inserted beats plus their
bracketing anchors to the model. The grid estimate is the median of the *larger half* of gaps, not
of all gaps: insertions contribute their own small gaps and would otherwise drag the threshold
below the very insertions being sought.

**SortKey is only comparable within the same parent — never across the whole book (caught
2026-08-14, size-ranking + BCODA audit sessions).** A BeatNodes row's SortKey restarts its own
grid under every parent node; a beat at SortKey 100 under Chapter 5 has no positional relationship
to a beat at SortKey 100 under Chapter 12. Any ad-hoc query that does ORDER BY SortKey (or
MIN(SortKey)) across beats pulled from more than one node — instead of walking the hierarchy and
ordering depth-first, SortKey-within-each-level — will produce a plausible-looking but WRONG
reading order (confirmed live: a naive query put BCODA's Chapter 20 before Chapter 1). Reuse
NodeWorkbenchService.GetLeafDescendantIdsAsync (returns leaves in true depth-first,
per-level-SortKey order) in new C# code; in raw sqlcmd, build a recursive CTE that concatenates
each level's zero-padded SortKey into one sortable path before ordering by it.

**Beats can live on a book node directly, on a chapter node, or on a deeper wrapper/split-chapter
node — never assume one fixed depth.** A query that joins BeatNodes straight to a book's own
Node.Id will silently miss (or entirely omit) any book whose beats live on chapter/grandchapter
descendants instead — confirmed live: a first-pass size-ranking query this way dropped BCODA (the
actual largest book, 508 beats) from the results entirely. Always walk the full descendant tree
first (recursive ParentNodeId CTE, or GetLeafDescendantIdsAsync in C#), then join beats against
every descendant id, not just the root.

**IsEnabled on BeatNodes is RETIRED — do not reference it (migration DropBeatNodeIsEnabled,
2026-08-13).** A "disabled" beat used to mean IsEnabled = false with its text still sitting in the
table, recoverable by a simple flip; now, removing a beat from a node deletes the BeatNodes link
outright (NodeWorkbenchService.DeleteBeatAsync), and the Beat row itself is deleted too once no
membership anywhere remains.

**Recovery, corrected 2026-08-23 (this section previously stated something false here — leave the
corrected version, don't revert it).** Beat/Node/BeatNode system-versioning was torn down once
(migration RemoveBeatTemporalVersioning) because BeatNodes.IsEnabled disagreed with which row the
temporal system considered "current," but was RE-ENABLED 2026-08-17 once IsEnabled was dropped as
the actual root cause (see ProseDbContext.SystemVersionedTables, which lists Beats/Nodes/BeatNodes
today). SQL Server SYSTEM_VERSIONING is live again on these tables: `FOR SYSTEM_TIME AS OF
'<timestamp>'` rewind is a real recovery path for an accidental delete of individual rows, in
addition to an ArchivedBooks snapshot taken BEFORE the edit (prose --archive-book --slug <slug>
--reason "...", or the MCP/CLI equivalent) for restoring a full pre-edit book state rather than
rewinding individual rows. There is still no IsEnabled flag to flip back — that column genuinely
doesn't exist anymore — but the prior claim that ArchivedBooks snapshots were the *only* recovery
mechanism, with nothing else available, was wrong as of the 2026-08-17 re-enable and should not
have still been here on 2026-08-23. (This mistake happened because "bi-temporal" in a later,
unrelated migration name — DropBiTemporalAndMtld, which only dropped EntityStateEvents' in-world
validity columns and an unrelated readability metric column — got conflated with SQL Server's
distinct "system-versioned temporal table" feature. They are different things that happen to
share the word "temporal.")

Any query, audit, or generation-time context assembly written against the old "filter on
IsEnabled" assumption is now simply reading everything that's linked, full stop; do not add a
WHERE IsEnabled = 1 (or similar) clause anywhere — the column does not exist.

**Consequence for auditing an expanded book:** sort by SortKey **within each node**, not
globally, and diff fractional-key beats against their integer-key neighbours before trusting a
clean sweep. A book grown from a macro outline (14 beats -> 77 -> 91) is mostly inserted beats.


## Measured Baselines — Thresholds Are Calibrated, Not Invented <a id="SS-ENGINE-3"></a>

Every numeric threshold in an engine rule is derived from the existing corpus. When a threshold is
changed, re-measure first and record the new numbers here.

**Italic inner-monologue density (drives `interiority_density`).** Measured across all books with
ten or more enabled beats:

| Book | Beats | Italics/beat |
|---|---|---|
| Critical Mass | 83 | 0.76 |
| Sparrow | 56 | 0.36 |
| Vigil's End | 317 | 0.30 |
| Attendance | 251 | 0.28 |
| Death Whispers in a Cat's Ear | 558 | 0.22 |
| Read the Room | 183 | 0.11 |
| Mnemosync | 383 | 0.05 |
| Testament | 374 | 0.03 |
| The Long Cut | 424 | 0.02 |

The whole corpus sits between 0.02 and 0.76, median well under 0.3. The rule fires above **1.0**,
outside anything that has ever shipped — so it flags a genuine outlier, not a stylistic preference.

**The outlier that motivated the rule.** TRNY shipped marked "publication ready" at **3.27
italics per beat** — 298 spans across 91 beats, 84 of 91 beats over budget, one beat with six. It
had already passed three logic sweeps and a craft audit. Every one of those passes asked a model
whether the prose "does this"; none of them counted. That is the entire argument for
[SS-ENGINE-0](#SS-ENGINE-0)'s counting corollary.

**Related calibration note.** A per-book rate that is 4–100× the rest of the corpus indicates a
habit that ran away inside one build session, not an engine-wide regression. Check the corpus
distribution before changing a generator.
