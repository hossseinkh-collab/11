# Codex source import handoff

This handoff is for completing the source mirror in `hossseinkh-collab/11`.

## Authoritative source package

- Release: `v0.55.41`
- Archive: `live_dubbing_app_v0_55_41.zip` (81 files; 37 under `src/`; 29 under `tests/`)
- SHA-256: `105f20385a06aec3e672270a6680bbb0cc2afb60009f6248d936c627db7bbb0d`
- The archive passed `zipfile.testzip()` and has no `__pycache__`, `.pytest_cache`, or `.pyc` entries.
- Locally verified: 364 passed, 2 skipped, 96 subtests passed; `python -m compileall -q main.py src scripts` passed.
- The two skipped tests require PySide6, which was unavailable in the package-validation environment.

## Required Codex task

1. Open this repository in Codex and use the supplied v0.55.41 ZIP as the source of truth.
2. Verify the archive SHA-256 above before extraction.
3. Extract it to a temporary directory. Review the diff before copying anything.
4. Mirror the complete `src/`, `tests/`, and `scripts/` trees, plus `main.py`, `VERSION`, `README.md`, `CHANGELOG.md`, requirements files, and packaging/build files.
5. Preserve the repository's fail-closed Windows CI workflow. Reconcile workflow files instead of replacing a stricter workflow with a weaker one.
6. Do not copy caches, bytecode, local secrets, API keys, or machine-specific files.
7. Run the full test suite, compileall, PySide6 GUI smoke test, and Windows build/installer smoke test. Report skips and environment limitations explicitly.
8. Commit the complete source mirror to a branch and open a PR; do not force-push or overwrite unrelated repository history.
9. Merge only after the Actions run proves that `src/` and `tests/` were actually discovered and executed.

## Important status

The complete source tree is **not yet present** in this GitHub repository. This document is a handoff, not evidence that the source upload or Windows build has completed. The archive is currently available in the ChatGPT conversation/library, not as a GitHub release asset.
