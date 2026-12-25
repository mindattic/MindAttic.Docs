
# MindAttic.Psst — Project Bible

> Single source of truth for what MindAttic.Psst IS, is NOT, and the rules that keep it coherent.
> [`overview.md`](../index.md) says how to set it up and use it; this says how to think about the system.

## 1. The one sentence <a id="M.PSST-§1"></a>

MindAttic.Psst is a Windows .NET notifier, a library plus the `psst` CLI, that **sends a text (and an email, if a
mailbox is set)** when a wrapped command finishes, at a set time, or when an event happens, with a short sound at the PC.

## 2. The product promise <a id="M.PSST-§2"></a>

- **Wrap anything.** `psst -- <command>` runs it to completion, then says what ran, OK or FAIL (well-known NTSTATUS
  crash codes named) and how long it took.
- **Remind me.** `psst remind --at <when> <message>` notifies the default recipient at any future time; the same
  `--name` again replaces that reminder. Reminders play no sound.
- **Tell me when.** `psst when <Trigger[(args)]> [message]` watches for an event: CLIs idle, a ticket closed, an app
  redeployed, a process, file, disk, repo, URL or port, any shell command, or a clock. It announces once, or every
  time with `--recurring` (clock triggers always recur). `psst triggers` lists them all.
- **Text someone.** `psst sms <name-or-phone> <message>` sends one text, with `--repeat`, `--interval`/`--every` and
  `--schedule`/`--start`. It plays no sound and is never copied to the owner's mailbox.
- **Text and email.** Texts go out by email-to-SMS. Each mailbox in the `emailTo` setting also gets every
  announcement as an ordinary email with a subject.
- **Check it first.** `psst ping` shows what is configured and tests the mail login without sending anything
  (`--offline` skips the login); it exits 1 when the login is refused.
- **Nothing stays resident.** Deferred sends, reminders and watches are MindAttic.Scheduler jobs; `psst scheduled`
  lists, cancels or clears them.

## 3. What it is NOT <a id="M.PSST-§3"></a>

- **NOT a daemon or tray app.** No resident listener, port or service; every run is a one-shot process.
- **NOT a scheduler.** It never calls `schtasks`; MindAttic.Scheduler registers every job
  (HOUSE-LAW-11).
