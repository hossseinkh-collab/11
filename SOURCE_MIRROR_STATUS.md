# Source mirror status — 2026-12-21

- Repository: `hossseinkh-collab/11`, branch `main`.
- Latest locally verified release package: `LiveDubbing_v0_55_96.zip`.
- Release package SHA-256: `2c65ee43217f0e62672684d232aef959a93795dc6f4663a14d215f8d2c535ec8`.
- Embedded source bundle: `source-bundles/LiveDubbing-source-v0.55.96.zip`; SHA-256: `f5eace0500b2304459ac91833f1019055980e48964b2b760f08321af65496464`.
- Local verification: ZIP integrity passed; 186 release files; 38 source files and 30 test files; no `__pycache__`, `.pyc`, or `.pytest_cache` entries; pytest **478 passed, 3 skipped, 139 subtests passed**; compileall passed.
- Incremental code fix: `patches/v0.55.96-stale-capture-session-guard.patch` is committed in GitHub. It prevents stale capture PCM from entering the new playback session after seek/reconnect races.
- GitHub commit containing the patch: `29b015939c07c29d5bcfcd9e4b3274364535b782`.
- Documentation commits followed; current branch head is recorded by GitHub after the latest README/status update.

## Outstanding mirror blocker

The repository does **not** yet contain the complete v0.55.96 source tree or the embedded source bundle and its binary parts. The latest Windows QA run therefore failed at the required-source preflight step; dependency installation, PySide6 smoke tests, full Windows tests, executable build, installer compile/install/uninstall were skipped. No Windows build or live IPTV playback success is claimed.

The release ZIP and source bundle are available in the ChatGPT working files, but the connected GitHub interface in this session only accepts text content for file/blob creation; there is no supported bridge to stream the local ZIP/binary parts into GitHub. Do not mark source mirroring complete until the bundle and parts are committed and the Windows workflow passes.
