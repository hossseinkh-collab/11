# Source Mirror Status

Updated: 2026-12-04

## Confirmed

- GitHub repository: `hossseinkh-collab/11`.
- Primary GitHub connection has administrator/push permission.
- Latest locally verified source package: v0.55.39.
- Full suite on a clean extraction: **359 passed, 2 skipped, 91 subtests passed**; `compileall` passed.
- Clean ZIP: 81 files; ZIP integrity clean; no cache/bytecode.
- ZIP SHA-256: `f6b9e30108e2785b0c551193bf3b06e6bee4cd0f7bb55c9ad84ee0f718ee31df`.
- Package archive is stored in the ChatGPT project Library; it is not a public GitHub release asset.
- On 2026-12-04, `.github/workflows/windows-ci.yml` was changed to fail explicitly when `src/` or `tests/` is absent. This prevents a skipped QA run from being reported as a successful Windows QA run.

## Not yet completed

The complete `src/` and `tests/` source trees are still not mirrored in this repository. Existing patch artifacts are reviewable diffs, not an integrated complete source tree. Windows executable and installer QA remain unverified.

## Next step

Synchronize the complete extracted source tree into this repository through an authenticated Git-capable environment, then rerun Actions and confirm the PySide6 GUI smoke, full tests, compileall and Windows build/installer lifecycle actually execute rather than skip.
