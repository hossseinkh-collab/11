# Development snapshot v0.55.26

This snapshot is based on the newest complete application-source ZIP currently available in the project Library, v0.55.25, plus the changes below. The repository's README currently advertises v0.55.38, but that complete source archive is not available to this run; therefore this is a reproducible source snapshot, not a claim to supersede the missing v0.55.38 source.

## Changes in v0.55.26
- Windows packaging workflow installs FFmpeg, pytest, and PySide6, explicitly verifies the Qt dependency, runs the full test suite with Qt offscreen, and runs compileall before freezing.
- Fixed the startup-retry test fixture: the recovered mock source supplies enough silence for VAD finalization, then stays open until explicit Stop. This removes a race where EOF legitimately triggered another reconnect.

## Validation
- 334 passed, 2 skipped, 79 subtests passed.
- compileall passed.
- Local PySide6 installation unavailable because package index/network DNS is inaccessible; GUI tests skipped.
- ZIP integrity, 80-file clean archive, no pycache, and secret-pattern scan passed.
- Windows build/installer/GUI smoke, actual CI, live IPTV, Piper, Whisper, Gemini, and A/V sync were not verified.

## Package
- File: live_dubbing_app_v0_55_26.zip
- SHA-256: 954938e8f8e1d6affe3a4363d9694b651b6c59278a45e556b9ea8ecea94710e0
- Archive is stored in the ChatGPT Library; full application source has not been added to this GitHub repository yet.
