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
