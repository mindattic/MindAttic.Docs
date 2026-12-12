# Writing brief: Nested Hierarchy Abstraction (DNHA)

Every chapter of this manuscript is one story ticket, written by one agent, in the wave order the `requires` links set.
That is part of the evidence for criterion C7 (`docs/PREREGISTRATION.md`), so follow this brief exactly.

## Before writing
1. Claim your story: `tickets ticket working <ID> --login pdftransferjr@mindattic.com --session
   eda188a9-e423-4922-adff-557d7f2948c8`.
2. Read `docs/SPEC.md`, `docs/PREREGISTRATION.md`, the workspace's `docs/ECOSYSTEM.md`,
   `mindattic-agent-standard/docs/single-source.md`, and every chapter already in `chapters/`.
3. Match the house style of the sibling `Dissertation.ElenchusAtScale/chapters/` (read its chapter 3): plain academic
   English, numbered sections (`## 3.1 ...`), author-year citations "(Parnas, 1972)", formal notation in `$...$` where
   it earns its place, no bullet-point essays.

## Sources: nothing cited that wasn't read
- Cite a work only at the level you verified it: full text (or the relevant sections) read, abstract or publisher page
  read, or record located. Claims stay inside what you read. Use web search and fetch; prefer the original or an
  author copy.
- Record each source you cite in your own notes file `references/research-notes/<NN>-<topic>.md`: full reference,
  URL or locator, what you opened, the passage or paraphrase you rely on, and the verification level. Never edit
  another chapter's notes or the ledger appendix (the ledger story compiles them).
- Never invent a citation, page number, quotation or statistic. When a needed source can't be verified, say so in the
  text or leave the claim out.

## Evidence from the portfolio (chapters 6 to 9)
Use only data you can point to: the ticket database (`tickets ...`), git history, the workspace documents
(`docs/portfolio-reset/RESULTS.md`, `docs/portfolio-consolidation/RESULTS.md`, `docs/waterfall/*`), the briefs, and
the measures computed by DNHA-T24. Every number names its source. Report failures as fully as successes.

## Write
- One file per chapter: `chapters/0N-<slug>.md` beginning `# Chapter N: <Title>`. Target lengths: ch 1 about 3,000
  words; ch 2 about 7,000; ch 3 to 5 about 5,000 each; ch 6 about 4,000; ch 7 about 8,000; ch 8 about 4,000; ch 9
  about 5,000.
- Refer to other chapters by number. Don't restate them; build on them.

## Land
- Commit only your files: `git -C D:\Projects\MindAttic\Dissertation.NestedHierarchyAbstraction commit -m "Chapter N:
  <title> (<ID>)" -- chapters/0N-<slug>.md references/research-notes/<NN>-<topic>.md`, body ending
  `Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>`; `git add` the new files first. Push; never stash.
- Close your story: `tickets ticket close <ID> --ref <commit>`.
- Final message: at most 8 lines: file, word count, sources by verification level, anything unresolved.
