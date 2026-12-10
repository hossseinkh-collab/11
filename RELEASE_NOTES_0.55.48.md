# Live Dubbing v0.55.48

## Changes
- Windows build script now checks native exit codes after dependency installation and PyInstaller, and requires a non-empty EXE artifact before reporting success.
- Standardized workflow path to .github/workflows/windows-ci.yml; enabled pull_request runs.
- Added a strict preflight for the MainWindow, PySide6 test, workflow tests, Build script and installer inputs before QA dependencies are installed.
- Added regression tests for build failure gates, executable output validation and required-source preflight.

## Validation
- Full suite on clean ZIP extraction: 373 passed, 3 skipped, 96 subtests.
- compileall passed.
- ZIP: 82 files; testzip passed; no pycache/bytecode; SHA-256 61ec6ba7bc50c7a494653b1dc6b2886a1c070a7e067f93be7574a203c3a06592.
- PySide6 could not be installed because package-index DNS resolution failed. Windows runner, EXE, Installer, real providers, IPTV and A/V sync were not executed.
