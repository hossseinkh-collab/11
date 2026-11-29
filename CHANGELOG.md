## v0.55.1
- Added a configurable 15-second default capture inactivity watchdog. If no PCM chunks arrive, it stops the stalled decoder and classifies the end as `capture_stall` for bounded reconnect recovery. Continuous near-silence remains valid data.
- Serialized capture shutdown across watchdog/reader/user Stop races; exposed idle/stalled diagnostics and GUI telemetry.
- Validation: 287 passed, 2 skipped, 76 subtests; compileall passed. PySide6 install blocked by DNS/network; Windows GUI/build/installer and live/provider tests remain unverified.

## v0.52.17
- Added a frozen-app `--smoke-test` mode that constructs the main window, shows it, validates essential telemetry/channel/stream widgets and startup controls, then confirms clean close.
- Windows build workflow now executes the produced `LiveDubbing.exe --smoke-test` and fails before artifact upload if the GUI smoke process returns non-zero.
- Reused the same smoke entry point in the conditional PySide6 unit test. This validates packaged GUI startup/close on the Windows runner but does not test stream decoding or live dubbing.
- Tests: 181 passed, 3 skipped, 29 subtests; compileall passed. PySide6 unavailable locally.

## v0.52.16
- Playback result telemetry reports target monotonic time and source-target lateness separately from actual launch slip; prior `late_by` semantics remain unchanged.
- Regression coverage confirms retained stale speech exposes significant target lateness while ASAP launch slip remains small.
- Tests: 181 passed, 2 skipped, 29 subtests; compileall passed. ZIP verified, 68 files, no cache.

## v0.52.15
- Arrival-skew monitor ignores duplicate and out-of-order monotonic timestamps per stream; reset clears guards.
- Regression tests cover ordering rejection and reset behavior. 180 passed, 2 skipped, 29 subtests; compileall passed.
- Qt/Windows and live media runtime are not locally verified.

# Changelog

## v0.52.14
- WAV mixer validates PCM payload length against declared frame count; malformed/truncated WAVs raise consistent MixError instead of leaking low-level unpack exceptions.
- Tests: 178 passed, 2 skipped, 29 subtests; compileall passed.
- Archive verified; complete source transfer is pending.

## v0.52.13
- Qt Multimedia startup rejects media sources containing neither audio nor video before replacing current playback.
- Candidate selection reuses its probe result, preventing duplicate FFprobe work and honoring probe timeout.
- Local validation: 176 passed, 2 skipped; compileall passed. Qt backend tests are mocked; live Qt/Windows runtime remains unverified.
