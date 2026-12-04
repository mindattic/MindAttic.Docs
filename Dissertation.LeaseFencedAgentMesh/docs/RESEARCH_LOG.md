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
