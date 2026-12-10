# Live Dubbing

Windows desktop prototype for lawful internet-TV playback and Persian live dubbing.

## Latest locally verified package — v0.55.47 (2026-12-10)

- Clean ZIP: 81 source, test, workflow and packaging files; ZIP integrity passed; no cache or bytecode artifacts.
- SHA-256: `6b3459b6c58f5aec131945f13f846fc45f6d154706f19326ab05a57fa1843331`
- Full local suite on the extracted source: **370 passed, 3 skipped, 96 subtests passed**; `compileall` passed (Python 3.13.5).
- The three skips are PySide6 runtime tests. PySide6 installation could not complete because package-index DNS resolution failed in the local environment.
- Patch for this release: `patches/v0.55.47-gui-ci.patch` (against the v0.55.46 source snapshot).
- The full ZIP is retained in the ChatGPT Library at `/Live Dubbing/releases/live_dubbing_app_v0_55_47.zip`; it is not a public GitHub binary release asset.

## Source mirror status

**The complete `src/` and `tests/` trees are still not committed as individual files in this GitHub repository.** The current repository contains release/development notes, CI metadata and patch artifacts. The v0.55.47 change is pushed on branch `release/v0.55.47` as a patch and release metadata; it does not claim that the full source mirror is complete.

The latest recorded GitHub Windows QA run before this release (run #43) failed at `Require complete application source`; Python setup, dependencies, GUI tests, full tests and packaging were skipped. Do not treat that run as a successful Windows validation.

## Windows QA workflow

`.github/workflows/windows-ci.yml` deliberately fails when `src/` or `tests/` are missing instead of skipping QA and producing a misleading green result. After the complete source tree is mirrored, it installs Python, PySide6 and FFmpeg, runs GUI smoke tests, the full pytest suite, compileall and Windows build/installer checks.

## Validation limits

No actual Windows EXE/Installer build, real PySide6 desktop execution, physical audio-device playback, live IPTV playback, real Piper/Whisper/Gemini provider call, or end-to-end A/V synchronization has been verified for v0.55.47.

Only lawful streams; no DRM, authentication, or geoblock bypass.