- **NOT cross-platform.** It targets `net10.0-windows`.
- **NOT a chat platform.** Short one-way notifications; no inbound handling.
- **NOT multi-transport.** One transport ([LAW-4](#M.PSST-LAW-4)); the only fan-out is across addresses.
- **NOT a secret store.** Credentials come from `MindAttic.Vault` and are never committed.

## 4. Architecture canon <a id="M.PSST-§4"></a>

```
  shell ──argv──▶ MindAttic.Psst.Cli (psst.exe): PsstCli dispatches to one handler per command
                    │                                         │
     wrap, test, sms, ping, sound, watch-tick        remind, when, sms --schedule, scheduled
                    ▼                                         ▼
  MindAttic.Psst (library)                        SchedulerClient
    PsstNotifier ─┬─ PsstSoundPlayer                `scheduler job add / cancel / list --owner Psst`
                  └─ EmailSmsClient (SMTP)                    ▼
                       ├─ carrier gateways (text)  MindAttic.Scheduler ──▶ Windows Task Scheduler
                       └─ emailTo mailboxes (email)           │ at the time, or every --poll
    PsstConfiguration ◀── MindAttic.Vault chain               ▼
                                                  <id>.cmd launcher ──▶ psst.exe (test, sms or watch-tick)
```

### 4.1 Projects and install <a id="M.PSST-§4.1"></a>

- `MindAttic.Psst/MindAttic.Psst.csproj`: the library: notifier, transport, sound, configuration, contacts, time parsing.
- `MindAttic.Psst.Cli/MindAttic.Psst.Cli.csproj`: `psst.exe`: dispatch, handlers, triggers, scheduling, settings, log.
- `MindAttic.Psst.Tests/MindAttic.Psst.Tests.csproj`: the NUnit tests.
- **Install**: `run.ps1 -Redeploy` builds Release and deploys the one installed copy, flat, to
  `<Release folder>\MindAttic.Psst` (`R:\Apps\MindAttic.Psst\psst.exe` on the owner's PC). Debug is never deployed.

### 4.2 Nouns <a id="M.PSST-§4.2"></a>

- **`NotifyResult`**, **`SmsResult`**, **`PsstPlayResult`**: the outcome of a notification, its send and its sound.
- **`PsstConfiguration`**, **`EmailSettings`**: typed settings from the Vault chain, with diagnostics.
- **`PsstSettings`**: Psst's own settings (`emailTo`), edited in Vault.Desktop.
- **`Contact`**, **`ContactBook`**, **`ContactStore`**: people by name, in `%APPDATA%\MindAttic\Psst\contacts.json`.
- **`TriggerCatalog`**, **`TriggerDef`**, **`TriggerProbe`**: every event `psst when` knows, and one look at it.
- **`Watch`**, **`WatchStore`**: one `psst when` and what it has seen, kept as `<id>.watch.json`.

### 4.3 Verbs <a id="M.PSST-§4.3"></a>

- **`PsstNotifier.NotifyAsync`**: sound and send, concurrently. **`Announcer`** wraps it for wrap, test and watch-tick.
- **`EmailSmsClient.SendAsync`**: one message to every address over one SMTP session; a success if any accepts.
  **`CheckLoginAsync`** is the login test behind `psst ping`.
- **`CarrierGateways.BuildFanout`**: a US number to its address at every known carrier gateway.
- **`ScheduledTaskRegistrar.RegisterAsync`**: writes the launcher and sidecar, then adds a one-shot Scheduler job.
- **`WhenCommand`** looks once, then adds a repeating job; **`WatchTickCommand`** is each later look.
- **`PsstLog`**: writes to Psst's own MindAttic.Log database; never a credential, message body or full phone number.

## 5. The Laws <a id="M.PSST-§5"></a>

> The org-wide House Rules apply and are not restated. Most relevant:
> credentials via Vault and
> `psst` only on explicit request.

### M.PSST-LAW-1 — Notify on every exit, pass or fail <a id="M.PSST-LAW-1"></a>
A wrapped command notifies whatever its exit code, and even when it fails to start. `psst` returns the child's exit
code (2 when it could not start), so it stays transparent in a pipeline.

### M.PSST-LAW-2 — Sound is best-effort <a id="M.PSST-LAW-2"></a>
Sound and send run concurrently and a sound failure never fails a notification. MP3 falls back to WAV.

### M.PSST-LAW-3 — Over-send, never miss <a id="M.PSST-LAW-3"></a>
The recipient's carrier is unknown, so a text goes to every known US carrier gateway for the number.

### M.PSST-LAW-4 — One transport per send, no fallback <a id="M.PSST-LAW-4"></a>
Every send uses the one SMTP transport, `EmailSmsClient`: there is nothing to choose and no second channel to try.
Mailbox copies ride the same session. A second transport would mean revisiting this law.

### M.PSST-LAW-5 — Never re-schedule from a scheduled run <a id="M.PSST-LAW-5"></a>
A deferred run sends; it never registers itself again. `--schedule`/`--start` is stripped from its arguments, and the
launcher sets `PSST_FROM_SCHEDULE=1` so `--interval` alone doesn't defer it again.

### M.PSST-LAW-6 — Scheduled jobs clean up after themselves <a id="M.PSST-LAW-6"></a>
After a one-shot run the launcher cancels its own job and deletes its sidecar; the `.cmd` stays on disk. A one-time
watch goes once its announcement was sent or `--expires` passes; if the send fails, the next look tries again.

### M.PSST-LAW-7 — Machine-facing values are culture-invariant <a id="M.PSST-LAW-7"></a>
Elapsed times and the Scheduler's `--at` and `--every` values are formatted with `CultureInfo.InvariantCulture`.

## 6. Verified state <a id="M.PSST-§6"></a>

- ✅ **Build**: `MindAttic.Psst.slnx` builds in Release (2026-12-25). CI builds it and runs the tests on each push.
- ✅ **Automated tests** cover the notifier, configuration, contacts, time parsing, wrap and ping helpers, Scheduler
  calls, launcher quoting, and triggers and watches.
- ✅ **Real delivery**, checked by hand 2026-12-02 (M.PSST-T30): the mail login was accepted and the carrier gateways
  accepted a real text. No automated test sends one.
- 🟡 **Sound on real hardware**: checked by hand only (`psst sound`).

## 7. Active frontier <a id="M.PSST-§7"></a>

What comes next is in [`SPEC.md`](SPEC.md) and [`RELEASE.md`](RELEASE.md), tickets in
[`USER_STORIES.md`](https://github.com/mindattic/MindAttic.Psst/blob/main/docs/USER_STORIES.md), design notes in [`rfc/`](https://github.com/mindattic/MindAttic.Psst/tree/main/docs/rfc).

## 8. Quality bar <a id="M.PSST-§8"></a>

A feature is done only when it builds clean in Release, a green NUnit test covers it, `overview.md` (and [§5](#M.PSST-§5)
if a rule changed) says so, values crossing a process or locale boundary follow [LAW-7](#M.PSST-LAW-7), and no secret is
in the code.

## 9. Glossary <a id="M.PSST-§9"></a>

- **Announcement**: the text, email and (unless silent) sound that wrap, test, reminders and watches make.
- **Fanout**: one text sent to every known carrier gateway, a carrier's email domain that delivers mail as SMS.
- **Trigger / watch**: an event `psst when` can wait for / one registered wait for it.
- **Launcher / sidecar**: the `.cmd` a Scheduler job runs / the JSON beside it that `psst scheduled` reads. Both live
  in `%LOCALAPPDATA%\MindAttic\Psst\scheduled`.
- **Vault chain**: where settings come from, later wins: Vault files, `%APPDATA%\MindAttic\Psst\settings.json`,
  Psst's settings in Vault.Desktop (`emailTo`), environment variables. Never a file in the current folder.
