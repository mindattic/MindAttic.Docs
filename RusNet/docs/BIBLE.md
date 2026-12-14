# RusNet — Project Bible

> Single source of truth for what RusNet IS, is NOT, and the rules that keep it coherent.
> README says how to install and run it; this says how to think about it. The finish line lives in
> `docs/RELEASE.md`.

## 1. The one sentence <a id="RN-§1"></a>
Scan the network you administer and get every reachable device, what it is and how it connects, as a standard
JSON map and a self-contained interactive HTML report.

## 2. The product promise <a id="RN-§2"></a>
- Finds devices by ping sweep, ARP table and their own SSDP/mDNS advertisements.
- Identifies each as far as it will say: hostname, MAC vendor, OS guess, open common ports, device type.
- Any RusNet viewer loads any RusNet JSON; the HTML report is one file that works offline.
- The core is Python stdlib only.

## 3. What it is NOT <a id="RN-§3"></a>
- Not a penetration tool: no logging in, exploiting or evading anything — benign discovery only.
- Not for networks you do not own or are not authorised to assess.
- Not a monitoring service: one scan, one report.

## 4. Architecture canon <a id="RN-§4"></a>
```
 discovery/ (interfaces, ping, arp, dns, ports, ssdp, mdns, oui)
        └─► scanner.py ─► model.py (Scan) ─► network-map.json (docs/SCHEMA.md, v1)
                               └─► classify.py         └─► report.py ─► network-map.htm
 HTML export (assets/ + vendored MindAttic.Components) opens in any browser
 app/ (Electron, MindAttic kit) ─► RusNet.Electron.exe: scanning (python -m rusnet), live connections, views
```
### 4.1 Modules
`rusnet/` Python package (CLI `python -m rusnet`), `app/` the RusNet app (Electron; scans run
`python -m rusnet scan` from the folder holding `rusnet\`), `tests/` stdlib unittest suite.
### 4.2 Domain model
Scan, Interface, Host/Device (addresses, MAC, vendor, hostname, OS guess, services, device type) — see
`rusnet/model.py` and `docs/SCHEMA.md`.
### 4.3 Key services
Scanner (orchestrates discovery), classifier (offline heuristics), report builder (inlines CSS/JS, embeds data).

## 5. The Laws <a id="RN-§5"></a>
Inherits `MindAttic.HouseRules.md` by reference.
1. Discovery stays local and benign (§3). <a id="RN-LAW-1"></a>
2. `docs/SCHEMA.md` and `rusnet/model.py` change together. <a id="RN-LAW-2"></a>
3. The core uses the standard library only; extras (psutil) stay optional. <a id="RN-LAW-3"></a>
4. Reports are self-contained: vendored components, nothing fetched at view time. <a id="RN-LAW-4"></a>
5. A changed component is re-copied into `rusnet/assets/components/`. <a id="RN-LAW-5"></a>

## 6. Verified state <a id="RN-§6"></a>
1.0.0 (2da6032): scan, JSON + HTML report, both desktop viewers with Scan; parser and classification fixes
(ec6062c, 0da6305). One suite since RN-T49: `run.ps1` (the shared run menu) deploys the RusNet app with the Python side to
`<Release folder>\RusNet\` (R:\Apps\RusNet here); the .NET and pywebview viewers are retired.

## 7. Active frontier <a id="RN-§7"></a>
`docs/RELEASE.md` — milestone MS-79 "RusNet 1.0 on R:".

## 8. Quality bar <a id="RN-§8"></a>
The unittest suite passes; any schema change bumps the documented schema version; the HTML report opens offline
from a single file.

## 9. Glossary <a id="RN-§9"></a>
- **Schema v1** — the report JSON format in `docs/SCHEMA.md`.
- **OUI** — the MAC prefix that names the vendor.
- **Viewer** — the one HTML/JS app every surface hosts.
