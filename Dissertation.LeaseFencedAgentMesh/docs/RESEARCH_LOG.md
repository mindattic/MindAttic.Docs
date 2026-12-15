# Research log

These are dated findings from the running system, cited from the manuscript as a data appendix. Chapters state settled principles in the present tense. This file keeps the record of how each one was found.

**M1. 2026-12-03: The claims audited against the code.** A read of the case's code against its owner's description ("both machines appear in each other's windows automatically, push-notified, every CLI in sync and typeable from either machine") found four gaps between the description and the code.

1. **Joining was nearly automatic.** A new machine creates its own login on the shared store, with a password generated locally and never sent anywhere. It writes its own configuration and pairs through a one-time nonce checked against the private network's identity service, with no trust on first use. A background pairer is the fallback. The remaining human steps are the ones that prove identity: a browser approval, an elevation prompt, and each agent login.
2. **Observation was polled, not pushed.** Each dashboard re-read the shared store every 30 seconds by default. One code path stopped the re-read whenever the local status stream was live, so an idle dashboard could miss a new peer until the user acted.
3. **Remote sessions were built but closed by default.** Live streaming and typing into another machine's session were implemented. The owner's peer token carries interact rights, and one keyboard holder per session is enforced. But a machine that joined shared none of its sessions, so nothing was visible. Remote sessions also opened only on request.
4. **Claims held as described.** A claim is a single conditional update on the store's own clock, with a lease, a grace period and a fencing generation. Both closing a ticket and pushing code check that generation.

Changes made in response:
All four landed the same day (v411 to v413):
- A machine shares its sessions with paired peers by default on its first join. An owner's later opt-out is remembered and never reversed by a re-join.
- The dashboard re-reads on its own timer.
- Peers send each other direct notifications on join, leave, session start/stop and sharing changes. Bursts are combined into one notification, and the poll stays as the fallback.
- Every shared remote session opens as a tab automatically. A tab the user closed stays closed until its session restarts.

None of these is yet measured on two real machines.

Refinements:
- **R1.** Shared observation needs its own refresh path. It must not depend on whether a local feed happens to be live.
- **R2.** A capability that is off by default is, to its user, a capability that does not exist. Defaults decide what a mesh is.
- **R3.** Push is an optimisation over a poll that is always running. It is never the only way state arrives.

**M2. 2026-12-03: Not every store moves to the shared server.** The owner kept some application databases on one machine. Moving them to the shared server was not wanted yet. A peer machine still had to reach them.

The machine's database engine now accepts network connections on one fixed port. Its firewall admits only the private overlay network's address range. The engine accepts the database's own logins as well as Windows sign-in, because the machines share no domain.

Each peer gets its own login on that machine, scoped to the application databases. Its password is generated on the machine that hosts the database and is never printed. It travels only over the overlay network. The engine's built-in administrator login stays disabled.

The same login was verified from the host by address and by its overlay name, and both connected. The host's plain name resolved to its home-network address, which the firewall does not admit. So a peer must address the host by its overlay name.

Refinements:
- **R4.** Shared state goes to the shared store. Data that one machine owns can stay on that machine, reached as a peer, provided the access is per peer and limited to the overlay network.
- **R5.** A peer names a host by the host's overlay identity, never by a local network name. The same name must work from anywhere, and the firewall that trusts the overlay must be the one that is reached.

**M3. 2026-12-04: An address range is not an identity; a VPN beside the overlay.** The owner turned on a commercial VPN (ProtonVPN, WireGuard) to run at all times. The overlay kept working: it installs a host route per peer on its own adapter, so peer traffic ignores the VPN's default route. The shared server stayed on a direct path; the laptop went through a relay, which adds latency, not failure, because every mesh protocol is TCP.

The same check found that the rig's internet provider uses carrier-grade NAT with an address in 100.64.0.0/10, the overlay's own range. The SQL Server firewall rule of M2 admitted that range on every adapter, so it also admitted the provider's other customers. The rule now admits only the overlay's adapter (MAT-T563).

A review of the code against Chapter 7 also found that a node's SQL password is still read from a plain-text file, beside the sealed copy written for it (M.ORCH-T2711), and that the check deciding whether a close is fenced compares how two files spell the server rather than which server they name, so a change of spelling switches fencing off with no warning (M.TIX-T804).

Changes: firewall rule scoped to the overlay adapter; fixes filed for the password and the instance comparison; a `mesh doctor` that checks routes, relays, resolver drift, firewall scope, instance agreement and clock skew (M.ORCH-T2709). Chapters 7.2, 7.3 (new) and 9.1 brought up to the built hardening (DNHA-T57).

Refinements:
- **R6.** An address range is not an identity. A rule that must use the network names the interface, not the range (refines R4).
- **R7.** Resolve names to overlay addresses when configuration is written, not at each connection: a VPN's DNS protection can override the overlay's resolver (refines R5).
- **R8.** A safety check that can be turned off by a configuration's spelling must fail loudly when it turns itself off.

