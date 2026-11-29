# Live Dubbing

Windows desktop application prototype for lawful internet-TV playback and Persian live dubbing.

## Latest release snapshot
- Version: **v0.55.27**
- ZIP: [download](sandbox:/mnt/data/live_dubbing_app_v0_55_27.zip) (stored in Library; complete source upload to GitHub remains pending)
- SHA-256: `11382a3d09aa270776d639e687dc81aa1b071840ed1f7069808f66482375a695`
- Tests: **334 passed, 2 skipped, 79 subtests**
- `compileall`: passed; ZIP integrity: passed (80 files)
- Latest fix: capture PCM adapter carries its session generation and bridge atomically rejects stale callbacks crossing reconnect/reset.

## Progress estimate: 49%
Milestone-weighted estimate, not code coverage:
| Area | Complete |
|---|---:|
| IPTV catalog & playback foundation | 75% |
| Dubbing pipeline | 65% |
| Timeline / mixer / PCM | 46% |
| Unified Qt audio/video | 12% |
| Recovery, UI & settings | 50% |
| Windows packaging & QA | 20% |

## v0.55.27
Capture PCM adapter now passes the session generation it converted against; the bridge atomically rejects old-generation PCM if reconnect/reset occurs between resampling and FIFO submission. Regression test reproduces reset in the conversion-to-submit race. Validation: 334 passed, 2 skipped, 79 subtests; compileall passed; ZIP integrity verified (80 files). SHA-256: `11382a3d09aa270776d639e687dc81aa1b071840ed1f7069808f66482375a695`.

## v0.55.26
Final controller Stop clears the PCM FIFO, dub queue and mixer state after capture shutdown; this prevents queued audio continuing after Stop.

## v0.55.25
Reconnect triggers a PCM coordinator session reset to clear stale source audio and dub; capture adapter starts a new resampling epoch.

## v0.55.24
Unexpected ingest processing-worker errors now stop the capture source and classify the session as `processing_error`; controller recovery status includes diagnostic detail. Regression test verifies cleanup and classification.

## v0.55.19
Capture stop reports confirmed child exit; if terminate/kill time out, the live process handle is retained and a new capture is refused to prevent overlapping channel decoders. Regression tests simulate a stubborn child.

## v0.55.17
Post-sink generation checks reject stale completion after a session reset, preventing old-channel playback results from affecting fresh played/context state.

## v0.55.16
Session reset waits only a bounded cancellation grace period; generation checks prevent results from cancellation-suppressing provider wrappers reaching playback. Regression tests verify old-channel TTS is discarded.

## v0.55.15
PCM FIFO diagnostics reset at stream/session boundaries, so new channels do not inherit stale underrun/drop counts.

## v0.55.14
Added live PCM diagnostics in the UI: buffered duration, FIFO drops and underrun frames. Coordinator stats include output sample rate.

## v0.55.13
Added an opt-in experimental unified PCM audio checkbox in the main window. It is disabled when embedded Qt video is unavailable and locked while a session is active. When selected, it lazily injects the coordinator into MediaSession; the video remains muted while PCM owns audio. GUI/device behavior is unverified.

## v0.55.12
MediaSession accepts an optional PCMPlaybackCoordinator and owns its lifecycle for dubbing: attach/start before capture, rollback if startup fails, and stop/detach only after capture shutdown succeeds. Capture channel count is derived from the selected FFprobe audio track. Muted video is retained while PCM owns audio. This integration is opt-in and not hardware-verified.

## v0.55.11
Added an opt-in PCMPlaybackCoordinator assembling timestamped mixer, bounded FIFO, Qt output adapter, capture callback and dub sink, with start rollback, reset and stop/detach lifecycle. Original player audio must be muted when PCM path owns audio.

## Validation limits
PySide6 unavailable locally, so 2 GUI tests skip. No verified Windows build/installer, actual device playback, live IPTV, or real Whisper/Piper/Gemini test is claimed.

## GitHub source status
This repository still contains release metadata, not the complete application source. The archive is stored in ChatGPT Library; full source transfer to GitHub remains outstanding.

Use only lawful streams; no DRM, authentication, or geoblock bypass.


## Live Dubbing source snapshot v0.55.22

- Regression fix: capture-reader exceptions are classified as `capture_error`, not clean EOF when an adapter's exit-code metadata is misleading.
- Local validation: 330 passed, 2 skipped, 79 subtests; `compileall` passed.
- ZIP: 92 files; SHA-256 `f7f555ea0e2bc834fb78dbdcdd9a6ad2315195d0d73b2e610def656308e15295`.
- Windows, live IPTV, actual audio device, and real ASR/translation/TTS provider validation remain unverified in this environment.


## Live Dubbing v0.55.23

- Capture-read exceptions are surfaced by the reconnect controller as a dedicated cause with the error detail.
- Local tests: 331 passed, 2 skipped, 79 subtests; compileall passed.
- Archive: 93 files; SHA-256 `aeb9313cdfc1f763da31e8baffb240074d7f943669fd48a244e6dd13d02297eb`.
- Windows/device/live stream/provider validation remains outstanding.


## Live Dubbing v0.55.24

- Ingest processing-worker failures now stop the capture source, mark `processing_error`, and trigger controller recovery.
- Regression test validates capture shutdown and error classification.
- Local tests: 332 passed, 2 skipped, 79 subtests; compileall passed.
- ZIP: 80 files; SHA-256 `c6852cfbc6ad0dc36bdd7111f909c6d41adaec1a73c52b33d70e821325d528ea`.
- Windows, actual device/live-stream/provider validation remains outstanding.


## Live Dubbing v0.55.25

- Controller reconnect now notifies the PCM coordinator to clear the original-audio FIFO and mixer history; queued dub is discarded and the capture adapter begins a new resampling epoch.
- The prior reset callback is chained and restored on detach.
- Local validation: 333 passed, 2 skipped, 79 subtests; compileall passed.
- ZIP: 80 files; SHA-256 `0279c8a88029522bad268b9b96b17c050cfa3146ca7ed92554c676caeaa9fb99`.
- Windows, actual device/live-stream/provider validation remains outstanding.


## Live Dubbing v0.55.26

- On final Stop, controller resets the PCM coordinator after stopping capture; stale buffered audio cannot keep playing.
- Local validation: 333 passed, 2 skipped, 79 subtests; compileall passed.
- ZIP: 80 files; SHA-256 `0181707cfb2813be270865452535aaeadb6a856e7077bfdcd4e90b68cf9e5ccf`.
- Library upload throttled temporarily; archive is available in this chat session's verified file.
- Windows/device/live stream/provider validation remains outstanding.


## Live Dubbing v0.55.27

- Capture PCM adapter submits only with the session generation it converted against; bridge rejects stale generation atomically if reset races between conversion and FIFO write.
- Regression test simulates reset during that exact window.
- Local tests: 334 passed, 2 skipped, 79 subtests; compileall passed.
- ZIP: 80 files; SHA-256 `11382a3d09aa270776d639e687dc81aa1b071840ed1f7069808f66482375a695`.
- Library upload is temporarily throttled; Windows/device/live-stream/provider validation remains outstanding.
