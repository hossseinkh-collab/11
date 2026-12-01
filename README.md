# Live Dubbing

Windows desktop prototype for lawful internet-TV playback and Persian live dubbing.

## Source mirror status — 2026-12-01

**The complete application source and test suite are not yet committed in this GitHub repository.** The repo currently contains release/development notes and automation metadata. This is not a full source mirror, and CI must not be interpreted as validating the app until the source tree is uploaded.

## Latest locally verified development package

- Version: **v0.55.28**
- Clean archive: [live_dubbing_app_v0_55_28_clean.zip](sandbox:/mnt/data/live_dubbing_app_v0_55_28_clean.zip) (92 ZIP entries including directory entries; 92 files? ZIP listing count 92, no cache)
- SHA-256: `ad330ffd7bca03f8ca619a2d39edbdda79328e1cd3e13aeb584f96d25ca86c73`
- Tests on extracted package: **341 passed, 2 skipped, 79 subtests**
- `compileall`: passed
- ZIP integrity: passed; no `__pycache__`, `.pytest_cache`, or `.pyc` included.
- GUI skip reason: PySide6 unavailable in local environment.

The package is stored in the user's ChatGPT Library; this repository does not currently host that binary.

## Windows QA workflow

`.github/workflows/windows-ci.yml` has been added. It detects the full source tree and runs Windows dependencies, PySide6 smoke, full pytest, compileall and build smoke only when `src/` and `tests/` are present. Until source is mirrored, it explicitly skips QA rather than reporting false success.

## Validation limits

No actual Windows build/installer run, physical audio-device playback, IPTV live playback, real Whisper/Piper/Gemini, or renderer-level A/V synchronization has been verified.

## Development snapshots

- [v0.55.28 snapshot](development-snapshot-v0.55.28.md): PCM controller detachment cleanup regression; 341 tests.
- Earlier development snapshot v0.55.27 documented in commit history.

Only lawful streams; no DRM, authentication, or geoblock bypass.