**M4. 2026-12-04: A safeguard's cost lands on everyone who shares its store.** Auto-filing a missing membrane during a roll-up (M.TIX-T797) linked each part through the general link path, which rebuilds the whole ticket graph to rule out a cycle. Inside the close's write transaction that took minutes for a container with many parts, and every other writer on the shared database timed out ("busy past its timeout"), on every machine. A brand-new ticket cannot close a cycle, so its links now skip the check (M.TIX-T803); the close that had hung now takes 15 seconds.

Refinement:
- **R9.** In a shared store, the cost of work done inside a write transaction is paid by every node. Checks inside it must be bounded by what the write can actually affect, not by the size of the store.

**M5. 2026-12-04: A credential's format has more readers than its writer knows.** Sealing the mesh SQL password (M.ORCH-T2711, M.TIX-T805) changed where two applications read it. A search of every repository for the configuration file's path found a third reader, the job scheduler's mesh lease (M.SCHD-T154), and a fourth inside the Orchestrator itself (the mesh doctor's own read of the Tickets file). Had the plain-text copy been stripped first, the scheduler's jobs would have lost their mesh leases on every node at once, and the doctor would have reported a healthy database as down. The migration was therefore ordered: every reader learns the sealed copy and is deployed, and only then is the plain copy removed, the same expand-then-contract order the design already requires for schema changes (S6, section g).

Refinement:
- **R10.** A change to where a shared secret lives is a contract change. Find every reader by searching for the path, not by memory; deploy readers that accept both forms first; remove the old form last.

**M6. 2026-12-04: A slow step is not a hung step, and neither may be unbounded.** The rig's nightly local database backup appeared to hang two nights running: the 19 GB Prose backup file stopped changing and the job used almost no CPU. The database engine showed otherwise: the backup had finished, and the verification that reads the file back was progressing at about 10 MB/s off a slow USB disk, two hours in. The defect was that every SQL call had no timeout, so a slow step held the job, and the job's own four-hour limit killed it mid-verification, leaving a partial file that only the end of a successful run would have cleaned (M.SCHD-T155). The mesh's backups of the shared databases were then built for a Windows host with the same bounds (M.ORCH-T2720).

Refinements:
- **R11.** Every call that waits on another system carries a bound, and running out of it is a reported failure for that one item, not a stall for the whole job. Measure progress at the system doing the work before calling something hung.
- **R12.** Clean up an interrupted run at the start of the next one, not only at the end of a successful one: the run that would clean up is the run that was killed.

**M7. 2026-12-04: Two copies of a secret drift; the migration that keeps one must check they agree.** With every reader deployed (M5), the migration that removes the plain-text SQL password was run on the rig. It refused: the sealed copy held a different, older password from the one both configuration files used, and the one the live connections proved. Stripping the plain copy would have left the node with only a password that no longer worked, and every claim, close and scheduled job on it would have failed at once. The migration's own rule (refuse unless every copy agrees) caught it; the stale sealed file was set aside, the live password sealed, and the plain copies removed, after which both shared databases and the ticket CLI connected through the sealed copy alone. A second lesson came from the same step: a diagnostic helper named `H` was taken by the shell for its built-in history command, and the error it threw echoed part of the secret into the operator's transcript. A check written to compare secrets without showing them must not depend on names the shell may already own.

Refinements:
- **R13.** Keep one copy of a secret. Where a transition needs two, the step that removes one must first prove they agree, against the system that uses them (a live connection), not against each other.
- **R14.** Code that handles a secret must fail closed and quietly: errors on that path must not echo their inputs.

**M8. 2026-12-14: A node's hot path cannot cross the overlay.** With the per-machine store, Tickets and the mesh database all served from the remote node (mindattic-01, 109 ms round trip over Tailscale), the daemon's tick issued its queries one after another and took 4.5 to 5.3 minutes, every 12 minutes or so. The symptom surfaced far from the cause: the pacing hook reported "the daemon hasn't updated the pace" and named the daemon as not running, while it was running and merely waiting on the network. At the same time the gateway redialled an unreachable peer every 8 seconds (fixed with a backoff to 10 minutes, M.ORCH-T5025). The owner parked the mesh and moved every database except the two internet-facing web apps' back to the local server (MAT-T666): 32 databases, each frozen read-only at the source, backed up with checksums, copied, hash-compared, restored and row-count-compared before the next. After the move a ticket read against the local copy took about 2 seconds once the restores stopped competing for the disk (reads taken during a restore took 15 to 34 seconds, a reminder to measure on a quiet machine), and the engine store's migration took 11 seconds.
Refinements:
- **R15.** Latency multiplies by the number of sequential round trips. A store on a node's hot path (the tick, a hook, an interactive command) must be local, or its access must be batched to a bounded number of round trips; measure the tick, not one query.
- **R16.** Only state that must be reachable from the internet, or shared between nodes, belongs on a shared server. Everything else stays with the node that writes it until replication is proven.
- **R17.** A peer that is down is retried with exponential backoff to a ceiling, never at a fixed short interval; the retry cost is paid on every tick of the node that dials.

