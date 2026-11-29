# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.35**
- Package: `live_dubbing_app_v0_55_35.zip` (80 files; ZIP integrity verified)
- SHA-256: `5f5a59b24925e4a7f568927f54af84aa631800c8c064f65d1eafddd5bd9e3a22`
- Tests: **350 passed, 2 skipped, 89 subtests**
- `compileall`: passed
- Change: Opt-in PCM/video clock mode now auto-starts packet timestamp monitor before dubbing capture; monitor failure falls back to source-PTS scheduling.

## Progress estimate: 49%
Milestone-weighted estimate (not code coverage):
| Area | Complete |
|---|---:|
| IPTV catalog & playback foundation | 75% |
| Dubbing pipeline | 65% |
| Timeline / mixer / PCM | 47% |
| Unified Qt audio/video | 12% |
| Recovery, UI & settings | 50% |
| Windows packaging & QA | 20% |

## v0.55.35
The opt-in sync mode now starts FFprobe packet timestamp monitoring automatically before controller capture, giving the session clock a chance to calibrate before first synthesized speech. Startup remains resilient if monitoring cannot be opened and falls back to source-PTS timing. These packet-arrival timestamps are not renderer presentation timestamps, so end-to-end synchronization is not verified.

## Validation limits
PySide6 unavailable locally, so 2 GUI tests skip. No verified Windows build/installer, real device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
Repository currently holds release metadata, not the full application source. Complete source upload remains pending.

Use only lawful streams; no DRM, authentication, or geoblock bypass
