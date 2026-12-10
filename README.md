# Live Dubbing

Windows desktop prototype for lawful internet-TV playback and Persian live dubbing.

## Latest locally verified package — v0.55.48 (2026-12-10)

- Clean ZIP: 82 files; ZIP integrity passed; no `__pycache__`, `.pytest_cache`, `.pyc` or `.pyo`.
- SHA-256: `61ec6ba7bc50c7a494653b1dc6b2886a1c070a7e067f93be7574a203c3a06592`
- Full test suite on a fresh extraction: **373 passed, 3 skipped, 96 subtests passed**; `python -m compileall -q main.py src scripts tests` passed (Python 3.13.5).
- The three skips are PySide6 runtime tests. PySide6 could not be installed because package-index DNS resolution failed in the local environment.
- Version metadata and Inno Setup AppVersion are synchronized at `0.55.48`.
- The release ZIP is retained in the ChatGPT Library at `/Live Dubbing/releases/live_dubbing_app_v0_55_48.zip`; this is not a public GitHub binary release asset.

## Changes in v0.55.48

- Windows packaging fails immediately when dependency installation or PyInstaller exits non-zero.
- The build script requires a non-empty `dist/LiveDubbing/LiveDubbing.exe` before reporting success.
- The project workflow is now named `.github/workflows/windows-ci.yml`, matching the GitHub repository's canonical workflow path. It runs on pull requests and preflights critical source files before dependency installation.
- Local tests cover build exit-code handling, executable artifact validation and the required-source preflight.

## GitHub source mirror status

The complete application source is **not yet mirrored** in this repository. This branch contains release metadata, the Windows build script, supporting requirements/smoke script and workflow regression test, but the complete `src/` tree and the PySide6 MainWindow tests are still missing as individual GitHub files. The strengthened Windows preflight will fail explicitly until those required files are present.

The last observed main-branch Windows QA run (#43) failed at its source preflight; Python setup, GUI tests, full tests and packaging were skipped. Do not treat it as a Windows build validation.

## Validation limits

No actual Windows EXE/Installer build, real PySide6 desktop execution, physical audio-device playback, live IPTV playback, real Piper/Whisper/Gemini provider call, or end-to-end A/V synchronization has been verified for v0.55.48.

Only lawful streams; no DRM, authentication, or geoblock bypass.
