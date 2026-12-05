# Source Mirror Status

Updated: 2026-12-06

## Confirmed

- GitHub repository: `hossseinkh-collab/11`.
- Primary GitHub connection has administrator/push permission.
- Latest locally verified source package: v0.55.41.
- Full suite on a clean extraction: **364 passed, 2 skipped, 96 subtests passed**; `compileall` passed.
- v0.55.41 adds a total queued-frame cap to timestamped PCM buffering, rejects oversized single chunks before unpacking, and releases consumed prefixes after partial rendering.
- Clean ZIP: 81 files (37 under `src/`, 29 under `tests/`); ZIP integrity clean; no cache/bytecode.
- ZIP SHA-256: `105f20385a06aec3e672270a6680bbb0cc2afb60009f6248d936c627db7bbb0d`.
- The archive was recovered from the ChatGPT Library and re-verified in the current runtime on 2026-12-06.
- `CODEX_IMPORT_HANDOFF.md` was committed to document the exact source-import procedure and verification requirements.
- On 2026-12-04, `.github/workflows/windows-ci.yml` was changed to fail explicitly when `src/` or `tests/` is absent. This prevents a skipped QA run from being reported as a successful Windows QA run.

## Not yet completed

The complete `src/` and `tests/` source trees are still not mirrored in this repository. Existing patch artifacts are reviewable diffs, not an integrated complete source tree. The handoff document does not itself upload the archive. Windows executable and installer QA remain unverified.

## Blocker

The available GitHub connector can create text files and Git objects, but this session has no supported binary-file bridge from the recovered ZIP in the ChatGPT Library/container into GitHub's blob/contents APIs. The archive's bytes are available for local download and validation, but cannot be streamed into the repository through the current connector interface.

## Next step

Use Codex or a local Git-capable environment with the verified v0.55.41 ZIP. Follow `CODEX_IMPORT_HANDOFF.md`, mirror the complete source tree on a branch, run Actions, and confirm the PySide6 GUI smoke, full tests, compileall and Windows build/installer lifecycle actually execute rather than skip.
