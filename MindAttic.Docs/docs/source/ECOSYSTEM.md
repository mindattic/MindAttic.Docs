# MindAttic — the source

How everything below this page is planned, ordered, built and learned from: `MASTER_PLAN.md`.

> The one vision every repo flows from (MAT-T462, 2026-11-30). Each repo's `docs/SPEC.md` §1 names its place here,
> and its §6 names the platform repos it relies on. When a repo's plan disagrees with this page, this page wins until
> the owner changes it. The owner edits this page; agents edit everything downstream of it.

## 1. The vision

MindAttic is one person's studio. The owner holds the vision; a fleet of LLM agents plans, builds, ships and maintains
every product. The platform exists so that each product can stay small, consistent and finishable: anything two
products would both need is built once, owned by one repo, and consumed by the rest.

The flow runs from a **single source**, down through every plan:

```
ECOSYSTEM.md (this page: the vision, owned by the owner)
  -> repo docs/SPEC.md (the whole product, on paper)
     -> milestones in build order (docs/RELEASE.md: the current finish line)
        -> epics (outcomes) -> features (capabilities) -> stories (behaviours) -> tasks (one agent session each)
```

Planning flows down from the source. Building flows back up: tasks close stories, stories close
features, features close epics, epics reach milestones, milestones finish products, finished products fulfil this page.

## 2. The two layers

### 2.1 The platform (the studio itself, built once)
| Concern | Owner repo | Rule for everyone else |
|---|---|---|
| Credentials and settings | MindAttic.Vault | Every key and setting resolves through Vault; no key in env vars, app config or device files. The LLM Health Dashboard lives here. |
| Model calls | MindAttic.Legion | Every call to a model provider goes through Legion: chat, vote, judge, embeddings, and generated speech, image and video; no product keeps its own provider client. |
| The plan | MindAttic.Tickets | Every request is a ticket in the epic > feature > story > task tree. Tickets also owns every view of the plan (the roadmap, milestone trees, the waterfall) and the reasoning over it: why each story exists, the architecture of a container before it is built, the stories missing between stories, and the checks that test the plan (code ledger, membranes, build order). No other app shows or reasons about the plan on its own (M.TIX-T543). |
| Agent execution | MindAttic.Orchestrator | Agents are dispatched, paced and supervised by the Orchestrator. |
| Agent standard | MindAttic.Agency | Rules, hooks, shared commands, brochure and docs pipeline live once, here. |
| Sessions | MindAttic.Launcher | CLIs and per-person logins start from the Launcher. |
| Scheduled jobs | MindAttic.Scheduler | Recurring jobs are declared in its manifest, nowhere else. |
| App-to-app messages | MindAttic.Relay | One local bus (later: across machines). |
| Shipping | MindAttic.Deploy + each repo's `run.ps1` | Apps deploy to `R:\MindAttic\Apps\<repo>`; sites through Deploy; public web on Hetzner (Agency MS-94). |
| Notifications | MindAttic.Psst | Texts, email and sounds to the owner. |
| Logging / telemetry | MindAttic.Log / MindAttic.Telemetry | One sink each; no ad-hoc log files. |
| Files / documents | MindAttic.Storage / MindAttic.Export | Local-disk store; Markdown to PDF, Word, ePub. |
| Small shared helpers | MindAttic.Helpers | Dependency-free utilities used by more than one repo live here, not copied. |
| UI controls | MindAttic.Components | One configurable control per kind (WPF, web, Unity). |
| Sign-in | MindAttic.Authentication | One hardened auth for every app with users. |
| Browser, media, voice, face | MindAttic.Browser, Media.Capture, Media.Viewer, SpeechRecognition, Avatar, Webcam | Reused, never re-written per app. |
| Automation drivers | Automata, Auto.WebNav, Auto.GamePlay, Auto.MidjourneyNav, Android.Emulator.Suite | Products are driven and verified through these. |
| Engine kits | Unity.Shared, Unity.Multiplayer, Unreal.Shared, Mods.*.Shared | Per-engine common code and netcode. |
| Scholarly writing | Dissertation.Tools | Manuscripts, verification ledgers and exports. |
| Art pipeline | AssetForge | Image cleanup, crops and mesh normalisation, one engine every project's art tooling calls. |
| Documentation hub | MindAttic.Docs (content) + MindAttic.Docs.Wiki (site) | Every repo's `docs/` flows here to mindattic.com/wiki/docs; repos never edit the wiki. |

### 2.2 The products (what the studio makes)
- **Apps:** Prose, Tutor, IdeaCms, IdiotProof, TaxRateCollector, ThinkTank, OpenCredentials, Gadfly, MediaButler,
  JellyFinPoster, KdpPublish, JobHunt, JoyceFit, ProcessLogger, Unstuck, RusNet, KnowYourMech, SpaceGod.Studio,
  GridGame.Studio, MindAttic.Web. (SendToYouTube exists on GitHub with no commits: its purpose is the owner's to
  write, or it is archived.)
- **Games:** GridGame.Unity (Convergence), SpaceGod.Unreal, Unreal.Playground, Unreal.Eve, REA.Bloodlines,
  Unity.Cursory, UnityRonin, TownWalker, MindPuck.Web, the Unity.Rea faithful ports.
- **Product libraries** (used by products, not platform concerns): Corobs (reference library and conformant ports,
  used by IdiotProof).
- **Mods:** MechWarrior 5 SaveEditor, GTFO, Rogue Trader and Cyberpunk 2077 families.
- **Writing:** Prose.Wiki.GLMZ, Dissertation.ElenchusAtScale, Dissertation.SyntheticExchangeTheory,
  Dissertation.NestedHierarchyAbstraction.
- **Hardware:** Formicarium, Hardware.ChiMesh, Hardware.Claudia.

## 3. The laws
1. **One owner per concern.** A product never re-implements a platform concern (§2.1). When it needs something the
   owner repo lacks, that becomes a story in the owner repo, and the product's story `requires` it.
2. **The whole product is on paper first.** Every repo's `docs/SPEC.md` holds every epic, feature and story, built or
   not, and the ticket tree mirrors it one to one (MAT-T360).
3. **Each level is as abstract as it can be** (see `mindattic-agent-standard/docs/single-source.md`): epics are
   outcomes, features are capabilities, stories are behaviours, tasks are code. A level never names what lives below it.
4. **Built bottom-up, in waves.** `requires` links form one dependency graph across every repo. A wave is every
   ticket whose prerequisites are done; a wave's items run in parallel; the waterfall
   (`docs/waterfall/WATERFALL.md`) lists the waves.
5. **The owner is the visionary, not the hands.** The owner changes this page, the specs and milestone choices, and
   gives the sign-offs only a person can give. Agents do everything else, and when a decision is unclear they choose
   the path that best fits this page, or close the work wont-do.
6. **Local first.** Apps run from `R:\MindAttic\Apps`, data in local SQL Server; Azure is gone; public web goes to the
   Hetzner server only.
7. **House conventions.** Whole-number versions, NUnit for .NET tests, docs only in `docs/`, no credential in any
   file, build to verify and test only when the owner asks.

## 4. Change log
| Date | Change | Ticket |
|---|---|---|
| 2026-11-30 | The source written from PORTFOLIO.md, the 90 repo specs and the consolidation results | MAT-T462 |
