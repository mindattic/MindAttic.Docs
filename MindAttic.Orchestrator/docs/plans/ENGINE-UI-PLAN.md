# Engine and UI: the plan (M.ORCH-T5022)

Agreed with the owner on 2026-12-14. This is the one place that says what Orchestrator and Helm are, and the order of the
work that gets them there. Read it before any Orchestrator or Helm work.

## What the owner wants

Open Helm, pick a user account, click Add, get the list of projects, pick one or many. A **Virtual CLI** starts for each,
under that account. A Virtual CLI is a real CLI reporting its output and listening for the owner's input.

Every CLI runs in its own process, outside the UI:
- **Crash safety.** A Helm crash, close or upgrade never kills a CLI; reconnect and carry on.
- **A responsive UI.** No CLI shares the UI's thread.
- **Many UIs.** Other UIs, on other operating systems, or the mesh's other machines can show the same CLIs.

## Two products, each with one job

| Product | Job | Holds |
|---|---|---|
| **MindAttic.Orchestrator** | Coordinates. Has no screens. | Daemon, CliHost, Gateway, the `orchestrator` CLI, the Engine API |
| **MindAttic.Helm** | The UI where people talk to CLIs. | Helm Electron, and UiHost with its CliBridge |

Each repo builds and deploys only its own parts, into its own install folder.

## Names

The renames happen only once no CLI but the coordinating one is running. Until then, the old names stay in code, and new
docs and tickets use the new ones.

| Name | Today | What it is |
|---|---|---|
| Virtual CLI | "CLI", CLIProxy | What the owner sees and types into in Helm |
| CliHost | TermHost, plus ChatHost's job | One process per CLI. Mode `terminal` or `chat`. Owns the CLI and its scrollback, and serves its end of the pipe |
| CliBridge | UiHost `/term` | Relays one Helm view to one CliHost |
| Daemon | the same | Coordinates logins, pacing, tickets, projects and placement. The only thing that starts or stops a CliHost |
| Engine API | none yet | The one way into the engine: JSON-RPC on the shared `MindAttic.Components.Electron.Host` kit, with a discovery file and a token. No gRPC: Electron can't speak it without a proxy, and it would be a second contract system |
| Gateway | the same | The mesh edge. Another machine's CLIs show up as if they were local |

**ChatHost retires.** It runs every chat inside one Node process, which breaks the one-process-per-CLI rule. Chat becomes
CliHost's `chat` mode.

## The owner's flow, end to end

1. Helm sends `engine.logins.list`, and the owner picks an account.
2. On Add, Helm sends `engine.projects.list`, and the owner picks one or many projects.
3. Helm sends `engine.cli.start` (login, project, mode) once per project. The daemon starts one CliHost each, with that
   login's environment.
4. Each Helm view opens a CliBridge to its CliHost. Closing the view leaves the CLI running.

## The order of the work

Each step is about one ticket. A step is checked by its build or a dry run; tests run only when the owner asks.

### Stage 0: the engine stops stalling (do first)
The daemon's SQL Server is on mindattic-01, 109 ms away, and its calls run one after another. The result is a 4.5 to 5.3
minute stall about every 12 minutes, which shows up as the hooks' "hasn't updated the pace" warning, a slow `orchestrator
budget`, and UiHost's "status stream went silent". Diagnosis 2026-12-14, M.ORCH-T5022.

The database being online is fine. The busy code is on the wrong side of the network. Gadfly works because its web app
sits next to its database, so only a few coarse requests cross the internet. The Orchestrator should be built the same
way.

- **0a. Local data stays local.** Data that only this machine needs moves back to the rig: its pace, budget, logs and CLI
  registry.
- **0b. A data service next to the database.** It runs on mindattic-01, owns the shared tickets, claims and mesh tables,
  and offers a few coarse calls ("claim this ticket", "open tickets for these repos", "record this burn"). Every
  machine's daemon calls it, and no process opens SQL connections across the network any more.
  - While the service can't be reached, the daemon queues its writes and serves cached reads; it neither stalls nor
    refuses.
  - Start with the calls the daemon makes most in each cycle.
- **0c.** Make the Gateway back off from a peer that doesn't answer. omni has failed 287 times since 08:42.
- **0d.** Cap and prune the 17.85 GB local log database, and set `journal_size_limit`.

### Stage A: one source per part, and a working daily setup
- **A1.** Helm today is a copy of the whole Orchestrator, engine included. Move every engine commit that landed only in
  Helm (T4980 to T5017) back into Orchestrator.
- **A2.** Cut Helm down to Electron and UiHost. Make its run.ps1 stop installing into `R:\Apps\MindAttic.Orchestrator`.
- **A3.** Fix the stale paths:
  - The UI exe, so `--open-ui` opens Helm.
  - Restart Daemon, which still targets `Wpf.exe`.
  - Scheduler's `jobs.json`, which should start `Daemon.exe`, not the legacy `MindAttic.Orchestrator.exe` copy.
- **A4.** Deploy both parts from one commit each. Then check:
  - `.publish.json` in each install folder names the right repo.
  - CLIs that were running before the deploy are still listed.
  - Helm connects.

### Stage B: put the old way away
- Remove WPF, WpfShell, MAUI, Tauri, Blazor and Orchestrator's own Electron, from the source and from the installs.
- Remove `R:\Apps\MindAttic.Helm\Cli`.
- Make Helm the only UI.

### Stage C: one owner per job
- UiHost stops writing the pace and holding the dispatch lease.
- UiHost stops starting CLIs.
- Logins and running CLIs go on the bus.
- The Launcher's copies of that logic retire.

### Stage D: the Engine API, then the renames
- The daemon serves the Engine API.
- The `orchestrator` CLI, UiHost and the Gateway call the Engine API instead of using shared rows and files.
- A check script makes sure nothing outside the daemon starts a CliHost.
- CliHost gets its `chat` mode, and ChatHost retires.
- The renames happen last, when only the coordinating CLI runs.

## Sources
- The architecture map and the live health check from 2026-12-14 are summarised in M.ORCH-T5022.
- Helm's `docs/SERVICES.md` says which part owns each fact. It stays the detailed map.
