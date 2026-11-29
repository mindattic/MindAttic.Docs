# MindAttic.Cryptography — Project Bible

> Single source of truth for what MindAttic.Cryptography IS, is NOT, and the rules that keep it coherent.
> README says what is in the repo; this says how to think about it. The finish line lives in
> `docs/RELEASE.md`.

## 1. The one sentence <a id="M.CRYP-§1"></a>
MindAttic.Cryptography is a placeholder for a shared .NET library of cryptographic helpers. It has never held
any code.

## 2. The product promise <a id="M.CRYP-§2"></a>
None yet. Had it been built, it would have given MindAttic libraries one shared, reviewed home for crypto
primitives instead of each library carrying its own.

## 3. What it is NOT <a id="M.CRYP-§3"></a>
- NOT the home of MindAttic's password hashing, PHC strings, TOTP or secret resolution. Those live in
  MindAttic.Authentication. An earlier extraction into this repo was reverted.
- NOT a dependency of any MindAttic repo. Nothing references it.

## 4. Architecture canon <a id="M.CRYP-§4"></a>
No projects. The repo holds:
- `AGENTS.md`: pointer to the shared agent standard.
- `.claude/`, `.agent/`: client settings and portable command pointers.
- `.github/workflows/docs.yml`: the shared docs-site workflow.
- `docs/`: this bible, `RELEASE.md` and the generated `USER_STORIES.md`.

## 5. The Laws <a id="M.CRYP-§5"></a>
Inherits `../../MindAttic.HouseRules.md` by reference.

### <a id="M.CRYP-LAW-1"></a> M.CRYP-LAW-1: no code without a consumer
No library is created here until a named MindAttic repo needs a primitive it cannot reasonably keep itself.

## 6. Verified state <a id="M.CRYP-§6"></a>
- 2026-11-27: no `.csproj` and no `.cs` files in the repo. No repo in the workspace references
  `MindAttic.Cryptography`.

## 7. Active frontier <a id="M.CRYP-§7"></a>
None. `docs/RELEASE.md` recommends archiving the repo.

## 8. Quality bar <a id="M.CRYP-§8"></a>
Not applicable until code exists. If code ever does exist, it follows MindAttic.Authentication's bar:
failure-case tests on every security-critical path, and whole-number versions.

## 9. Glossary <a id="M.CRYP-§9"></a>
- **Primitive**: a low-level crypto building block (a hash, a KDF, an HMAC, TOTP).
