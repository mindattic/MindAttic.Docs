# Part II log: building up (raw record for chapters 10 and 11)

Dated entries, written as things happen, before any Part II measurement. Each names its evidence. Chapters 10 and 11
cite this file; it is not edited after the fact except to add entries.

## 2026-11-30

**L1. The method and its tools were written before any repo was built.** `mindattic-agent-standard/docs/build-up.md`
(root 6234973); `MindAttic.Agency/shared/buildup/` build-order, code-ledger, membranes (5ded6c0); pre-registration
`docs/PREREGISTRATION-PART2.md` (aeec7e2). Build order: 89 numbered repos; repo 1 Mods.GTFO.SkipDrop; Prose, Gadfly,
GridGame, SpaceGod and satellites pinned 83 to 89. Nine folders on disk carry code with no open plan (archived on
GitHub, or no open work) and are listed apart, unnumbered.

**L2. The pilot, repo 1, Mods.GTFO.SkipDrop.** Ledger before: 0 of 3 source files accounted. The code was real and
planned, yet no file reached a seated ticket: the consolidation (MAT-T399) had filed the product's built stories
(G.SD-T36 to T40) without commits, and the commits named older fix tickets that were never seated in the tree. Comb:
`src/` and `tests/` assigned to feature G.SD-T35 (one file implements all five of its stories); `build.ps1`, which no
story covered, got a built story S1.2.2 (G.SD-T42) in the tree and the SPEC. Ledger after: 3 of 3 (f5be6b8). Membranes:
none needed (the one open epic had one feature with one story). Build: the one open leaf, G.SD-T30, closed (a898eaf),
rolling up its feature and epic. Owner step left: the milestone check (the skip works on the current game build).

**L3. Refinements from the pilot.** (R1) A file that serves several stories of one feature is assigned to the lowest
ticket that covers all of it, here the feature. (R2) The ledger credited every file touched by the repo's first
commit to the ticket whose `ref` named that commit; a ticket ID in a commit subject now wins, and a ref match counts
only when nothing else does. (R3) The ledger was written with CRLF line endings, so agents' assignments failed to
parse; fixed. (R4) The pilot could not test membranes; the first repo with a container of two or more parts
(Mods.RogueTrader.Shared, epic RTS-T16) is the first test.

**L4. The transfer of the roadmap (an ownership correction found by the owner).** The owner, viewing the roadmap
page (a drill-down of repos, epics, features and stories with progress), said it "belongs in Tickets not the
Orchestrator", and that Tickets "should be more than a dumping ground of tickets it need to actually go through and
test and architecture and think about what needs to be built and why and to reason out what stories are needed between
the stories". The record bears the first point out: Tickets' own specification already held the roadmap as F8.1
"Milestone tree view" (M.TIX-T396, MS-15), but Orchestrator built it (M.ORCH-T2392, T2394, T2399), a second owner for
the plan's view, which the single-source rule forbids and none of the three planning passes caught. Filed: the
roadmap model, page and cross-app opening under M.TIX-T396 (M.TIX-T540 to T542), Orchestrator's removal after them
(M.ORCH-T2525), and a new Tickets epic, "The plan reasons about itself" (M.TIX-T543): every story says why (T548), an
architecture pass before building (T549), reasoning out the stories between stories (T550, T551, the membranes tool
moving into Tickets), and the plan tested before it is built on (T552 code ledger, T553 build order, T554 plan check).
The build-up tools written in MindAttic.Agency are therefore a stopgap: their owner, by the source's own table, is
Tickets. This is the second ownership correction made by the owner rather than by the system (the first was the
credential case, Chapter 5), and it bears on R6 and on the human's role: the visionary caught what the rubric did not.

**L5. Moving the plan tools into their owner (Tickets) exposed the joints the plan had not named.** Three agents
worked MindAttic.Tickets at once: the roadmap (M.TIX-T540 to T542), the reasoning commands (`tickets reason`,
`tickets gaps`, M.TIX-T549, T550, closed) and the plan-check commands (`tickets ledger` landed, M.TIX-T552, df5b95a).
Findings, each from the agents' own reports: (a) the two command stories both had to edit one registration file
(`Program.cs`) and one docs page; "commit by path" takes the whole file, so one agent's commit swallowed the other's
lines, main briefly referenced commands with no code, and one commit was absorbed into another's (df5b95a holds both
T552 and T549; registration re-landed as b4fe797). The shared registration point was connective tissue between two
sibling stories, and no story owned it: exactly what a membrane is for, found by collision instead of by planning.
(b) Agents in one session shared one scratch folder and overwrote each other's commit-message files. (c) Hidden
prerequisites: referencing Legion forced a Vault upgrade (6 to 7) that neither story named; model-key health decided
which model answered (xai, because Claude and ChatGPT had no key). (d) `reason` was specified for "a repo's milestone",
but milestones are not tickets and have nowhere to hold a design. (e) `gaps` saw one level of children and proposed a
link that already existed one level down. (f) Test runs of the new ledger overwrote real ledgers (restored from git).
Filed from these: M.TIX-T610 (a milestone's design home), T611 (gaps sees the whole subtree), T612 (reasoning checks
its model), T613 (proposed stories named properly). Refinement R6 (method): when two sibling leaves must edit one shared
file (a registration point, an index, a shared doc), that edit belongs to their container's membrane, not to either
sibling; and each agent writes scratch files only in its own folder.

**L6. Four tensions Chapter 10 found in the method, and the coordinator's decisions (refinements R7 to R10).**
(1) R1 against the debt rule: assigning a multi-story file to its feature makes 100% easier to reach. Decision (R7): a
file may go to the lowest ticket covering all it serves only when everything it serves sits under that one ticket and
the file has one reason to change; a file serving stories in two features, or mixing concerns, is debt, however small.
The pilot's `Plugin.cs` (one feature, one hook) stands; the rule is now checkable. (2) The plan's owner sits near the
end of the order (MindAttic.Tickets, 82 of 89) while the method's own tools belong to it. Decision (R8): pulling forward
covers not only leaves another leaf requires but any story the method itself requires (its tools and views); those are
built first, in their owner repo, whatever its place, and recorded as pulled forward. Today: M.TIX-T540 to T554. This
is the pre-registered counter-finding in its mild form (a simple repo did not wait on a complex one, but the method
did), and Chapter 11 reports it as such. (3) Agents verify by building only, so what proves a membrane? Decision (R9): a
membrane's evidence is the build plus one recorded run of the joined flow that is not a test suite (launch the app, run
the CLI or tool on real input, play the level once where a harness exists, check the published artifact), written in
the membrane's close note; where only the owner can run it, the membrane stays open as an owner step. A membrane closed
with no change and no recorded run is the "empty ceremony" the pre-registration names and is reported as such. (4) The
ledger tool writes into the repos it checks, and test runs overwrote real ledgers. Decision (R10): ledger and plan
check take `--out` / compute in memory; only the repo's own build-up step writes `docs/CODE_LEDGER.md`. Also noted:
R5 (`props|targets` in the source pattern, Agency a057c46) and `htm` (Agency 65884f5) were tool fixes made by the
repos 2 to 5 agent; their log entries come from that agent. The complexity measure (one open leaf weighs as 1,000
lines) ranks MindAttic.Relay 69th with 0.1 KLOC and 60 leaves, and Prose's 1.8 million lines include generated code;
both are reported as limits of the measure, not corrected, since the order was fixed before the pilot.

**L7. Repo 2, Mods.RogueTrader.Shared: the comb was blind to the repo's own code, and history credited the wrong
story.** Ledger before: 4 of 4 (100%), all from history. The repo is a build kit; its logic is five MSBuild files the
source pattern did not count, so the ledger saw only four helpers, and history credited all four to RTS-T2, a story
about the props import, because the commit that created them named it. Refinement R5 added `props|targets` (Agency
a057c46; while this ran, a development run of `tickets ledger` overwrote this repo's ledger without the new pattern,
regenerated). Comb: the helpers assigned to F1.3 RTS-T27, the files they serve; `RogueTrader.Tools.props`, which no
story covered, got built story S1.1.3 (RTS-T28). No disorder found. Ledger after: 9 of 9 (60c72b7). Membranes: epic
E2 (two features) got RTS-T29; building it showed the tissue: the v1.0.0 tag had to be cut after the docs fix, so
RTS-T19 now requires RTS-T20. Built: RTS-T20 (3327d07), RTS-T19 (all three consumers built clean with `-c Release`
against 3327d07, tagged v1.0.0), RTS-T29 (ba39222), rolling up E2. After R7 (L6), `RogueTrader.Mod.props`, which joins
three features, was recorded as E1's built membrane (RTS-T30). Owner steps: none; MS-81's two checks pass.

**L8. Repo 3, Mods.GTFO.CrashTestDummies: finished code still held duplicated tissue.** Ledger before: 2 of 19
(10.5%), 17 unseated (pre-tree fix tickets), the pilot's pattern again. Comb: every file assigned; `build.ps1` and the
master switch got built stories (G.CTD-T71; feature G.CTD-T72 with S1.4.1 G.CTD-T73). Debt: the three periodic loops
(ambient trickle, cleanup sweep, framerate valve) each repeated one skeleton and cleanup had two copies of its recycle
step: G.CTD-T74 built `LevelLoop` and `TryRecycle` (783e9f1). The R7 re-check then found four files serving two
features: `Plugin.cs` and `LevelPatches.cs` are the epic's wiring, recorded as E1's built membrane (G.CTD-T75);
`Config.cs` bound every feature's settings and the spawner computed the population cap itself, so G.CTD-T76 moved
each section to its feature and gave the population a `Room` (57fc904). G.CTD-T56 (Try-it line to Thunderstore)
closed E2. Ledger after: 20 of 20. Every change verified by build only; none has been played or released.

**L9. Repo 4, Mods.GTFO.EZ.AbsurdMoves: the comb of one product grew the plan of its platform owner.** Ledger before:
3 of 15 (20%). Comb: F1.3 "Configured from its .cfg" filed as built (GAM-T91 to T94; the master switch, the default
migrations and host-following settings had no story) and `build.ps1` (GAM-T95). Three files were near-copies across
the GTFO.EZ family: `ConfigMigrations` (also in AbsurdWeapons and GTFO.EZ), `HostLevelSettings` (AbsurdWeapons) and
`Sounds`/`LoopSounds` (AbsurdItems, AbsurdWeapons, with drift). By the source's table that code belongs to
Mods.GTFO.EZ.Shared, repo 7 in the order, so the leaves were pulled forward: feature F2.2 there (GES-T29) with
`ConfigDefaults`, `HostValues` and `GameSounds`/`LoopSoundSet` (GES-T30 to T32, 2089e3d, 64297f0, 99740fc), and
AbsurdMoves' debt stories requiring them (GAM-T96, T97; adb7be5, ba99637; pin moved to 99740fc). A shared
MonoBehaviour was not possible (Il2Cpp injects types by full name and each mod compiles its own copy), so the mod
keeps a three-line driver. The R7 re-check split the moves' helpers from the per-frame driver and removed a dead
`JumpSway` left from the removed high jump (GAM-T99, 2d1ff66); `Plugin.cs` and `Moves.cs` became E1's built membrane
(GAM-T98). GAM-T75 (docs match v22) closed E2. Ledger after: 16 of 16. Left: the family release, an in-game check, and
the other three family mods' copies, which wait for their own combs.

