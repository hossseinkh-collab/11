# Changelog

## v0.52.14
- WAV mixer validates PCM payload length against declared frame count; malformed/truncated WAVs raise consistent MixError instead of leaking low-level unpack exceptions.
- Tests: 178 passed, 2 skipped, 29 subtests; compileall passed.
- Archive verified; complete source transfer is pending.

## v0.52.13
- Qt Multimedia startup rejects media sources containing neither audio nor video before replacing current playback.
- Candidate selection reuses its probe result, preventing duplicate FFprobe work and honoring probe timeout.
- Local validation: 176 passed, 2 skipped; compileall passed. Qt backend tests are mocked; live Qt/Windows runtime remains unverified.
