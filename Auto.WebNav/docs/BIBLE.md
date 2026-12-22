# AutoWebNav — Project Bible

> Single source of truth for what AutoWebNav IS, is NOT, and the rules that keep it coherent.
> README says how to build and use it; this says how to think about it. The finish line lives in
> `docs/RELEASE.md`.

## 1. The one sentence <a id="AWN-§1"></a>
The shared browser-automation layer every MindAttic WebView2 app drives websites through, so browser mechanics are
fixed once for all of them.

## 2. The product promise <a id="AWN-§2"></a>
- A hung page or a native `alert()` never freezes a run: every script call and navigation has a hard timeout.
- Widgets that ignore synthetic clicks still respond: input is trusted CDP input.
- File uploads never open the Windows picker.
- Automation survives a redesign: elements are remembered eight ways and re-learned on fallback.
- Logic on `IBrowserSurface` is testable without a browser.
- Every host app is observable while it runs (Live Observation) and leaves a record of its session.

## 3. What it is NOT <a id="AWN-§3"></a>
- Not site-aware: anything about a specific website belongs in the consuming app.
- Not an app: it has no UI of its own; `tools/awn-observe.mjs` is the only tool.
- Not Playwright: it drives WebView2 over CDP inside the host's own process.

## 4. Architecture canon <a id="AWN-§4"></a>
```text
consumer app (Automata, JobHunt, KdpPublish, MindAttic.Browser)
   -> AutoWebNav (net10.0, no WebView2 dependency)
        IBrowserSurface / Factory / Session, ElementFingerprint + FingerprintResolver,
        BrowserActions, BrowserFormHelpers, ToolkitScripts, PageDeclutter, KnownFolders, Recording,
        InstanceRegistry, CdpBrowserSurface, CdpConnection
   -> AutoWebNav.WebView2 (net10.0-windows)
        WebView2BrowserSurface, DomFileInjector, OffscreenWebView2Factory, RecorderSession,
        LiveObservation, SessionRecording, CdpAttachment
   -> a live WebView2 page over the Chrome DevTools Protocol (CdpBrowserSurface, or a recording: any
      Chromium page with a localhost DevTools port)
```
### 4.1 Projects
`AutoWebNav`, `AutoWebNav.WebView2`, `AutoWebNav.Tests` (NUnit, with `FakeBrowserSurface`), `tools/pack.ps1`,
`tools/awn-observe.mjs`.
### 4.2 Domain model
`ElementFingerprint` (id, CSS, name, classes, XPath, ARIA role and label, label text, visible text), recorder
events, the portable `*.autowebnav-recording.json` (format version 1), the instance registry under
`%LocalAppData%\MindAttic\AutoWebNav\instances`.
### 4.3 Key services
`FingerprintResolver` (cascade, scoring, self-heal), `BrowserActions` (act with read-back), `RecordingBuilder`
(coalescing), `ToolkitScripts.DocumentStartJs` (in every frame), `LiveObservation`, `SessionRecording`.

## 5. The Laws <a id="AWN-§5"></a>
Inherits `MindAttic.HouseRules.md` by reference.
1. <a id="AWN-LAW-1"></a> Stay site-agnostic.
2. <a id="AWN-LAW-2"></a> The page globals `window.__automata*`, `window.__awnObserve` and `window.__awnSessionRecording`
   are a wire protocol; never rename them.
3. <a id="AWN-LAW-3"></a> `AutoWebNav` never takes a WebView2 dependency.
4. <a id="AWN-LAW-4"></a> Whole-number versions only (`Directory.Build.props`); a breaking change is a new major.
5. <a id="AWN-LAW-5"></a> Observers read, they do not drive: `eval` acts only when the person asked.
6. <a id="AWN-LAW-6"></a> Observation ports bind to 127.0.0.1 only.

## 6. Verified state <a id="AWN-§6"></a>
See `docs/RELEASE.md` §6: 5.0.0 packed to `C:\LocalNuGet`, NUnit coverage for the core helpers, Automata running
on 5.0.0.

## 7. Active frontier <a id="AWN-§7"></a>
`docs/RELEASE.md`: milestone MS-90, epics AWN2-T4 (5.0 release) and AWN2-T5 (consumer alignment).

## 8. Quality bar <a id="AWN-§8"></a>
A change is done when it builds clean, its logic is covered against `FakeBrowserSurface` where possible, the README
says what changed, a behaviour change bumps the major and is repacked with `tools/pack.ps1`, and its commit names its
ticket.

## 9. Glossary <a id="AWN-§9"></a>
- **Surface:** one controllable page (`IBrowserSurface`).
- **Lane:** an off-screen WebView2 for headless runs.
- **Spectator Mode:** recording the person's own actions into steps.
- **Live Observation:** the per-app CDP ports and instance registry an observer reads.
