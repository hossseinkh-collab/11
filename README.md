# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.5**
- Archive: [full source ZIP](https://github.com/hossseinkh-collab/11/releases) (release link placeholder; archive remains in ChatGPT Library until binary GitHub upload is implemented)
- SHA-256: `008cd79f4623ec7e86f974570764a268166a56b9ef520465c21929ddc63aedba`
- Tests: **292 passed, 2 skipped, 76 subtests passed**
- `compileall`: passed; ZIP integrity: passed (76 files; no cache artifacts)

## Progress estimate: 48%
Milestone-weighted estimate, not code coverage:
| Area | Complete |
|---|---:|
| IPTV catalog & playback foundation | 75% |
| Dubbing pipeline | 65% |
| Timeline / mixer / PCM | 40% |
| Unified Qt audio/video | 10% |
| Recovery, UI & settings | 50% |
| Windows packaging & QA | 20% |

## v0.55.5
Added optional Qt `QAudioSink` output bridge using a `QIODevice` adapter to pull PCM16 from the bounded FIFO. It validates FIFO format and output-device format. This bridge is output-only: it does **not** yet integrate original stream capture, timed mixing, or the A/V clock.

## Known validation limits
PySide6 unavailable in this local environment (DNS/network limitation), so 2 GUI tests skip. No verified Windows build/installer, real audio-device run, live IPTV stream, or real Whisper/Piper/Gemini API test is claimed.

## GitHub source status
Repository contains release metadata, not the full application source. The complete v0.55.5 archive is stored in ChatGPT Library. Binary/source upload to GitHub remains an unresolved step.

Use only lawful streams; no DRM, authentication, or geoblock bypass.
