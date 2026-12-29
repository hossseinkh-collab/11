**Current development version: 0.56.14.**

The full Windows source is reconstructed from the pinned source bundle and ordered CI patches; the reconstructed source artifact is retained with each successful build.

# Live Dubbing

**Current development version: 0.56.14.** The Windows CI PCM health patch now uses Git hunk recounting and has corrected unified-diff boundaries. Local suite: 497 passed, 6 skipped; Windows build/GUI/installer verification remains pending. This repository still reconstructs application source from versioned encoded source shards during CI; the complete source tree is not directly mirrored as ordinary Git files. The downloadable source ZIP is the complete local project snapshot.

**Version: 0.56.14 (candidate)** — Windowed realtime duck detection is staged in Windows CI. The latest hosted Windows run (#115) failed; this release is not yet validated or installer-ready.

## Latest verified code delta — v0.55.99

- Added `patches/v0.55.96-stale-capture-session-guard.patch`: capture PCM now carries its originating playback-session ID through conversion and stale blocks are rejected atomically if a seek/reconnect reset wins the race before FIFO submission.
- Regression tests cover stale direct submissions and a reset between conversion and submission.
- Local validation against the v0.55.95 source archive: **478 passed, 3 skipped, 139 subtests passed**; `python -m compileall -q main.py src scripts` passed.
- This commit adds the verified incremental patch only. The full v0.55.95 source bundle has **not** yet replaced the older v0.55.41 source baseline represented by this repository; Windows/PySide6/live-stream validation is not claimed.

# Live Dubbing

Windows desktop prototype for lawful internet-TV playback and Persian live dubbing.

## Latest locally verified package — v0.55.41 (2026-12-06)

- Clean ZIP: 81 files; ZIP integrity passed; no `__pycache__`, `.pytest_cache`, or `.pyc`.
- Archive contents: 37 files under `src/`; 29 files under `tests/`.
- SHA-256: `105f20385a06aec3e672270a6680bbb0cc2afb60009f6248d936c627db7bbb0d`
- Full test suite on a fresh extraction: **364 passed, 2 skipped, 96 subtests passed**.
- `python -m compileall -q main.py src scripts`: passed.
- The v0.55.41 ZIP is available in the ChatGPT Library/conversation download; it is not published as a public GitHub binary asset.
- See [CODEX_IMPORT_HANDOFF.md](CODEX_IMPORT_HANDOFF.md) for the exact procedure to mirror the archive's complete source into this repository.

### v0.56.14 validation update
- A/V arrival-skew configuration rejects booleans, text/bytes, NaN, and infinities; integer and float thresholds remain supported.
- Local validation: 500 passed, 6 skipped, 163 subtests; compileall passed. Hosted Windows validation is tracked in PR #5.

## Source mirror status

**The complete application source and test suite are not yet committed in this GitHub repository.** This repository currently contains release/development notes, patch artifacts and CI metadata, not the full `src/` and `tests/` trees. A handoff note has been committed, but it is not a source upload.

## Windows QA workflow

`.github/workflows/windows-ci.yml` requires both `src/` and `tests/` before proceeding. Since 2026-12-04, it fails explicitly when either directory is missing instead of skipping all QA steps and producing a misleading green result. After the complete source is mirrored, it installs Python, PySide6 and FFmpeg, runs the GUI smoke test, full pytest suite, compileall and Windows build smoke.

The Windows QA workflow now also installs Inno Setup, compiles `packaging/LiveDubbing.iss`, verifies that a versioned installer EXE was produced, and retains the frozen app directory plus installer as a 14-day Actions artifact. These stages execute only after the required source mirror check, GUI smoke, full tests, compile and PyInstaller build succeed.

## Validation limits

v0.55.41 adds a bounded queued-frame budget to timestamped PCM buffering, rejects over-budget single segments and trims consumed prefixes during partial rendering. No actual Windows executable/installer build, real PySide6 window run, physical audio-device playback, live IPTV playback, real Whisper/Piper/Gemini provider call, or renderer-level A/V synchronization has been verified for v0.55.41. Two Qt-dependent tests were skipped because PySide6 is unavailable in the local validation environment.

Only lawful streams; no DRM, authentication, or geoblock bypass.


### Validation snapshot (v0.55.99)
- Hosted Windows CI validates all three bundled FFmpeg executables with `-version`, requires the license directory and bundle notice, and repeats the checks against the installed package before GUI smoke testing.


## Latest verified code delta — v0.55.99

- Queue backpressure telemetry now warns at 80% of the queue high-water mark; this is diagnostic only and does not alter admission, eviction, or playback policy.
- Regression coverage checks the threshold, below-threshold behavior, and missing-watermark fallback.
- Local validation: 477 passed, 6 skipped, 139 subtests passed; compileall passed. Native Windows GUI/device tests remain subject to hosted CI.
