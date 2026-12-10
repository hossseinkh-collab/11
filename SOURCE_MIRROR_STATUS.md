# GitHub source mirror status — 2026-12-10

- Latest locally verified source snapshot: v0.55.47.
- Local release ZIP: 81 files, SHA-256 6b3459b6c58f5aec131945f13f846fc45f6d154706f19326ab05a57fa1843331. The archive is retained in ChatGPT Library at /Live Dubbing/releases/live_dubbing_app_v0_55_47.zip.
- The corresponding change patch is committed on branch release/v0.55.47 as patches/v0.55.47-gui-ci.patch. Release metadata and Inno Setup version are also updated on that branch.
- The complete src/ and tests/ directories are not yet present as individual files in the GitHub repository. Do not claim a complete source mirror or run a passing Windows build.
- Latest observed Windows QA run #43 failed at the required source-directory preflight; all setup, test and build steps were skipped.
- Local validation for v0.55.47: 370 passed, 3 skipped, 96 subtests; targeted GUI/Workflow tests 14 passed, 3 skipped; compileall passed. PySide6 could not be installed because of package-index DNS failure.
- Remaining gate: mirror the complete source tree, then rerun the Windows QA workflow. No DRM, authentication or geoblock bypass is part of the project.