**M9. 2026-12-15: A node on a network nobody in the mesh controls is reachable only by relay; and a measurement before an optimisation.** Bringing the laptop back without the overlay vendor found four things in one day.

1. **The laptop's network allows no inbound path at all.** Its router belongs to a homeowners' association: no port forwarding, no UPnP gateway answered an SSDP search, and the only IPv6 is the operating system's Teredo tunnel. The overlay itself reaches the laptop only through its vendor's relay, never directly, so hole punching fails on that path. The mesh's own transport therefore needs its relay, not only its rendezvous, and the relay needs a public host. It was placed on the existing shared server rather than a new one.
2. **The rendezvous assumed its host's operating system.** It was written for a Windows server: its private key was sealed with the platform's data-protection API and the service installed with that platform's service manager. The shared server runs Linux. The port kept the key on the box as a file readable only by the service's own account, kept the platform sealing where it exists, and changed nothing else: the protocol, the mutual TLS and the relay's quotas were already portable. The cloud provider's firewall, a layer outside both hosts, still dropped the relay's port after the host itself accepted it.
3. **The per-agent memory cost to be shared had already been removed.** A proposal to share tool servers between agent processes, cited from a figure of 254 MB per agent measured four weeks earlier, was measured again before any change. The server behind that figure had been removed from every login in the meantime; each remaining server runs once per repository, and the one that could run twice holds process-wide state (a current "universe") that sharing would leak between clients. Two environment switches said to cut memory saved 7 MB against a run-to-run spread of 35 to 70 MB. Nothing was changed.
4. **A fallback and its undo were not inverse.** When the interface crashed, each chat was turned into a terminal session; when an interface returned, each was turned back into a new chat over the same model session, while the older chat for that session could stay open. Repeated crashes left several open chats per session, shown to the owner as idle sessions that did not exist. The fix closes all but one open chat per session after a grace period, never one that is running, and removes nothing when the chat host cannot be read.

Refinements:
- **R18.** Plan for at least one node that can accept no inbound connection. A mesh transport for owner-run machines on consumer networks needs a relay as a first-class path, hosted where both sides can dial out to it; direct paths are an optimisation.
- **R19.** A service meant to run on "a server" must state which operating system's facilities it uses for secrets and supervision, and keep those behind one seam, so a different host changes one file.
- **R20.** Re-measure a cost before acting on it. A figure from a past state of the system is a hypothesis about the present one.
- **R21.** A pair of conversions (A to B on failure, B back to A on recovery) must be idempotent over the identity they share, or each failure leaves a duplicate. Make the recovery reuse what exists, and sweep duplicates under the same safety rules as any automatic removal.

**M10. 2026-12-15: Two machines on one LAN under a consumer VPN; and tests that passed for the wrong reason.** The laptop rejoined over the home network with the owner's VPN on, and the whole test suite was run for the first time since the transport was built.

1. **The VPN's split tunnel decides the path.** With the overlay's address range excluded from the VPN, the overlay found a direct LAN path between the two machines (no relay), and the mesh's own probes measured 16 ms one way and 28 ms back, every step passing both ways. Without the exclusion, the same pair went through the overlay vendor's relay 5 ms away in another city. The path is chosen by a setting on a product neither the mesh nor the overlay controls.
2. **The VPN lowered the overlay's MTU below what QUIC needs.** The overlay adapter on the hub dropped from 1280 to 1200 bytes in the same minute the VPN started. QUIC sends 1200-byte datagrams plus 28 bytes of headers, so every QUIC link from that machine failed its path check, and links fell back to TLS over WebSocket. The check was right and was kept; the fix is the adapter's MTU (an administrator setting the VPN may reset on reconnect), and the warning is the mesh's job.
3. **About forty transport tests had been passing or failing for the wrong reason.** The test helpers built node certificates with ephemeral private keys, which the platform's TLS stack refuses for a server; production code already loaded them correctly. So every test of a link failed at the handshake. One of them, "a revoked node is refused", had passed throughout: it asserted only that the handshake threw, and it always threw. Once the certificates were fixed, the refusal turned out to happen, but later than the test assumed: under TLS 1.3 the client finishes its handshake before the server judges the client's certificate, so the revoked dialler gets a link object that fails on first use. The security property held; the test had never been checking it.
4. **The test runs exposed tonight's own registry drift.** Twenty-six settings added during the day had not been marked as shared or machine-local, and one route was mapped twice; the checks that enforce both were among the failures, not the passes.

Refinements:
- **R22.** A refusal test must show the refused party was otherwise able to succeed: pair every "X is refused" with the same setup minus the reason for refusal, which must connect. A negative test alone passes whenever the whole path is broken.
- **R23.** With TLS 1.3 and client certificates, the dialler cannot learn of a refusal from its handshake. Either the acceptor confirms admission in-band, or the dialler treats a link as admitted only after its first exchange; a dashboard must not show such a link as up before then.
- **R24.** A node behind a VPN must measure, not assume, its overlay MTU and say which transport that leaves it, because the VPN can change it at any reconnect.