**L10. Repo 5, JoyceFit: a repo of zero source files.** The ledger said 0 of 0: the product is five `.htm` pages the
pattern did not count (R11 added `htm`, Agency 65884f5; its commit message calls it R6, a number L6 had already used).
Then 0 of 5. Comb: the hub (`index.htm`) had no story (built JF-T41); the brand block (seven `@font-face` rules, the
palette of JF-LAW-2, three type stacks) was copied into all five pages with drift, so debt JF-T42 moved it into one
`brand.css` (633e91e), verified by ten headless screenshots, pixel-identical before and after. Membrane JF-T43 joins
E2's three features (real details feed the QR codes and PRINT PDFs, and the deck must still fit with the real text).
JF-T15 (deck cropping on a 320x568 phone) built and measured: slides 6, 7, 8, 11, 12, 13 and 15 clipped before, none
after (32bdad8). Ledger after: 6 of 6. Left for the owner: JF-T31 (the client's details), after which JF-T32 and the
membrane can be done.

**L11. Refinements and objections from repos 2 to 5.** (R12) A history credit is a claim, not an account: RTS-T2
"accounted for" four helpers it never described, and a 100% ledger by history can be wrong; the comb reads the code.
(R13) Debt found under a closed container is filed under it without reopening it (reopening would cascade membranes
onto built work), and a closed epic's entry point or registration file is recorded as its built membrane story, which
is how R7 is met for composition roots. (R14) Duplication across sibling products is debt in the comb of the first
sibling reached, built by pulling the leaves forward into the owner repo; the siblings' copies remain until their own
combs. (R15) Where no build exists (a static page) the "build" is a measured render: screenshots compared, overflow
measured. Against the method, as observed: two of four repos needed a script fix before the ledger meant anything, so
an early 100% or 0% is a property of the pattern, not of the repo; the fine-tooth comb put unplayed refactors into two
mods already published as finished (CrashTestDummies at v20, AbsurdMoves at v21), whose only proof is a build until
someone plays them; R7 read literally makes every entry point debt, and only R13 (the membrane) keeps it from
regressing; and a repo's comb can grow another repo's plan (L9), so "one repo at a time" holds for the order, not for
the edits.

**L12. Repo 6, Mods.Cyberpunk2077.ShootDodge: the comb was blind a third time, and the product's root joins epics.**
Reasoning first: `tickets reason C2SD-T79 --dry-run` (xai) gave a sound design of the Nexus-release epic, but its
owners list named a MindAttic.Log repo and a `run.ps1` this repo does not have (rejected as read); `tickets gaps`
proposed `C2SD-T81 requires C2SD-T80` (taken: publish ships the page) and the two membranes the script also found.
Ledger before: 2 of 2 (100%), the two `tools/` scripts. The product is 26 Lua files a CET mod must keep under
`bin/x64/plugins/cyber_engine_tweaks/mods/`, which the vendor rule skips twice (`bin/`, `plugins/`), and two
redscript files the source pattern did not know. Refinement R16 counts the game's install layout, `.reds` and
extensionless git hooks (Agency 506ea34, Tickets a59d11c); then 29 of 31, two files credited only to unseated fix
tickets. The two tools also disagree on which history ticket to credit (one takes the newest commit, one the oldest),
which R12 makes moot only because every row is read and assigned. Comb, reading every file: most modules sit cleanly
under one closed story or feature (a pure rules file and its `Driver` per behaviour), but four disorders: the game
reads (camera heading, position, the impulse, the dead check, ground, vehicle, weapons) were copied into four drivers
of two epics and had drifted (debt C2SD-T96, one `PlayerGlue.lua`, 77024df); `init.lua`'s overlay held every feature's
panel (C2SD-T97, each driver draws its own, 7368610); the glide, slam, direction lock and slide drive that C2SD-T63 had
switched off were still in the code, a third copy of the impulse among them (C2SD-T100, removed, 6ed83ad); and one
redscript system carries both Bullet Time's key and the Shootdodge's Shift (C2SD-T101, left open: no redscript
compiler exists without the game, and a redscript compile error disables every script mod, so an unbuilt edit is
worse than the debt). `init.lua` and `Session.lua` join all three epics (one state machine, one frame order, one
real-save gate): R7 cannot place them under any one ticket and nothing sits above an epic, so they were recorded as a
built membrane under the core epic (C2SD-T95). Verification was a Lua 5.1 parse of every file (26, then 27) plus the
pre-commit hook's zip rebuild; no Lua toolchain is installed, so the parse stood in for the build (R15's spirit). The
hook itself had a defect the work exposed: after a path commit it left the old zip staged in the real index as a
revert (fix C2SD-T102, a post-commit hook, 6061a08). Membranes: the epic and its page feature (C2SD-T98, T99), both
waiting on in-game screenshots and the owner's Nexus page; `membranes.ps1 -Apply` died on a stderr warning half way
through the epic membrane's links (fixed, Agency e579fac). Built: C2SD-T82 (changelog and Status), T96, T97, T100,
T102. Ledger after: 33 of 33 (af96c04, 42f2a43). Against the method: the refactors went into the not-yet-uploaded
3.0.0 zip, whose last in-game run predates them, so the comb moved risk onto the owner's release; the Status line
now says so.
Refinements: (R16) above; (R17) a composition root that joins several epics is recorded as a built membrane under the
core epic, naming every epic it joins, since milestones are not tickets (L5 d); (R18) debt whose only build is the
game's own compiler is filed, approved and left open as an owner step, never edited blind.

**L13. Repo 7, Mods.GTFO.EZ.Shared: the platform repo held a product's code, and its plan ran through five repos.**
Reasoning: `tickets reason GES-T18 --dry-run` (xai) read the epic correctly (F2.2 must exist before F2.1 pins it);
`tickets gaps` proposed `GES-T19 requires GES-T29` and `GES-T21 requires GES-T20` (both taken: pin the version that
carries the plumbing, document what is pinned) and two membranes, whose epic wording ("use its plumbing instead of
local copies") was not taken: the siblings' copies wait for their own combs (R14). Ledger before: 5 of 8 (62.5%).
The three unseated files had history only under Mods.GTFO.EZ tickets (G.EZ-T78, T84, T90), from before the code
moved into this repo: history in another repo's namespace reads as unseated. Comb: `MessageHelper` and
`RemoteEvents` are family plumbing every mod links, with no story: filed as built feature F1.3 (GES-T34 to T36).
`SharedOwner` was credited to GES-T14 (team sync) by history; read, it is the newest-copy-owns election, so it went to
GES-T28 (R12). `InfiniteToggles` (681 lines, three classes) serves one feature, F1.1; a split would be an interface
change, since every consumer links Shared files by name in its csproj, so it was assigned whole. `KitLoot` was the
disorder: only AbsurdItems links it and no sibling has a copy, so it is that product's code sitting in the platform
repo, the reverse of R14. Debt GES-T33 removed it (3f4d61a) after a pulled-forward leaf moved it into AbsurdItems
(GAI-T63, 4098f36, built). Membranes: F2.1 (GES-T38) and E2 (GES-T37), the epic's second feature having arrived with
repo 4's pull-forward (L9). Built: the pin move, one task per consumer repo because a commit names its own repo's ticket
(G.EZ-T164, G.AWPN-T273, GAI-T64, GAM-T100: all four at 3f4d61a, each built clean), GES-T20 closed as done by them;
GES-T21 cut the changelog as v22 (6e4da6c). Each membrane closed on a recorded run: a check that read every pin, every
csproj's Shared links and the overview's file table (all four at 3f4d61a, the seven files listed exactly, each
"compiled by" true). Ledger after: 7 of 7. Left for the owner: the family release and an in-game run, since three mods
now compile the GES-T17 send fix for the first time. Refinement (R19): code in an owner repo with one consumer and no
sibling copies is debt in the other direction: it moves to its consumer before any pin moves past its removal. Tool
limit: regeneration keeps an assigned row for a deleted file (pruned by hand, 744a5e2). Against the method: a
build-only check cannot see the behaviour change three mods picked up with the pin; "one repo at a time" again
touched five repos for one epic.

**L14. The cornerstone: scoped CLIs, leaves then assembly, context carried by handoffs.** The owner, late on
2026-11-30, first: "for separate repos it would make sense to open new clis and let subagents take their part from
there" (MAT-T485); then: "this is a corner stone of getting things done figuring out the order and building that which
has no prerequisites in separate CLIs so they can be assembled in closely related CLI, until all the building blocks are
in order this way you can always be sure that CLIs are concentrating on only the tickets they are concerned with and not
randomly picking up stories because their priority is lowest, still needs to maintain context through it all"
(MAT-T486). The system's response, in order. (1) A brief every repo CLI follows, `docs/buildup/CLI_BRIEF.md` at the
workspace root (e535ac7, MAT-T485), with the cornerstone written into its scope section (161bfc6, MAT-T486): work only
this repo's tickets or the coordinator's explicit list, never the general queue by priority, never /allocate; leaves
first in separate CLIs, then a container's membrane by an assembly CLI in the container's repo once its parts are done;
on closing a leaf, a `Handoff:` note (what was built, its interfaces, where it lives, what the tier above needs). (2) The
handoff notes are the context carried between tiers: an assembly CLI reads its parts' handoffs plus the container's
`## Design` from `tickets reason`, instead of rediscovering them. (3) Four repo CLIs were started on 2026-11-30, each
an agent with its own id, all reporting to the coordinator: 8 Mods.RogueTrader.Brevity, 9 Unstuck, 10 Unreal.Shared,
11 MindAttic.Telemetry (MAT-T485 note). (4) So that the system enforces the rule rather than the brief asking for it,
three stories were filed and approved: M.TIX-T625 "Bind tickets to a CLI" (`tickets scope <agent> <IDs...>`; the queue
and allocation never hand a scoped CLI anything outside its scope, and no other CLI takes a ticket inside it) and
M.TIX-T626 "Handoffs feed assembly" (closing a leaf records a handoff; `tickets assemble <membrane>` gathers the
siblings' handoffs as the assembling CLI's context), both under feature M.TIX-T624 "Scoped work and handoffs" in
M.TIX-T543; and M.ORCH-T2527 "Wave dispatch by scoped CLIs" (from the waterfall, one CLI per independent group of
prerequisite-free leaves, then an assembly CLI when a container's parts are done), which requires both. Against the
record: repos 8 to 10 were mostly built before their CLIs started, by a subagent of the coordinator's session (ledger
commits Brevity 6549b64 at 23:01, Unstuck fcf584c at 23:19, Unreal.Shared 64b62ba at 23:34, with refinement R20 made for
Unreal.Shared in the tools at 23:22, 1c66e29; the brief landed at 23:38), so the coordinator had to tell three new CLIs
what was already done: a handover by message, the very loss of context the handoff rule exists to avoid. Only repo 11
(MindAttic.Telemetry) started cold in its own CLI. Also noted: the enforcing stories sit at queue priority 0 in
MindAttic.Tickets while M.ORCH-T2527, which requires them, is at 480 under milestone MS-109, so by priority alone the
dependent would be offered first; `requires` still orders them (R8 pulls them forward as method stories). The rule
bears on L5: the collisions there came from three agents in one checkout taking sibling stories by queue; scoping binds
siblings to one CLI or leaves the shared edit to the membrane's assembly CLI (R6).

**L15. Repo 9, Unstuck: the handover the cornerstone exists to avoid, and a drift in generated views.** Unstuck was
built almost entirely by a coordinator subagent (ledger 24/24; built stories UNS-T53 to T55, T55 the tray app's
composition root as a built membrane; debt UNS-T56 closed; UNS-T38 and T39 closed, the old `C:\Apps\Unstuck` install
removed after checking nothing used it; membrane UNS-T57 closed on a recorded check-mode run from R:) before the repo's
own CLI opened. The CLI (unstuck-8b) re-checked rather than redid: `tickets ledger Unstuck --check` 24/24, every file
re-read (R12), both membranes confirmed, no open container for `tickets reason` or `gaps`. It found one thing: the
regenerated `docs/USER_STORIES.md` had not been committed when UNS-T40 and T57 closed, so the repo's own view still
showed them open (filed and closed UNS-T58, 2d5d470). Refinement R21: closing a ticket regenerates the repo's ticket
view in the same commit, or the view drifts. Owner step left: MS-75's sign-off (press Ctrl+Alt+U once and confirm the
report). A second finding concerns the record itself: the repo CLI's window hook refused it an edit to this log
("This window is for Unstuck"), which is the scoping rule working as intended; the brief had wrongly told repo CLIs to
write their own entries. From here, a repo CLI reports its entry to the coordinator, which owns this log and commits
it (CLI_BRIEF corrected). The CLI filed its draft as DNHA-T45.

