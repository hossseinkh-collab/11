# Source Mirror Status

Updated: 2026-12-05

## Confirmed

- GitHub repository: `hossseinkh-collab/11`.
- Primary GitHub connection has administrator/push permission.
- Latest locally verified source package: v0.55.41.
- Full suite on a clean extraction: **364 passed, 2 skipped, 96 subtests passed**; `compileall` passed.
- v0.55.41 adds a total queued-frame cap to timestamped PCM buffering, rejects oversized single chunks before unpacking, and releases consumed prefixes after partial rendering.
- Clean ZIP: 81 files; ZIP integrity clean; no cache/bytecode.
- ZIP SHA-256: `105f20385a06aec3e672270a6680bbb0cc2afb60009f6248d936c627db7bbb0d`.
- Package archive is stored in the ChatGPT project Library; it is not a public GitHub release asset.
- On 2026-12-04, `.github/workflows/windows-ci.yml` was changed to fail explicitly when `src/` or `tests/` is absent. This prevents a skipped QA run from being reported as a successful Windows QA run.

## Not yet completed

The complete `src/` and `tests/` source trees are still not mirrored in this repository. Existing patch artifacts are reviewable diffs, not an integrated complete source tree. Windows executable and installer QA remain unverified.

## Next step

Synchronize the complete extracted source tree into this repository through an authenticated Git-capable environment, then rerun Actions and confirm the PySide6 GUI smoke, full tests, compileall and Windows build/installer lifecycle actually execute rather than skip.
