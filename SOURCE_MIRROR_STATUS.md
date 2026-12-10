# GitHub source mirror status — 2026-12-10

- Latest locally verified source snapshot: v0.55.48.
- Local release ZIP: 82 files, SHA-256 61ec6ba7bc50c7a494653b1dc6b2886a1c070a7e067f93be7574a203c3a06592; retained in ChatGPT Library at /Live Dubbing/releases/live_dubbing_app_v0_55_48.zip.
- The v0.55.48 change is committed on branch release/v0.55.48. The Windows build script, build-workflow regression test, main entrypoint, supporting requirements, Windows smoke script, installer definition and release metadata are committed as individual files.
- The complete src/ tree and tests/test_pyside6_smoke.py are still not mirrored as individual GitHub files. Do not claim a complete source mirror or successful Windows build.
- The Windows QA workflow now checks these required application files explicitly and will fail before dependency installation while the core source is absent.
- Latest observed main-branch Windows QA run #43 failed at the earlier source-directory preflight; all setup, test and build steps were skipped.
- Local validation for v0.55.48: 373 passed, 3 skipped, 96 subtests; compileall passed. The three skips are PySide6-dependent tests because package-index DNS prevented installation.
- No Windows EXE/Installer, physical audio, live IPTV, real provider or end-to-end A/V-sync validation is claimed. No DRM, authentication or geoblock bypass.