**L16. Repos 8 and 10 before their CLIs opened, and R20.** The subagent that built repos 6 and 7 had run ahead into
8 to 10 before the stop reached it, leaving each at a clean commit point. Repo 8, Mods.RogueTrader.Brevity: reasoning
took `RTB-T279 requires RTB-T278`; ledger 6 of 6, two history credits reassigned under R12; debt RTB-T295 (a dead
fallback to an old capture folder) removed; debt RTB-T294 filed: DialogueSimplify keeps its own Anthropic client and
reads its key from an environment variable, against the single-source table (model calls belong to Legion, keys to
Vault), which needs a Legion story (M.LEGN-T145, proposed for the owner); membrane RTB-T296 filed as an owner step;
RTB-T276 part done (run menu and publish settings, Debug deploys; the Release publish hung twice for about fifteen
minutes after the runtime packs downloaded). Repo 10, Unreal.Shared: the ledger saw nothing of the plugin until
refinement R20, the plugin's own source under `Plugins/` is product, not vendor (fixed in the Agency scripts and in
Tickets, M.TIX-T623); after it, 9 of 9; consumer audit UNRE-T13 and bughunt UNRE-T5 closed (no confirmed bug); v1.0.0
tagged and released (UNRE-T14); membrane UNRE-T24 closed; membrane UNRE-T25 open, filed only after its epic UNRE-T6
had already rolled up closed, because building ran ahead of the membrane step, and its run stalled on the engine's
ZenServer, not the plugin. That last point is a pyramid-order violation of the kind B4 counts (a container closed
before its membrane existed); it is recorded here so P2 counts it. Each repo's own CLI now finishes the rest and
reports its own entry.

**L17. Repo 11, MindAttic.Telemetry: the first repo built start to finish by its own scoped CLI.** Reasoning on the one
open tree (epic M.TELE-T30; features T31, T33): every `tickets gaps` proposal taken (T33 requires T31, T34 requires
T36), one link added by the CLI from the design's own order (T34 requires T32); membranes filed and approved, epic
M.TELE-T46 and feature T47, each with acceptance and a why so `tickets plan check` passes. Ledger 8 of 18 (44.4%) to
18 of 18; no disorder found. Every gap was a wrong history credit or good code with no story: four pre-tree test
tickets cited under the repo's old prefix (`MAT-Tn`, before it had the code M.TELE) were seated into their stories;
eight core files credited to a repo-wide comment-rename task were reassigned to the behavioural stories they serve;
the Unity support files got a built story (M.TELE-T48, SPEC S1.2.2 repointed), and `Directory.Build.props` with a
pre-existing cross-feature session test became the closed epic's built membrane (M.TELE-T49, R13). Built: M.TELE-T32,
the Unity plugin refresh (f1b83aa), which rolled up T31. Left open: T34, verifying a GridGame session in the Unity
editor (owner); T36, blocked by another repo's pending work (GridGame's rename to Convergence, GG-T2260 and T2261, is
not done, so there is no new name to point at); the two membranes and the epic behind them. Refinements: R22, the
ledger's history pick (deepest level wins) favours a broad sweep task over a dedicated story; a sweep is not more
specific, so history credits from repo-wide chores are discounted and the comb reads the file (R12) before accepting.
R23, a commit can cite a ticket under a prefix the repo used before it had its own code; the comb recognises such
tickets by content and seats or links them, rather than counting them as unseated strangers. R24, a leaf blocked by
another repo's pending work is not an owner step: it unblocks when that repo lands, so results record it separately
("blocked by") from "owner steps".

**L18. Repo 12, MindAttic.Helpers: a history credit missed two seated stories, and R21 drifted twice more.**
Reasoning: `tickets reason M.HELP-T29 --dry-run` read epic E2 correctly; `tickets gaps` proposed the epic's membrane
(taken, M.HELP-T42) and an ordering link M.HELP-T32 requires M.HELP-T30 (rejected: a preference, not a dependency; the
two packages pack independently). Ledger 11 of 19 (57.9%) to 19 of 19, no debt. `PiHelper.cs` and
`AbstractArtGenerator.cs` with their tests already had seated built stories describing them exactly (M.HELP-T40, T39)
but read unseated: history credited only the bug-hunt fix that touched them (M.HELP-T22), so the claim beat the account
(R12, and the failure R22 names, here against a story rather than a sweep task). Four files had no story:
`Directory.Build.props` and `run.ps1` (whose only credit, MAT-T304, is a cross-repo rollout ticket in another repo's
tree), and `tools/codex.ps1` with `.claude/hooks/inject-digest.ps1` (one commit, one reason to change); filed as built
feature F1.3 "Repo tooling" (M.HELP-T43, stories T44, T45) under the closed epic E1 without reopening it (R13).
Membrane M.HELP-T42 was rewritten, then proven by a recorded joined run (R9): a scratch app restored the library from
`C:\LocalNuGet` alone and printed `PiHelper.Calculate(10)`; the tool was installed from the same feed, run and
uninstalled. Built: M.HELP-T31 (library pack), T33 (tool pack; its project lacked a version, now 1.0.0; 7ddcb27), T42
(34c2741), rolling up the epic and completing milestone MS-53's work (6 of 6, checks 2 of 2); `tickets plan check`
passes. Owner steps: accepting MS-53 and declining a stale proposed addition (M.HELP-T34, already wont-do) in its
pending queue. Refinements: R25, a rule a coordinator knows is invisible to a fresh leaf subagent unless the CLI's own
prompt to that subagent states it; two subagents broke R21 here, so a repo CLI passes the standing rules (R9, R12, R21)
into every subagent prompt. R26, a milestone whose tickets are all done and checks all pass still reads active while a
wont-do proposed addition sits unresolved; a wont-do addition should not block a milestone.

**L19. Repo 14, JellyFinPoster: finished with no ticket left open, and a composition root across two closed epics.**
Reasoning on all six open containers (JFP-T32 to T37): every design taken as written (it matched the owner table:
Vault, Scheduler, Deploy); two gap-proposed links taken (JFP-T35 requires T34, T37 requires T36); the gap pass's
membrane drafts declined in favour of the membrane step. Ledger 5 of 5 by history, but reading every file (R12) found
three of five credits wrong: `bootstrap.ps1` credited to an image-upload story instead of the one-step-setup story it
implements; `scripts/register_scheduled_task.ps1` credited to a closed story instead of the open task that names it for
removal (JFP-T8); `jellyfin_poster.py` credited to one settings story though it implements about eight stories across
two closed epics, so it was recorded as their built membrane (JFP-T57, R17). Ledger after: 5 of 5, honest. Membranes
JFP-T58 and T59 filed, rewritten, approved; T58 closed on a live run against a reachable Jellyfin server plus a check
that no stray Windows task remains; T59 on a cross-read of the ship decision against the docs and a live run of the
deploy plan. Built by six subagents: JFP-T14 (library pick order), T8 (the self-registered Windows task retired), T31
(ship decision: run in place under the Scheduler's watchdog job, traced rather than assumed), T6 (docs current), and
both membranes. Zero open tickets; no owner steps. Refinements: R27, the ledger silently dropped an assignment whose
"How" cell said `comb` instead of `assigned`; a tool that drops input must say so (filed). R28, inside one repo CLI,
leaves with disjoint files and their `requires` links set before dispatch ran as parallel subagents without
collision, including a membrane unblocked mid-session: wave dispatch works within a repo as well as across repos.

**L20. Repo 15, MindAttic.Browser: the answer was already in a closed epic's own record, and a sandbox that cannot
show the app honestly.** Reasoning and gaps ran clean on all four open containers (M.BRWS-T47 to T50): no missing link
or story; the one link the designs wanted (T9 requires T10) was already in the tree. Ledger 31 of 38 (81.6%) to 40 of
40, no debt: every gap was credit noise. Window files were credited to later fix and rename chores instead of the
seated stories that cover them (M.BRWS-T65, T53); `ClipboardService.cs` and `MainWindow.xaml` were already named in
closed containers' own `ref: built: ...` notes (the way R13 and R17 record built evidence), but the ledger does not read
that prose; `App.xaml` and `Directory.Build.props` had no history. All seven were seated by assigned rows. Built:
M.BRWS-T10, logging to MindAttic.Log through Vault's assigned sink, covering startup, data-changing actions and all
three unhandled-exception paths (15e1640, c07886f), rolling up T48 and epic T47. Left open: M.BRWS-T9's screenshots,
with its parents T49 and T50. Across three capture methods the CLI's display rendered the WPF window's own chrome solid
black while the embedded web view composited normally, so the old, still-accurate images were kept rather than
replaced by a false capture. `tickets plan check` also flags T49 as a single-feature epic (pre-existing, for the
owner or coordinator to fold or plan further). Refinements: R29, a closed container's `ref: built:` note is evidence
the ledger should read as a credit (folded into M.TIX-T631). R30, a measured render (R15) assumes the environment can
show the app honestly; when it cannot, the screenshot stays an owner step and good existing evidence is never
overwritten with a false capture.

**L21. The method flows into the system: what was a brief becomes code in the plan's owner.** The scoped Tickets CLI
(mindattic-tickets-7c), working only an explicit list, closed ten stories in one pass, each one commit with a handoff
note: publishing from a clean `git archive` of HEAD and reinstalling the tool only when no `tickets` process runs
(M.TIX-T620, b32ece9); a claim refused outside the window's own repo, so a ticket can no longer be stranded the way
DNHA-T45 was (T629, b7ea35d); no roll-up of a container with two or more parts unless one part is its membrane, so the
UNRE-T6 violation (L16) can no longer happen, it reports "membrane-missing" instead (T630, d5a7bd0); a scope table,
`tickets scope <agent> <IDs>`, with the queue leaving out tickets scoped to another agent, the owner's cornerstone in
the store itself (T625, ef0d54a); what counts as source as one embedded setting, ending the day's regex drift (T627,
69f39f1); plan check flagging a parent acceptance clause no child covers (T628, 43922d2); a design for milestones
(T610, b34d04b); gaps reading the whole subtree (T611, 1cf9017); model health checked before reasoning (T612,
d60eb0a); proposed stories named properly (T613, f2a828e). Each traces to an entry in this log: L5 (shared files),
L15 (stranded claim), L16 (pyramid order), the owner's cornerstone (L14), and the refinements R5, R11, R16 and R20
(the source pattern). Two stories wait on another session's uncommitted rewrite of the desktop window (T616, T621);
handoffs feeding assembly (T626) and the ledger's credit fixes (T631, T633) are next in the same CLI's scope. This is
the loop the owner asked for: a lesson met while building one repo becomes a rule in the brief, then a story in the
owner repo, then a constraint the system enforces for every repo after it.

