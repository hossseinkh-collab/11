# Live Dubbing

Windows desktop prototype for lawful internet-TV playback and Persian live dubbing.

## Source mirror status — 2026-12-01

**The complete application source and test suite are not yet committed in this GitHub repository.** The repo currently contains release/development notes, patch artifacts and automation metadata. It is not a full source mirror, and CI must not be interpreted as validating the app until the source tree is uploaded.

## Latest locally verified development package

- Version: **v0.55.31**
- Package: [live_dubbing_app_v0_55_31.zip](sandbox:/mnt/data/live_dubbing_app_v0_55_31.zip) (81 files; 180,899 bytes; cache-free)
- SHA-256: `87594f8fccbd564e3746effdbcdf203a29abe26101f9fb85ad9f9c17845ff3dc`
- Tests on extracted package: **346 passed, 2 skipped, 84 subtests**
- `compileall`: passed
- ZIP integrity: passed; no `__pycache__`, `.pytest_cache`, or `.pyc` included.
- Qt-dependent skips: PySide6 unavailable in this environment.

The package is attached in the development chat, not hosted as a public GitHub binary. The v0.55.31 code/test patch is available at [patches/v0.55.31-capture-discontinuity-reset.patch](patches/v0.55.31-capture-discontinuity-reset.patch), with [release notes](RELEASE_NOTES_0.55.31.md).

## Windows QA workflow

`.github/workflows/windows-ci.yml` detects the full source tree and runs Windows dependencies, PySide6 smoke, full pytest, compileall and build smoke only when `src/` and `tests/` are present. Until source is mirrored, it explicitly skips QA rather than reporting false success.

## Validation limits

No actual Windows build/installer run, physical audio-device playback, IPTV live playback, real Whisper/Piper/Gemini, or renderer-level A/V synchronization has been verified.

## Development snapshots

- v0.55.31: large capture PTS discontinuities clear old FIFO and queued dub audio.
- v0.55.30: capture clock diagnostics wired to UI telemetry.
- [v0.55.28 snapshot](development-snapshot-v0.55.28.md): PCM controller detachment cleanup regression; 341 tests.

Only lawful streams; no DRM, authentication, or geoblock bypass.
