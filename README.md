# Live Dubbing

Windows desktop prototype for lawful internet-TV playback and Persian live dubbing.

## Source mirror status — 2026-12-01

**The complete application source and test suite are not yet committed in this GitHub repository.** The repo currently contains release/development notes, patch artifacts and automation metadata. This is not a full source mirror, and CI must not be interpreted as validating the app until the source tree is uploaded.

## Latest locally verified development package

- Version: **v0.55.30**
- Package: [live_dubbing_app_v0_55_30.zip](sandbox:/mnt/data/live_dubbing_app_v0_55_30.zip) (81 files; 180,089 bytes; cache-free)
- SHA-256: `5b45c0460376f6ad01dc14519aecbc22f4a38542452486b208d06d59a476350c`
- Tests on extracted package: **344 passed, 2 skipped, 79 subtests**
- `compileall`: passed
- ZIP integrity: passed; no `__pycache__`, `.pytest_cache`, or `.pyc` included.
- Focused telemetry/controller/capture tests: 69 passed, 24 subtests.
- Qt-dependent skips: PySide6 unavailable in this environment.

The package is attached in the development chat, not hosted as a public GitHub binary. The v0.55.30 implementation patch is recorded at [patches/v0.55.30-capture-clock-ui.patch](patches/v0.55.30-capture-clock-ui.patch) and the [release notes](RELEASE_NOTES_0.55.30.md).

## Windows QA workflow

`.github/workflows/windows-ci.yml` detects the full source tree and runs Windows dependencies, PySide6 smoke, full pytest, compileall and build smoke only when `src/` and `tests/` are present. Until source is mirrored, it explicitly skips QA rather than reporting false success.

## Validation limits

No actual Windows build/installer run, physical audio-device playback, IPTV live playback, real Whisper/Piper/Gemini, or renderer-level A/V synchronization has been verified.

## Development snapshots

- v0.55.30: capture clock diagnostics are now wired to the UI (drift, sample count, re-anchors).
- [v0.55.28 snapshot](development-snapshot-v0.55.28.md): PCM controller detachment cleanup regression; 341 tests.

Only lawful streams; no DRM, authentication, or geoblock bypass.