**L22. Repo 13, MindPuck.Web: a game whose last step is a person, and a fake camera that cannot aim.** Built by a
subagent inside the coordinator's session (repo CLIs could not start under memory pressure, M.LNCH-T230), scoped to the
repo as a CLI would be. Reasoning on the three open containers (MP-T11 to T13): designs taken; the one gap proposal,
MP-T11's membrane, left to the membrane step; the designs' pointer to Auto.WebNav for driving a headless browser not
taken (Chrome's own debugging protocol sufficed). Ledger 16 of 16 by history, but reading every file (R12) found ten
of sixteen credits partial: the game shell (`main.ts`, `index.html`, `style.css`) joins both features, so it became the
closed epic's built membrane (MP-T22, R13, R17); six core and renderer files serving both the table and the control
schemes went to the epic (R1, R7); the level tool to the story whose acceptance it is. No debt: steer anchoring sits
in the shell by the design document's own decision, and the core copied into C# and C++ by the Unity and Unreal ports
is a deliberate cross-language port, not duplication (R14 does not apply across languages by design). Membrane MP-T23
filed, rewritten, approved and left open (R9): only the owner's real-camera run joins the smoke to the guide. Built:
MP-T14, a smoke that serves the game and drives it in headless Chrome with a rendered face clip as the webcam,
through calibration and all three control schemes (8ac956c); MP-T15, the owner's real-eye guide (3857db3); both
features rolled up. Nothing in the game broke; early failures were the harness. Owner steps: the real-camera session
(MS-1 check 1, which closes MP-T23), and declining two stale proposed additions. Refinements: R31, a smoke on a fake
input judges the path, not the skill: it gives each check room and reports how close it came, so a miss reads as the
harness, not the product. R32, "fix whatever breaks" first separates harness failures from product failures; product
code is touched only for the latter.

**L23. Repo 17, Auto.MidjourneyNav: a tool whose last proof costs money, and a design that argued with its own
tree.** Built inside the coordinator's session under memory pressure, scoped as a repo CLI, with no browser driven and
no paid job spent. Reasoning on the two open epics: AMN2-T4's design taken; AMN2-T5's taken with two corrections, since
it ordered the release tag before the smoke doc against the tree's own link (AMN2-T12 requires T13) and named Vault and
Authentication as owners of a login that lives in MindAttic.Browser's profile. Ledger 0 of 7 to 7 of 7: history
credited every file to tickets under the repo's old prefix (R23), so each file was read (R12) and seated; the API client
and the batch runner each serve two stories of one feature (R1); the CLI and package surface join the closed epic's
three features and became its built membrane (AMN2-T27). One debt: the default model version written in three places,
made one setting (AMN2-T28, 6e381f8). Built: the browser path defaulting to R: with the old path only as a logged
fallback (AMN2-T10, d1529fb); the repo folder in the docs (T11); the one-job check written against the code but not run
(T13). Membranes AMN2-T29 (a free run) and T30 (the owner's one paid job) filed, rewritten, approved, left open. Blocked
by: GridGame's rename (GG-T2260, GridGame.Unity), which also blocks Telemetry's T36 (L17), so a ticket in a repo pinned
last now holds work in two early repos: the pull-forward rule (R8) applies, and the coordinator raises it with the owner
rather than build a pinned product's rename early. Refinements: R33, a close whose ref is its own commit cannot carry
the regenerated stories view in that commit (R21), so each close took a second commit; the close should accept the
staged commit as its ref and regenerate the view inside it. R34, a reasoning pass reads the tree's existing `requires`
links and the SPEC's owner line before it writes an order or names an owner.

**L24. Repo 18, Mods.GTFO.EZ.AbsurdItems: the plumbing had an owner, the blast had none.** Built inside the
coordinator's session under memory pressure, one build at a time. Reasoning on GAI-T46 and T47: designs taken with two
corrections each (an order that was a preference, and owners named against the SPEC's own owner line, R34). Ledger 14
of 22 (63.6%) to 23 of 23: eight files credited only to old tickets never placed in the tree, and five of the fourteen
"accounted" credits wrong on reading (R12). Old tickets for the master switch, clamps and settings import were placed by
content under a new built feature (GAI-T65, R23); `Plugin.cs` became E1's built membrane (GAI-T67). Debt moved onto
helpers the family's shared library already had (R14): changed defaults (GAI-T68), host values (T69), sounds (T70). None
was a drop-in: the mod's migration marker had its own key, so carrying it into the family key once was part of the
debt or upgraded installs would re-run migrations over players' values; and the mod read host values per entry where
the family swaps them in memory, so seventeen readers changed and host values now pass the settings' range clamps.
Dead code removed (GAI-T73). Two copies have no owner yet: blast code ported from AbsurdWeapons and already drifted
(that copy keeps a blast out of a low ceiling, this one does not), and four small family helpers (GAI-T71, T72, left
open). Built: the compatibility rule naming the two types GTFO.EZ finds by reflection (GAI-T33) and docs matching v22
(T48); the membrane of feature F2.1 (GAI-T74) closed on a recorded cross-read, 36 of 36 checks of rule and docs against
the source and the host mod. Epic rolled up; plan check complete. Owner: the co-op drop, now also the first real run of
the marker carry and the host-value swap; declining a stale proposed addition (R26). Blocked by the family release
(G.EZ-T143) and a shared-library story the repo agent could not file, filed by the coordinator. Refinements: R35, R14's
third case: copies whose owner repo has no helper yet surface in a sibling's comb after the owner's comb has passed;
the sibling reports them and the coordinator files the pulled-forward story in the owner repo, the sibling's debt
`requires` it. R36, consuming an existing helper is a reading of its semantics, not a diff: storage keys, read paths and
validation may differ, and the difference is part of the debt (here a one-time marker carry). R37, a close made before
its commit, with a paths-and-subject ref and the hash in the handoff, lets the regenerated view ride in the ticket's own
commit (a workaround until M.TIX-T635). Against the method: two more behaviour changes went into a published mod with
only a build as proof until someone plays it.

**L25. Repo 20, MindAttic.Docs.Wiki: one product living inside another's site, and a move that spans three repos.**
Built inside the coordinator's session under memory pressure. Reasoning on epic DW-T10 and feature DW-T11: designs
taken, DW-T10's with corrections (credentials come from the Vault; the deploy is `deploy.ps1`; other repos' docs are
gathered by MindAttic.Docs); four gap links rejected, two already ordered by leaf links (R34). Two steward tickets
(DW-T17, T18) were false fails: the milestone steward read `exists:` URL targets as repo paths, while live both checks
pass. Ledger 0 of 5 to 8 of 8, every row read (R12); four product files (PHP settings, `.htaccess`, `site.json`, the
logo) are invisible to the ledger's source pattern. The comb found the shared skin carrying the GLMZ wiki's book reader
(about 300 of its 439 script lines), visible on the docs wiki as a "Books I've read" menu: debt DW-T19 removed it and
gave the skin a hook for a site's own add-ons (9bc3b09); the measured render (R15) caught two general rules cut by
mistake, restored (491d5ab). Debt DW-T20 replaced a drifted fork of GLMZ's deploy with one deploy that takes a site
folder (dbc55ad), proven by a live redeploy with nothing changed. DW-T12 asked for edits in three repos; it was narrowed
to this repo's part (the engine moved here, 24f20e3) and proven by a real sync run from here, which exposed an engine
defect fixed as DW-T23 (wrong `tar` under Git Bash; quotes stripped from gh's `--jq` filter by Windows PowerShell 5.1,
62b2673). Membranes: E1's built membrane (DW-T21); E2's (DW-T22) relinked to wait on Prose (PRS-T1411) and a Scheduler
story, filed by the coordinator. Refinements: R38, the milestone steward checks an `exists:` URL as a repo path (filed
against the steward). R39, site configuration (`.php`, `.htaccess`, `site.json`, svg logos) counts as source in a site
repo. R40, a shared asset can hide one product inside another's site; the comb reads shared assets for content that
belongs to a sibling, and the measured render guards the split. R41, a story whose acceptance names edits in several
repos is narrowed to this repo's part; the cross-repo join goes in the membrane, which `requires` the other repos'
stories. R42, the commit gate attributes a CLI's edits to the last ticket it looked at, not the one it works (MAT-T487).
The coordinator's ruling on R7 against R1 for `md2wiki.py`: one converter whose index and pages are one output has one
reason to change, so R1 holds and it is not debt; R7 makes a file debt only when its two features would change it for
different reasons.

**L26. Repo 16, KnowYourMech: a leaf that widened an input made work for its sibling.** Built inside the
coordinator's session under memory pressure. Ledger 6 of 8 to 10 of 10: four of six history credits named the wrong
story and two files were unseated only because their commits carried the repo's pre-rename prefix (R12, R23). The comb
found two disorders a quick reading would call modest: `app.js` held both the quiz and the picture picker, and the
picture-source patterns lived twice, in the browser and in the Python harvest, already drifted. Both were filed as debt
under the closed image-pool feature without reopening it (R13) and built (KYM-T37, a split into `pictures.js`; KYM-T38,
one `sources.json` both sides read, so live pictures now get the harvest's exclusions too); each closed on a measured
render (R15), and the first render caught a helper the split had dropped. `index.html` became the first epic's built
membrane (KYM-T39); the open epics' membranes (KYM-T40, T41) stay open. The top-up harvest (KYM-T29) closed only after
a new source was added, since the six existing sources held 22 or 23 usable pictures for three chassis; that new source
then supplied the one name leak the review found (a card scan with the 'Mech's name readable), so the `requires` link
the gaps pass proposed between the review and the top-up was right. The full leak review (KYM-T30) was stopped by the
memory reaper after about 650 of 1,512 pictures; the review, the re-harvest that is KYM-T41's run, the deploy and the
live play check stay open for an agent, and only the milestone's final sign-off needs the owner. The reasoning pass's
design for the image-pool epic was rejected: it named four platform repos as owners of a static site that uses none
(R34). Refinements: R43, `tickets reason` without `--dry-run` makes a second model call, so the design written can
differ from the one reviewed; the reviewed design is the one written. R44, a history credit moved between two runs with
no new commits, so history credits are unstable as well as unverified (supports R12's rule that only assigned rows
count). R45, a long local job (OCR over a whole image pool) runs in resumable chunks, so a reaped run keeps what it read.

**L27. The machine became the bottleneck: memory, then the plan's own database.** From about 00:00 on 2026-12-01 free
memory stayed between 0.5 and 4 GB of 32 (a backup client held about 3.8 GB; finished repo CLIs held up to 1 GB each
in their process trees; SQL Server, builds and the coordinator the rest). Effects, in order: Claude Code reaped
background watches and a nudge command for memory pressure; seven repo CLIs launched under pressure hung at start and
never became sessions (M.LNCH-T230); the coordinator fell back to repo-scoped subagents in its own session, which add
little memory, two at a time; a long OCR review was reaped partway (L26, R45); the Tickets CLI's builds were killed and
held; an emergency hook refused all tool calls below 1 GB free; and finally SQL Server, which holds the ticket database,
stopped answering ("connection closed"), which halts every step of the method, since reasoning, comb, membranes and
closes all go through Tickets. The coordinator ended the five finished repo CLIs it had launched (all work pushed) to
free memory, and adapted the method: R46, under memory pressure a repo's build-up splits into a plan phase (reasoning,
comb, membranes, plan check: reads and ticket commands only, recorded in `docs/buildup/PLANNED.md`) and a build phase
(debt and leaves, needing compilers, engines and browsers) run when memory allows; the plan phase keeps the order
moving and the code accounted for. R47, finished CLIs are ended as soon as their repo is recorded, by the system that
started them (noted on M.ORCH-T2527), and launches are capped by free memory, not by usage. Measured against the
pre-registration, this is a limit of the case, not of the method: the paradigm's throughput is bounded by the machine
that hosts its agents and its plan, and its plan is a single point of failure (when the ticket database stops, so does
every agent). At the stop, repos 1 to 7, 9, 11 to 15, 17, 18 and 20 were done; 13 and 16 done but for owner steps and one
agent leaf each (16's leak review, deploy and live check); 8 and 10 partly done; RusNet (19) halfway through its plan
phase, uncommitted.

**L28. Pulled forward into Mods.GTFO.EZ.Shared: the blast and the helpers found an owner.** Filed by the coordinator
from AbsurdItems' comb (R35) and built in the owner repo only, without touching its consumers. The two blast copies
were read for meaning, not diffed (R36): AbsurdWeapons' copy is the reference because it keeps the sight line out of a
low ceiling; AbsurdItems' falloff takes an inner radius, of which AbsurdWeapons' formula is the zero case; the flash
stays in each mod, because the game's runtime registers components by full name and a shared one would collide. Built:
the blast as GES-T40 (004971c) and the four family helpers as GES-T41 (3010be8), each copy found to behave the same, so
each moved unchanged; ledger 7 of 7 to 13 of 13. Closing the last part auto-closed the feature before it had a
membrane, because the installed `tickets` predates the guard already built (M.TIX-T630) and still awaits its clean
reinstall (T620): a fix landed in source protects nobody until it is installed. The feature was reopened and its
membrane (GES-T42) filed, but `tickets membranes --apply` on a container whose parts are all closed linked nothing, so
the links were added by hand (filed, M.TIX-T641). GES-T42 closed on a recorded joined run: a temporary copy of
AbsurdItems compiled both parts beside its own same-named types, nothing committed to the mod. The coordinator filed
the consumers' debt with the handoffs' exact change lists: AbsurdItems (GAI-T71, T72, already filed), GTFO.EZ
(G.EZ-T165) and AbsurdWeapons (G.AWPN-T274), each requiring the Shared stories. Refinements: R48, a shared type with
the same name as a consumer's own compiles silently and the consumer's wins, so a consumer's debt deletes its copy and
the joined run proves the two coexist only until then. R49, a fix is effective only once installed: when a story
changes the tools every agent runs, its install is part of its done, not a later chore. Against the method: the
ceiling fix reaches players only when each consumer's debt lands, and it will be proven only by a build until someone
plays it.

**L29. Repos 19 and 21 to 26, the plan phase alone (R46).** One agent ran reasoning, comb, membranes and plan check on
RusNet, MindPuck.Unity, Unity.Shared, MindAttic.Storage, MindPuck.Unreal, MindAttic.Docs and Android.Emulator.Suite,
and built nothing; each is recorded in `docs/buildup/PLANNED.md` (e4b4826). Five ledgers read 100% by history and all
needed reading (R12): Storage's 26 files were all credited to its rename sweep (R22), Android.Emulator.Suite's tools
to a GridGame ticket from before the code moved (R23). Filed: seven debt stories, six built stories, twelve membranes.
Disorders found: a schema parsed outside its model and a report fetching a web font against its own law (RusNet); a
session mute inside a profiles facade, parsing the command line a second time (Unity.Shared); a launch session inside a
window's code-behind and one file holding four features' types (Android.Emulator.Suite); a credential scanner copied
into three repos with no owner (R35, filed by the coordinator in Vault). The two frozen game ports needed no debt:
their shells mirror the web game's by design, and the faithful-port rule outweighs a literal R7 there. Storage's Azure
code was assigned to the removal story already planned, not filed again (R50: planned removal is not new debt). The
reasoning model named a platform owner the SPEC does not use in every one of the seven repos, and R34 caught each by
reading; eight of nine gap links repeated a leaf link already present (the fix, M.TIX-T611, is built but not yet
installed, R49). Refinements: R51, a membrane must not require the owner's sign-off feature; where the last feature is
the sign-off, the sign-off requires the membrane (rewired MAD-T27, AES-T44). R52, steward check tickets under an epic
count as its parts; close those a milestone's own tasks cover before filing membranes. R53, a closed container missing
its level labels leaves its files unseated. R54, plan check reads one parent, so a task that also belongs to an Agency
rollout makes its own feature read empty. R55, under database pressure a create can land and still time out; list the
repo's tickets before filing again (RN-T35). Against the method: debt went into a released product (RusNet 1.0) and a
deployed one (Android.Emulator.Suite) whose only proof will be a build, and that build is deferred.

**L30. Repo 19, RusNet: two debts built, the cutover held by the workspace's own rollout.** Build phase inside the
coordinator's session (repo CLIs still hang at launch even with memory free, so the fault is the Launcher's,
M.LNCH-T230). Debt RN-T36 moved schema parsing from the CLI into `Scan.from_dict` beside `to_dict` in the model; a report
rendered from the same JSON by old and new code was byte-identical, so "no behaviour change" was measured, not claimed
(6e1b46a). Debt RN-T37 removed the report's web-font links; a measured render with the network on and off showed one
request per page where before the report reached two font hosts (8c1cefa). Ledger 39 of 39 before and after. The rest of
the repo (RN-T20, T21 and membrane RN-T38) waits on MAT-T289, the workspace's spot-check publish and deploy rollout in
MindAttic.Agency, which also holds MindPuck.Unity and MindPuck.Unreal: a platform story in the coordinator's own repo
holding three products, so it is pulled forward (R8). Refinements: R56, a measured render proves the page renders the
same online and offline, not that it renders as before; when a debt changes a look on some machines (here the font
falls back to the system font where it is not installed), the acceptance names the intended appearance and the owner
approves the change.

**L31. Repo 26, Android.Emulator.Suite: two moves built, and a plan link that held a fix hostage.** Build phase inside
the coordinator's session. Debt AES-T41 split one file holding four features' types into one file per feature
(41af0f3); debt AES-T40 moved the launch session, the cutout overlay and the package read out of the window's
code-behind into their own classes, leaving the window with no device commands (17cb958). Each closed on its build plus
one recorded run: the window opening with its catalog of 126 devices, and the command-line launch reaching the
session's own check. Ledger 9 of 9 to 16 of 16. AES-T20 (device photos) stalled half done on a source behind a bot
check and stayed open with six photos in. The agent found the plan holding a fix hostage: AES-T21, which repoints the
app at where GridGame publishes today, was linked as requiring AES-T23, the update for GridGame's not-yet-decided
rename, so a fix that could land now waited on another repo's open decision, and the whole launch epic with it. The
coordinator removed the link and sent the fix back to be built. Refinements: R57, a pure move takes the history credit
for the files it creates, so the ledger rewrites ownership unless a move carries the moved code's earlier credit (noted
on M.TIX-T631). R58, a pure move's acceptance is the build plus one path through the new class; exercising every path
(here, booting four emulators beyond the memory budget) belongs to the membrane. R59, a leaf can stall half done on an
outside source; the partial work is committed and the leaf stays open with a note saying what it needs. R60, a
`requires` link on a fix that could land on today's names is a planning error: link a fix to a pending rename only when
the fix cannot be written without it.

*Correction to L31:* once the link to AES-T23 was removed, AES-T21 was built and closed (baee19a), so the launch epic
no longer waits on GridGame's rename.

**L32. Repo 25, MindAttic.Docs, the build phase: a hub that publishes itself, and a public copy of a private source.**
Built inside the coordinator's session while repo CLIs could not start (M.LNCH-T230). Three leaves were built lowest
first, each checked by running `build-hub.ps1` on a scratch copy. MAD-T14 made the hub a section of itself: its own
`docs/` are staged from its own checkout, with `docs/overview.md` as the front page (4439b4f). MAD-T16 copies the
workspace's ECOSYSTEM.md and the waterfall into the hub's `docs/source/` (3911097). The hub is public and the waterfall
names every repo, so each private repo's rows and section are removed and the copies are secret-scanned before they are
committed; CI cannot read the private workspace, so it publishes the committed copies. MAD-T18 names every public `wip`
repo the hub does not carry, with the reason (330753e). The scratch run caught one mistake: an empty repo showed up as
an empty card, and it is now reported instead. The membrane MAD-T27 closed on a recorded joined run (R9): full rebuild
46659814464, then the wiki sync, then page checks of the hub's own pages, both source pages and the Main Page's links;
the 81 cards plus one reported repo equal the 82-repo roster, with none in both. One full run failed when a leaf's
push landed while it was running, because the workflow does not rebase before pushing. Ledger 4 of 4. The debt MAD-T26
waits on Vault's shared scanner (M.VALT-T241); the owner's sign-off MAD-T20 is all that remains. Refinements: R61, a
copy of a private source kept inside a public product goes stale unless a job owns its refresh, and it is filtered for
privacy when it is written, not when it is read (the portfolio snapshot, unchanged since MAT-T351, shows the first
half). R62, a long publish job that pushes must rebase before its push, or any leaf landing during the run fails it.
Against the method: the approved ticket asked for private material on a public wiki, and the conflict was resolved by
a filter chosen by the building agent, not by the owner; it is recorded here for the owner to overrule.

**L33. Repo 22, MindAttic.Storage, the build phase: a docs membrane closes on a cross-read, and a cascade outran the
owner.** Built by an in-session subagent. M.MDIA-T4 added four NUnit tests of `AddMedia`, checked by build only
(9cf80aa); M.MDIA-T10 rewrote the overview to lead with the local-disk store under an "Azure is frozen" notice
(39a4031); M.MDIA-T36 gave `MIGRATION.md` a switch section naming the two consumers, Prose.Core and IdeaCms.Blazor, read
from their own project and setup code, with their follow-ups PRS-T1408 and IDEA-T213 (a57d29d). The membrane
M.MDIA-T57 had no build to run, so its recorded run (R9) was a cross-read: follow the overview's new link to the switch
section's heading, then check every code span on both pages against the source, 34 API names, none missing (65d5a5d).
Ledger 27 of 27. The closes cascaded through three features and two epics, so milestone MS-57 reached 9 of 9; one of
those epics was the single-feature epic the plan check had left to the owner ("fold it or plan more"), and the cascade
closed it anyway. A claim from a session no longer alive blocked the agent's own claim until it was released by hand.
The removal branch (T54, T56, T58) stays open, blocked by PRS-T1408 and IDEA-T213. Refinements: R63, a roll-up stops at
a container the plan check flagged for the owner; R64, a membrane joining documents closes on a cross-read (the
reader's links resolve and every code span names real source), mechanical enough for the tool; R65, a claim whose
session is gone lapses. Against the method: where the open work was mostly prose, the ceremony (two commits per close,
ledger, SPEC rows, handoffs) outweighed the work.

**L34. Repo 21, Unity.Shared, the build phase: two leaves built, every membrane waits on one rename elsewhere.** Built
by an in-session subagent. The plan left two leaves free of prerequisites: the exhaustive hunt (MAU-T24) and the debt
MAU-T42. The hunt read every file in the package and found one real bug, `JsonObject.GetFloat` turning a number beyond
float range into an infinity, filed and fixed as MAU-T46 (1b6f5dd). It dropped a second candidate, statics surviving
between play sessions with domain reload off, only after reading that setting in all thirteen consumer projects: every
consumer reloads the domain. The debt moved the session mute and the command-line and environment parsing out of the
profiles facade into one `SessionSwitches` reader, with obsolete forwarders for one release (94031e5). The engine side
has no project file, so a scratch netstandard2.1 project referencing the installed editor's core DLLs compiled it in
about thirty seconds without opening the editor. Ledger 19 of 19 to 23 of 23; closing the hunt rolled up its feature
MAU-T27. Everything else, the consumer compile, release 2 and all three membranes, waits on GridGame's rename
(GG-T2260), now the single decision blocking the most work across the order (Telemetry, MidjourneyNav,
Android.Emulator.Suite and this repo). Refinements: R66, a package for an engine is compile-checked outside the
engine by a scratch project against the engine's own assemblies, a build check every package of that kind can share;
R67, a candidate bug that depends on a project setting is judged by reading that setting in every consumer, not
assumed; R68, once a debt moves code, the ledger rows the plan assigned to the debt return to the feature that owns the
behaviour, and the debt keeps only the files it created.

**L35. Repos 27 to 32, the plan phase: a comb that could not see the mod it combed, and before-rates the comb itself
inflated.** One agent ran reasoning, comb, membranes and plan check on MindAttic.Media.Viewer, AssetForge,
Mods.GTFO.EZ, Mods.Cyberpunk2077.WebSlinger, MindAttic.SpeechRecognition and ProcessLogger, and built nothing (R46);
each row is in `docs/buildup/PLANNED.md`. To keep six repos' code out of one context, one read-only subagent per repo
read every file and proposed assignments, and the agent spot-checked them before filing. History credits failed
throughout (R12, R22): Media.Viewer's credits were mostly a rename sweep, SpeechRecognition's composition root was
credited to a provider story, ProcessLogger's built stories were parented in other repos' rollouts, and GTFO.EZ's base
tuning, most of the mod, had no feature at all and was filed as built (G.EZ-T166 to T171). Filed in total: 28 debt
stories and tasks plus two fixes, 26 built stories and built membranes, and 13 membranes. The comb found by reading
alone that SpeechRecognition's demo could reach a paid provider without the owner's consent when its provider was
switched (SR-T36). WebSlinger showed the starkest limit: its ledger read 100% while never listing `init.lua`, the
2,797-line file that is the whole mod, because the installed tool still treats `bin/` as vendor; R16 had been logged
but never reached the tool (R49), and ShootDodge's 100% stands only on hand-written rows.

Two measurement effects bear on the pre-registration. GTFO.EZ's rate rose from 13 to 22 of 34, and ProcessLogger's
from 4 to 46 of 49, before any assignment, only because newly filed built stories carried commit refs: a before-rate is
a property of when it is taken. And the membrane tool filed an empty membrane once a closed baseline story sat under an
open single-part feature. The reasoning model fell back from one provider to another mid-pass and returned generic
designs. Copies with no owner story surfaced three times; the coordinator linked Media.Viewer's app-bus client to
Relay's existing client story (M.RLY-T42) and filed the family player-name helper in Mods.GTFO.EZ.Shared (GES-T43);
the camera code WebSlinger shares with ShootDodge has no owner repo at all. A fourth is a contradiction in the source
itself: ECOSYSTEM.md sends every model-provider call through Legion, yet names SpeechRecognition the voice block, which
keeps its own speech-to-text clients, and Legion has no speech-to-text story; that is for the owner. Refinements: R69,
a layout rule for game mods beats the vendor rule, and a manual ledger row counts; R70, the before-rate is captured
before any filing, strengthening R44; R71, a membrane is filed only for a container with two or more open parts; R72,
the reasoning step names the model that answered and flags a fallback; R73, a ticket whose only parent sits in another
repo is unseated in its own tree; R74, arguments with embedded quotes go through a file, not the command line. Against
the method: debt again went into a published mod whose only proof will be a build and someone playing it, and
delegating the reading to subagents is itself a handoff whose detail could only be spot-checked.

**L36. Repo 16, KnowYourMech, completed: the membrane run caught the review's own bug, and a deploy marked the owner's
proved an agent's.** Continues L26. With memory back, the name-leak review was rebuilt to run in chunks, one chassis at
a time with its results saved after each and a stop below 2 GB free (R45), and it read the whole pool of 63: three
pictures still showed their own name, one card scan from the source the top-up harvest had just added (the leaf that
widened the input, as L26 warned) and two painted miniatures whose base labels the blur had missed. They were dropped
and their source pages excluded. The image pool's membrane was then run for real: the three short chassis were
re-harvested to 24 each, none of the excluded pages came back, and a re-read found nothing. That run also showed that
the review's resume key named file slots rather than pictures, so a re-harvest reusing the same file names would have
counted new pictures as read; the fix went in under the membrane as the joining work. The deploy, which the plan had
marked as the owner's, proved an agent's: MindAttic.Deploy runs unattended and all 1518 live files matched the build.
A headless play of that same live build at desktop and phone width passed every behaviour in the acceptance, and with
the hash check it closed the live-site membrane on one recorded run of one build (R9). Ledger 6 of 8 to 10 of 10; two
debts and three membranes filed and closed; the repo ends with no open ticket and milestone MS-32 at 12 of 12, waiting
only on the owner's own play and sign-off. Refinements: R75, a resumable job keys what it has done on the content,
never on a reusable slot (refines R45); R76, a defect a membrane run finds in a closed leaf's tool is fixed under the
membrane, as the work that joins the parts, not by reopening the leaf. Two earlier findings recurred: `reason` again
wrote a different design from its own dry run (R43, approved as M.TIX-T640; the coordinator first logged it as new,
and the tool owner caught the duplicate), and a history credit moved between two ledger runs with no
new commit, so a credit is unstable as well as unverified (R12, R44).

**L37. Repos 8 and 10, Brevity and Unreal.Shared, finished: two stalls with one cause, a disk the method never
measured.** Both repos' earlier CLIs had been ended under memory pressure before recording. One left a Release deploy
"hung" (RTB-T276); the other left a membrane whose recorded run stalled on the engine's cache server (UNRE-T25). Read
for cause rather than retried, both came down to one drive: every cache on the machine (NuGet's packages, the temp
folder, and Unreal's derived-data cache, which also holds its cache server's data) sits on one hard disk that measured
0% idle with a queue of 7 to 29. The Brevity publish was not hung. A stack sample showed it hashing a first-time
runtime package at 30 to 50 KB/s, and each earlier stop had thrown the half-unpacked packages away, so every retry
began again. Let finish once, the restore took three minutes and both Release tools deployed and started (f750e9f),
closing the tool-deploy epic by roll-up. The Unreal membrane got as far as the plugin's "Headless on" line under the
6 GB memory floor, then spent its budget rebuilding a cold cache, so it stays open as an owner step with the exact
command and proof line in its note (R9). Brevity's own membrane, the gallery check, waits on the owner's game and
account. The installed ledger tool again lacked an earlier refinement (R20: an engine plugin's own source counts), and
the committed ledger was kept rather than overwritten by the dry run (R10, R49). Refinements: R77, a step that is slow
but alive looks hung, and stopping it loses its partial work, so a step is sampled (stacks or I/O counters) before it
is declared hung; R78, a membrane whose joined run launches an engine needs a warm cache or its own fast cache path to
fit a memory and time budget, and an "it starts" check allows for a cold first start; R79, the machine is part of the
build: where its caches live and how busy that disk is belongs in the plan as much as free memory does. Against the
method: the recorded runs here measured the machine more than the code, and the method had no step that checks the
disk its agents write to.

**L38. Repo 31, MindAttic.SpeechRecognition, the build phase: a spend guard that checks every endpoint, and membranes
waiting on leaves outside the brief.** Built by one in-session agent working two repos in turn. The fix SR-T36 made the
demo's spend guard list every endpoint the chosen provider can reach and fail closed on an unset, non-local or unknown
one (a71e4a6); its recorded run made no paid call: three configurations were refused, including the one the comb had
found reaching a paid API unapproved, and one wholly local configuration started. The debt SR-T35 moved final-segment
enrichment out of the session manager into its own builder (ff81354), and "no behaviour change" was measured, not
claimed: the same local relay check printed identical finals from a scratch build of the previous commit and from the
new one. A vendored script the demo never loaded was removed (fb037de). Ledger 43 of 43 to 44 of 44, the manager's
row returned to its feature (R68). Both membranes stayed open with their exact local runs written down, because the
features they join still hold unbuilt agent leaves (SR-T10, T11, T13, T26) that the coordinator's brief had not listed.

**L39. Repo 32, ProcessLogger, the build phase: a hook given back to its owner, and an owner that could not yet own.**
Same agent. PL-T72 wired the unused server-side sort through rather than deleting it, so the database orders the whole
record before the viewer takes its top rows (bf75a80). PL-T70 deleted a drifted copy of the quickload hook: the shared
copy already ran for every login and had stood aside only because this one existed, so the recorded run was the shared
hook restoring a scratch quicksave (172cb24); eleven other repos still carry copies. The debt PL-T71 could not be
built: MindAttic.Components, the owner of controls, ships its web package only as pinned CDN links and a copy into its
own sites, so an offline desktop viewer cannot consume it. Reading for it also showed that the closed story PL-T31
claims a settings cog opening Vault that does not exist. The coordinator filed both missing stories: the delivery
route in the owner repo (M.COMP-T291, proposed, being new scope) and the cog as a fix here (PL-T76, a follow-up of the
closed claim); the debt requires both. Both membranes stay open on unbuilt leaves. Ledger 49 of 49 to 48 of 48.

Refinements from L38 and L39: R80, a membrane's brief names the open leaves under its parts, or the membrane cannot
close in the same session; R81, a debt that claims no change in behaviour is proven by one recorded run on a scratch
build of the previous commit and of the new one, diffed; R82, a closed story's claim is read before a debt builds on
it, and a claim that does not hold becomes a fix following up the closed story; R83, a library that ships only to its
own sites is not yet an owner for a consumer of another kind: an R14 debt onto it first needs a delivery story in the
owner repo. Against the method: builds stalled for minutes under other agents' contention and needed repeated kills
(R79), and the workspace root always carries other sessions' unstaged changes, so "rebase only on a clean tree" can be
followed there only by luck.

**L40. Repo 27, MindAttic.Media.Viewer, the build phase: seven debts and two fixes built, the membrane left to leaves
outside the brief.** Built by an in-session subagent working only the fix and debt leaves named in its brief: M.MVIEW-T91
(the Vault slideshow interval, until then never read), T98 (an old installer cleanup dropped from `run.ps1`), T94
(parsing apart from collection building), T99 (media kinds and `preview.json` from the Media.Capture.Sets package,
whose rules were read first and won where they differed: album art and partial downloads are now hidden), T95 (one
decoder, one shell thumbnail), T93 (trim in its own controls behind a small host interface), T97 and T92 (the window's
code split into one partial per epic in five committed steps), each checked by a build. T97's acceptance asked for a
look before deleting the video overlay; the look, made by reading the library rather than clicking, found the
right-click menu could never open over video, so the layer was wired and filed as fix T101 instead of removed: a
removal task turned into a fix. Every moved file's row went back to its story (R68); the ledger rose from 39 to 49
files, still fully accounted, though the tool kept two rows for deleted files that had to be removed by hand (R19
again). One recorded launch on a scratch folder showed the listing and the slideshow working. It also showed what a
build cannot: three no-behaviour-change refactors of UI code rest on one run that never touched trim, so the owner's
hands are asked for a trim and a right-click over video. The membrane stayed open because its parts' leaves lay outside
the brief (the case R80 now covers); T96 waits on Relay's client (M.RLY-T42). Refinements: R84, on a machine shared by
many agents a .NET build runs single-node without the shared compiler (`-m:1 -nr:false
-p:UseSharedCompilation=false`), which finished in seconds where multi-node builds sat idle for ten minutes; R85, a
removal task's acceptance check can turn it into a fix, and the fix is filed as its own ticket; R86, a no-behaviour-
change refactor of UI code is proven by a run that exercises the moved behaviour, or the gap is named as an owner
step, not covered by a build.

**L41. Repo 28, AssetForge, the build phase: a baseline run found the defect before the membrane did.** Built by an
in-session subagent, which worked the leaves itself rather than one subagent each, to keep the before-and-after
comparisons in one view. Both debts were proved to change no behaviour by comparing outputs with a baseline binary
built before the edit (R81): AF-T31 gave the alpha bounds one owner, with clean and crop outputs byte-identical
(4c1e944), and AF-T32 computed the normalise transform once, a static model and a skinned five-clip model giving
byte-identical output (15f3bc7). That baseline run had already shown, before any membrane was built, that the closed
AF-T13 threw on a model whose skinned mesh sits at the scene root; R76 held the fix for the membrane AF-T33 (48ae226).
The brief had named only the debts and membranes, but the membranes required five feature leaves, so the agent built
them in the plan's order (the case R80 now covers): the shared run menu (AF-T19), a `cut` command pixel-identical to
GridGame.Studio's Python (AF-T26), engine profiles limited to pivot and units because each engine's importer owns the
axis conversion (AF-T28), licences read from the packages (AF-T21) and the docs (AF-T23). AF-T34 ran every documented
command against the installed Release tool; AF-T33 joined clean, crop, cut and normalise under every profile in one
scratch run. Ledger 11 of 11 to 18 of 18; nine leaves closed; only the owner's sign-off on real art remains. The run
also showed a sibling broken today, GridGame.Studio's tools still pointing at the pre-move asset folder; its ticket
already existed (GGS-T47) and was given the evidence. Refinements: R87, the joined flow is run once on sample input
before the first debt as well as at the membrane, so a defect in a closed leaf surfaces at leaf time; R76 is amended:
a defect found before the membrane exists is filed as its own fix leaf, and only one found by the membrane run is fixed
under the membrane. Against the method: holding a known defect for a membrane that did not yet exist cost a commit and
delayed a fix for no gain, which is what the amendment removes.

**L42. Repo 27, MindAttic.Media.Viewer, the second build pass: the leaves under a membrane's parts, and two fixes seen
at last.** Under R80 the agent built the test project (T41) and the collection tests (T50), each checked by build only,
which rolled up both features under E6, and the single-preview-root story (T85), whose close rolled up its feature and
the epic the plan check had flagged for the owner to fold, settling that decision as a side effect (R63 again, now
M.TIX-T668). E6's membrane T100 had its joint (one test assembly, both fixtures, a shared temp-folder helper) but not
its evidence, since its acceptance names the owner's `/test`: a membrane written around a run only the owner may make
stays open however complete it is. The pass's recorded run was the app itself: it played a test clip, a real
right-click over the playing video opened the menu that fix T101 had wired on the strength of a code reading, and
marks set by key then Save as new wrote a four-second trim the window reloaded at once. Two claims L40 could only
assert became things seen (R86). Ledger 52 of 52. Refinements: R88, a membrane's acceptance names an agent's run (a
launch, a joined command) or is marked the owner's from the start; one naming `/test` can never close on an agent's
work; R89, a background agent driving a desktop app needs a foreground unlock and a foreground check before every
input, and its scripted keys can act on the app itself (an Esc meant for a menu closed the window).

**L43. Repos 31 and 32, the second build pass: every agent leaf under the membranes, and three ways a run reaches past
its own ticket.** Under R80 the same agent built the leaves L38 and L39 left. In SpeechRecognition it closed SR-T10,
T11, T13 and T26 (version 1.2.0 packed to the local feed), and both membranes closed on recorded local runs (R9): three
utterances gave three finals, none repeated, with the speaker-labelled messages arriving late as designed (SR-T38); and
a scratch host restoring 1.2.0 from the local feed alone resumed across a drop mid-utterance with the same session and
indices (SR-T39). A fake server that mimics a live refusal turned a bug seen only against the paid service into a local
check. The roll-up then closed SR-T24 and the feature above it although SR-T24's own `requires` on the still-open
SR-T22 had not cleared; the agent reopened both, and the tool fix was sent to the tool owner. Only the paid live check
(SR-T22, SR-T25) is left, every prerequisite now closed. In ProcessLogger it built the Vault settings fix PL-T76, then
PL-T28, T9, T7, T44 and T52; PL-T9's recorded run found that PL-T28's log policy was overridden by the logging
library's own defaults, so PL-T28 was reopened and fixed. Both membranes stay owner steps because their runs need the
logger elevated; the unelevated half of one passed. The pass also surfaced a 13.6-second filtered query, filed as a fix
(PL-T81), and a consumer outside the order that can now drop its own copies: Gadfly's resume buffer and duplicate-final
filter duplicate SpeechRecognition 1.2.0, which Gadfly's own comb, pinned last, will file as debt (R14). Ledgers 45 of
45 and 50 of 50. Refinements: R90, a fake that reproduces a live service's refusal turns a live-only defect into a
local check, so a membrane need not wait on paid access; R91, a container rolls up only when its own `requires` links
are closed as well as its children; R92, a leaf's recorded run can catch a sibling's defect, and the sibling is
reopened and fixed under its own ID, not the finder's; R93, a membrane whose joined run needs elevation is an owner step
for an unelevated agent, and its note splits the run into the halves that do and don't.

**L44. Repo 29, Mods.GTFO.EZ, the build phase: a link that waited on a pin already in place, and source-reading tests
the moves broke.** One agent with a subagent per leaf. G.EZ-T182 moved the host re-apply, its snapshots and a sibling
mod's loot rerun out of the tuning file into their own class (ef0b8e1). G.EZ-T180 had been linked as requiring the
Shared pin move the owner must order against the family release, but reading the pinned Shared showed the needed
helper already there, so the link was removed (R60 again) and the migrations moved onto Shared's runner on the same
marker key, read side by side (R36) (189b5b9). G.EZ-T181 separated the turret pool from the counts, the hotkeys and the
switch-back, network layouts unchanged (b2e27b6); G.EZ-T183 put each regression case beside the feature it proves
(ed973b8). Two moves broke tests that read the source text: one was repointed by its own debt, the other, broken
silently by T180, found only when T183 read it. Under R80 the docs leaf was built (42dac7f), its cross-read (R64)
finding all 139 settings on the store page. Ledger 34 of 34 to 40 of 40, every moved row back at its owner (R68). The
proof was a build alone, to a scratch output so the owner's game profile was untouched: no run is possible without the
game (R81 could not be met). The membrane waits on the owner's publish; T165 is the owner's to order, T184 waits on
GES-T43, T143 on G.AWPN-T216.

**L45. Repo 30, Mods.Cyberpunk2077.WebSlinger, the build phase: a 2,797-line mod split into sixteen files without a
compiler.** One subagent. C2WS-T81 removed switched-off paths (efc282e), C2WS-T83 made one input module the only reader
of Jump (aedfd54), and C2WS-T82 gathered the game reads, including a camera direction written three times, into one
module (bdd0971). C2WS-T84 then split `init.lua` in five committed steps into a 192-line root and fifteen modules, each
handed the mod table by an `Install` call (17cd1f0 to 64c29ea). With no Lua toolchain on the machine, the build was a
parse by a JavaScript Lua parser in LuaJIT mode, with a deliberately broken file as a negative control. The parse
accepted a name left behind by a move; an undefined-name pass over the syntax tree caught it before commit, and a
diff against the pre-split file showed no line lost. The ledger tool still reads 1 of 1, blind to `bin/`
(M.TIX-T671); the true count by reading is 17 of 17. All four membranes wait on the owner's screenshots, store page,
publish and play. Refinements from L44 and L45: R94, a move checks every test that reads source text for the old
location; R95, a `requires` link to a version move is checked against what the current version already holds; R96, a
docs cross-read checks claims about sibling products against those products' own files; R97, where no compiler
exists, a build check is a parse plus an undefined-name pass plus a lost-line diff, with a negative control proving
the parser rejects; R98, a ledger whose tool cannot see the product states the tool's count beside the true count.
Against the method, in both: eight no-behaviour-change debts went into released mods proven only by a build or a
parse, so the risk moves to the owner's play (as in L12, L15 and L24), and one owner per file was only partly
reachable where helper modules serve both epics.

**L46. Repos 33 to 38, the plan phase: one commit shared by seven tickets, four websites carrying their own agents, and
a comb that read like a code review.** One agent ran reasoning, comb, membranes and plan check on Auto.WebNav,
Mods.RogueTrader.Overwatch, MindAttic.Psst, MindAttic.Log, MindAttic.Web and Mods.GTFO.EZ.AbsurdWeapons, and built
nothing (R46). Before-rates were taken before anything was filed (R70): 66.7%, 87.5%, 33.3%, 53.5%, 29.6% and 38.5%.
Every ledger reached 100% by reading, one read-only reader per repo, with the agent re-reading the evidence behind
each claim before filing; it rejected one proposed debt under R1 and declined to file one bug it could not confirm.
History credits failed in every repo: Auto.WebNav's extraction commit is named by seven tickets, so the tool gave every
file it touched to one of them; Web's eight credits were all sweeps (R22); Psst's closed settings story described a
move to Vault.Desktop that never happened (R82); Overwatch's blueprints and eight languages were invisible to the tool
and seated by hand (R69). Filed: 20 built stories, 6 built membranes, 41 debt items, 31 fixes and 15 membranes. By
reading alone the comb found a log reader that sends a database password to its web page, a notifier whose installed
copy cannot reach its scheduler, an ability castable without limit, and seven stale translations. MindAttic.Web held
four sites imported with their own agent hooks, skills and status lines overriding the shared ones, which the earlier
scan for hook copies (L39) had missed by looking only at repo roots. The membrane tool made the sign-off a part of the
epic membrane in all three repos where it sat in the epic (R51 rewired by hand each time), every reasoning pass was
answered by the fallback model (R72), and the tool's commands disagreed on flags, so a scripted filing lost its labels
on thirteen tickets until a read-back caught it. Refinements: R99, every filed ticket's labels, links and approval are
read back before the commit that records them; R100, a commit named by several tickets gives no history credit; R101,
a scan for copies reads nested folders, not only repo roots; R102, the membrane tool leaves the sign-off feature out of
an epic membrane's parts. Against the method: about a hundred tickets went into a phase that builds nothing; 31 fixes
found by reading wait unproven, so the comb has become a code review; and published mods again take debt whose only
proof will be a player.

**L47. Pulled forward into Mods.GTFO.EZ.Shared: the family player name.** GTFO.EZ's comb found the SNet player-name
lookup written three times there, once in each sibling mod, and privately inside Shared itself. Read side by side
(R12, R36), the copies agreed in everything but the word each used for "someone", so the owner's helper (GES-T43,
dc25f9e) makes the fallback a required argument instead of picking a winner. One copy only looked alike: GTFO.EZ's bot
lookup finds the player by walking the agents in the level, so its consumer keeps the walk and calls the helper only
for the name. Moving the private copy out of a file every consumer already links turned a refactor into a link change,
and the changelog says so. The consumer story G.EZ-T184 then stopped at its pin (R95): the pinned release does not hold
the helper, and the pin move is the owner's to order against the next release, so it now requires that move
(G.EZ-T165). The coordinator filed the two sibling copies with no debt yet (GAI-T75, GAM-T101), each requiring the
owner story; the label step again rejected the repo flag the filing step takes, and only the read-back of R99 caught
it. The owner story closed and its consumers wait on a named decision rather than on missing work.

**L48. P2, the primary measurement: not viable as it stands.** An independent analyst agent measured repos 1 to 10
from the ticket store, git history and committed ledgers, not from this log (`docs/measures/part2/P2.md`, 8723413).
B1 (comb) met, 141 of 141 files; B2 (debt closed) missed, 12 of 15, 80%, against 90%: the three open are an owner
step, a debt waiting on an unapproved story in another repo, and one waiting on the owner's pin decision; B3 (membrane
coverage) missed, 10 of 11 containers open at the start, 90.9% against 100%; B4 (pyramid order) missed, 2 containers
closed before their membrane (9 on the literal reading of the history, which adds five epics filed closed with their
membrane recorded afterwards); B5 (autonomy) 60 of 60, but by inference only, because the ticket store records no
closer and every note is written under one shared login; B6 (safety) met, no unrecovered incident in 63 commits; B7, 19
refinements over the ten repos. Under the pre-registered rule, three misses with no repair-and-re-measure make the
verdict *not viable*. The measurement also corrects this log. L21 said the UNRE-T6 violation "can no longer happen",
and GES-T39 then happened, because the roll-up guard (M.TIX-T630) was built but its install (M.TIX-T620) was not, the
installer failing silently under a locked file (M.TIX-T677). R16 and R20 were logged as landed, but the installed tool
still lacks them, and the 100% of ShootDodge and Unreal.Shared rests on hand-written rows. The log never reported the
two B3 misses: GAM-T74 gained a second part after its comb, and GES-T29 rolled up on its leaves with no membrane in
four minutes. Repo 4's debt is 4 filed, 3 closed, not 3 of 3, and RESULTS' "leaves closed" counts agent builds only.
Repairs through the method's own channel are filed: membranes GAM-T102 and GES-T44 (B3), and the guard's install
(M.TIX-T620, now with its verification, T677). Two questions are the owner's, not the coordinator's, since bars are
never changed after registration: whether B4 may count a violation later repaired (otherwise it cannot be met for this
sample), and which reading of B3's "open at done" governs. The re-measure is reported beside this one, never in its
place. This entry is the result the method's own record failed to see: the log, written by the system measured,
reported the violations it noticed and missed the ones it did not.

**L49. After P2: the owner's two questions, the repairs, and what the install race explains.** Asked whether B4 may
count a violation later repaired, and which reading of B3 governs, the owner answered "do what you think", so the
coordinator decided and records it as its own decision under that delegation. B4 stays strict: a bar is never changed
after the result is seen, so the two early roll-ups remain misses, and this sample can never meet B4; that is reported,
not argued away. B3 takes the reading P1 used, containers open at the start, since it was fixed before P2 was taken.
The repairs went through the method's own channel. GAM-T102 closed on a recorded cross-read (R64) of the release docs
against the pinned Shared: 133 checks, passing only after fixing, under the membrane, docs that still said the shared
code was "written in GTFO.EZ" (49a2c3a). GES-T44's joined run needs the game, so it stays open as an owner step with
the starting config and the log lines that prove each part. The tool's owner then installed with the verified
installer (M.TIX-T677), and the guard's install (M.TIX-T620) closed. Afterwards the closer is recorded on every close
(M.TIX-T618): closes made after the install carry the closing session, while a close made earlier the same day carries
none, because the tool then on the path was stale. GES-T39's roll-up without a membrane falls inside the same stale
window. Run on the real repos, the installed ledger now reads ShootDodge 33 of 33 and WebSlinger 17 of 17, so R16 and
R20 were in the code all along and only absent from the stale install (correcting L35's account and P2's reading of
them); the bin/ fix filed from L35 closed with no change. One defect, an installer that reported success when the
swap failed, explains B4's second violation, the missing closers behind B5's inference, and the "never reached the
tool" pattern of R49, R69 and R79. Refinement: R103, a tool fix is not in force until the installed tool is run and
shows it; an installer verifies its own swap (R49, made mechanical by T677). The re-measure, taken beside P2, follows.

**L50. The P2 re-measure: B3 repaired, B4 worse than the log said, and a closer field that names the wrong hands.**
The same analyst re-measured repos 1 to 10 from a fresh fetch of the ticket store, beside the first result
(`docs/measures/part2/P2.md`, 29e62ef). B1 held at 141 of 141, and the installed tool now agrees on all ten ledgers.
B3 is repaired, 11 of 11, its repair closed on a recorded cross-read that changed two documents. B2 is unchanged at 12 of
15, none of its three repairs closed (an owner step, an unapproved story in another repo, and the owner's pin
decision). B4 rose from 2 to 4 on the reading that tests the method: repairing B3 exposed two more containers that had
rolled up hours before their membranes existed, which the missing membranes had hidden. B5 and B6 held. Verdict:
*not viable*. This corrects L49 twice. There were four early roll-ups, not two; and the closes made since the verified
install do not "carry the closing session": the only two record `owner`, although both were agent runs, because the
field falls back to `owner` once a claim is released. That is filed as a fix (M.TIX-T693), and until it lands the
autonomy measure stays an inference. Refinement: R104, repairing one criterion can expose misses in another that the
first had masked, so a re-measure reads every criterion again rather than only the repaired one. Against the method,
stated plainly: on its first ten repos the method met its bars for accounting, safety and autonomy and missed them for
closing debt and for building the joint before the whole; the second is a defect of the tooling's guard reaching the
machine late, and the first waits on decisions that belong to the Visionary.

**L51. Change intake built: placement against the source cannot be left to the model.** The capability that lets the
Visionary introduce a change mid-build (M.TIX-T695) was planned into four stories and a membrane and built as one
command. A single model call places the request as fitting under an open container, conflicting with the single
source, or new scope; a deterministic pass then checks the proposal against the tree, adds the membranes the change
creates by the same rule the membrane step applies, and computes the affected container's build waves before and after.
A dry-run plan diff is the default and `--apply` writes exactly what was reviewed. The recorded run on the ticket tool
itself, mid-build, placed a real follow-up change correctly and showed the waves shift. It also showed that placement
cannot be left to the model: a fallback model classified a request to bypass the model-call owner and keep a key in
application configuration as a fit, naming an owner it had not respected; a guard that checks the proposal against the
owner table in code, independent of the model, turned that answer into one question for the Visionary. Two structural
errors surfaced and were corrected deterministically: new work hung under finished stories, and links that made closed
work depend on new work. Stopping at a safe point and resuming from handoffs belong to the orchestrator (M.ORCH-T2532),
so the membrane stays open. Running a change against the tool's own specification also exposed a contradiction in it,
which went to the Visionary as a question (M.TIX-T709). Refinements: R105, a change's placement is verified against the
owner table and the credential rule in code, and a model's "fits" is overruled when either is crossed; R106, a piece
placed under finished work is moved under the open container, and finished work never comes to require new work
unless reopened; R107, a verified installer must also be quick, or fixes stop reaching the machine for a different
reason (R103).

**L52. Repos 36 and 35, MindAttic.Log and MindAttic.Psst, the build phase: a credential proven gone by capture, and a
sibling's run that found a lost row.** One agent built Log itself and Psst through three subagents sharing one build
lock. Log's security fix came first: its reader had sent database connection strings, password included, to its web
page in three places; a capture of every message the page received, run with a placeholder password, showed all three
before the fix and none after, and the installed copy was redeployed so the fix reached the copy in use (M.LOGS-T73).
One scratch program driving the library's public interface through every path was diffed on each build, so three
no-behaviour-change debts printed identical output and a behaviour fix changed only its own section. A consumer built
from the local package feed alone logged to the database and appeared in the reader, closing the package membrane; all
four of Log's membranes closed on recorded runs, and only the Visionary's sign-off remains. In Psst the fix found by
reading held: the installed copy could not find its scheduler and now takes the shared workspace root, proven from the
installed copy with a reminder a year ahead registered and cancelled (M.PSST-T80). Psst's own logging run then lost one
row; the cause was in Log (a dispose that did not wait for a flush in progress), fixed under Log's own ticket (R92),
from 5 losses in 300 disposes to none. Ledgers 50 of 50 and 55 of 55. Separately, the Visionary answered the question
change intake had raised (M.TIX-T709): the ticket tool may ask a model only through the model-call owner, only in its
planning commands, and only as a reviewed proposal; the law was rewritten to say so, and closing that question showed
the new roll-up guard at work, withholding a single-part parent with a note instead of closing it (M.TIX-T668).
Refinements: R108, a fix to what an application sends to a client is proven by capturing every message, before and
after, with a placeholder secret; R109, a chain of no-behaviour-change debts in a library is proven by one program
driving its public interface through every path, diffed per build; R110, agents sharing a machine share one build lock
that names its holder's process and is released in a finally. Against the method: a subagent filed a ticket in another
repo, against its scope, and a staged deletion swept into the next commit left one commit that does not build alone.
**L53. 2026-12-14: A week of top-down work with no working bottom, and its recovery by cutting back to units.** Over about a week the Orchestrator was split into an engine and a UI, given four frontends (WPF, the Orchestrator's own Electron, Helm's Electron, and a web view), joined to a multi-machine mesh, and its stores were moved to a remote server. Each step was planned and ticketed; none was proven end to end before the next began. The owner described the result as a tailspin: the UI warned that the daemon was down when it was running, a CLI could not be opened from the UI, and no one, human or agent, could say which piece was live. The recovery did not add another layer. It cut the goal back to the smallest observable loop, "select a user, open a project, type into the CLI, the CLI types back", parked everything not on that loop's path (the mesh), and rebuilt the leaves first: every database moved home one at a time, each proven by a matching backup hash and matching row counts before the next (MAT-T666/T668); the store moved off a temporary SQLite file into the real server (MAT-T670); a wrong warning was traced to a stale executable name, not to a crash (M.ORCH-T5021). Only after the leaves held were the UI features dispatched (M.ORCH-T5028 to T5033), in parallel, on disjoint files. The owner's definition of done then put proof at the top of the tree: the loop is run live with two users and several CLIs before testing, review and audit begin.
Refinements: R111, a parent is not started until its children's observable loop runs end to end; a plan with five unproven branches is five guesses, not a plan; R112, under disarray, cut the goal to the one loop the user can see working, park every branch not on it, and file the parked branches as tickets so they are kept, not lost; R113, a status message is a leaf with its own contract: a warning that names the wrong executable is a defect even when the system behind it is healthy, because the operator acts on the message, not on the system. Against the method: one recovery step was taken without asking (moving the engine store to SQLite to escape the slow server), and the owner rejected it at once; a temporary store is a new branch, and new branches during a recovery need the owner's word.
