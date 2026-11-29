# MindAttic.Cryptography — Release charter

> The one finish line this repo is working toward (owner, 2026-11-27, MAT-T319).

## 1. What this is
A planned shared library of cryptographic helpers. It was never built: the repo holds agent scaffolding and docs
only, no project file and no source.

## 2. The milestone: none (archive candidate) <a id="milestone"></a>
- **Milestone:** none.
- **Published means:** nothing is published, and no repo references it.
- **The natural stopping point:** this repo already stands at it. The one extraction that would have filled it
  (Argon2id, PHC, TOTP and secret resolution from MindAttic.Authentication) was tried and reverted, and those
  primitives stay in MindAttic.Authentication on purpose. No consumer needs this library, so the recommendation
  to the owner is to archive the GitHub repo.

## 3. Done when (acceptance checks)
1. signoff: the owner archives the repo, or names a consumer that needs a shared crypto library. In that case a
   real charter replaces this one.

## 4. Epics, in priority order
None.

## 5. Out of scope (not before this milestone)
- Creating the class library, and moving primitives out of MindAttic.Authentication (see its RELEASE.md §5).
- Code cleanup, README refresh and bughunt sweeps. There is no code to sweep.

## 6. Current verified state
- No `.csproj` and no source files. No MindAttic repo references `MindAttic.Cryptography` (checked
  2026-11-27).

## 7. Decision record
- 2026-11-27: charter drafted as an archive recommendation. Legion vote: Approve, 9 of 9 (plurality quorum, 1.0). No dissent.
- Triage: 3 open: wont-do 3, kept 0.
