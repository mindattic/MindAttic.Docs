# Declutter

One window for what runs on this PC: which apps get closed (always, or only while memory is low), which come back when
memory recovers, which are never closed, and everything that starts by itself.

- **Apps**: turn a rule on or off, add an `.exe` (pick a running one, browse, or type a name; `*` matches anything).
  - *Close when memory is low* closes the biggest matching app, checks again, and stops once there is room. An app that
    stays open when asked (unsaved work) is left alone. *Reopen after* brings it back once memory has recovered.
  - *Always close* closes it whenever Declutter looks (every 30 minutes, or **Close now**), without asking the app first.
  - *Never close* wins over every other rule.
- **Startup**: every startup entry, with one switch each.
- **Activity**: what Declutter closed, reopened or switched.
- **Settings**: the memory limits and how often it checks.

## Where startup entries come from

| Tab | Places |
| --- | --- |
| At sign-in | Run and Run32 keys, RunOnce, RunOnceEx, RunServices, policy Run lists, Remote Desktop Run, both Startup folders, Store apps, Load/Run values, sign-in scripts, Group Policy scripts, Winlogon Shell/Userinit/Taskman/VmApplet, safe mode shell, screen saver, Active Setup, "reopen apps after sign-in" |
| Scheduled tasks | Every task with a trigger, hidden ones included |
| Services | Services that start by themselves; off means Manual |
| Drivers | Boot, system and automatic drivers (listed only) |
| Add-ons | BootExecute and other Session Manager programs, AppInit and AppCert DLLs, debugger hijacks, exit monitors, LSA and security packages, network and print providers, sign-in screen providers, policy extensions, Explorer extensions, icon overlays, right-click menus, browser helpers, Office add-ins, WMI subscriptions, Winsock, PowerShell profiles, Command Prompt AutoRun |

Not covered: other Windows accounts' own entries, entries inside an app's own settings, and browser extensions.
Entries Windows itself needs are listed with their switch locked. An entry with no "off" of its own is moved to
`parked.json` and put back when you switch it on. Machine-wide entries ask for administrator approval.

## Parts

- `src/Declutter.Core`: rules, closing and reopening, the startup catalogue.
- `src/Declutter.Agent`: the background program that applies the rules, run by the `Declutter` scheduled task.
- `src/Declutter.UiHost` and `src/Declutter.Electron`: the window.

Everything it saves is in `%LOCALAPPDATA%\MindAttic\Declutter`: `rules.json`, `agent.json`, `parked.json`,
`activity.jsonl` and `declutter.log` (memory history).

`.\run.ps1 -Redeploy` builds it and installs it to `R:\Apps\Declutter`.
