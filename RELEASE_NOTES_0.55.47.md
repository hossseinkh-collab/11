# Live Dubbing v0.55.47

## Changes
- Added a PySide6 runtime regression that shows the real MainWindow, processes Qt events, checks isVisible(), runs the shared smoke contract and confirms clean shutdown.
- Added explicit PowerShell exit-code gates after PySide6 import, pytest, MainWindow smoke and compileall in the Windows desktop build workflow.
- Synchronized VERSION, README, CHANGELOG and Inno Setup AppVersion.

## Validation
- Full suite: 370 passed, 3 skipped, 96 subtests (Python 3.13.5).
- GUI/Workflow target: 14 passed, 3 skipped.
- compileall: passed.
- PySide6 install failed because package-index DNS was unavailable; the three skipped tests require PySide6.
- Windows CI, EXE, Installer, physical audio, live IPTV, real Piper/Whisper/Gemini and A/V sync were not executed.

The source patch is patches/v0.55.47-gui-ci.patch. The full source ZIP remains in the ChatGPT Library; the complete src/ and tests/ trees are not yet mirrored as individual GitHub files.
