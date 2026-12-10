## v0.55.48 — fail-fast Windows build and source preflight

- The Windows build script checks native exit codes after installing PyInstaller dependencies and running PyInstaller, then requires a non-empty `dist/LiveDubbing/LiveDubbing.exe` before reporting success.
- Standardized the release workflow filename to `.github/workflows/windows-ci.yml`, matching the GitHub repository, and enabled pull-request runs.
- The workflow preflights critical application, GUI, test, build and installer files before installing dependencies. Regression tests cover the build failure gates, artifact check and source preflight.
- Local validation on a clean ZIP extraction: **373 passed, 3 skipped, 96 subtests**; `compileall` passed. Three skips are PySide6 runtime tests because package-index DNS prevented installation.
- ZIP: 82 files, integrity passed, no cache/bytecode; SHA-256: 61ec6ba7bc50c7a494653b1dc6b2886a1c070a7e067f93be7574a203c3a06592. No Windows runner or installer execution is claimed locally.

## v0.55.47 — exercise real MainWindow visibility in PySide6 tests

- Added a PySide6 runtime regression test that shows the actual MainWindow, processes Qt events, verifies visibility and runs the shared smoke contract before confirming clean shutdown.
- Windows QA explicitly checks native command exit codes after the PySide6 import, full pytest suite, MainWindow smoke and compileall, preventing a failed command from being masked by a later successful command in the same PowerShell step.
- Updated VERSION, README validation snapshot and Inno Setup AppVersion together.
- Local validation: 370 passed, 3 skipped, 96 subtests; targeted GUI/Workflow tests 14 passed, 3 skipped; compileall passed. PySide6 install failed due package-index DNS; Windows CI/build/installer were not run locally.

## Development snapshot v0.55.41 (2026-12-05)
- Timestamped dub PCM buffering now has a total queued-frame cap (default 120 seconds at the configured sample rate) in addition to the chunk-count cap. Single segments above the frame budget are rejected before unpacking.
- Oldest-PTS chunks are evicted until both limits are satisfied. Partial rendering trims consumed prefixes immediately and releases their frame budget. The realtime timed mixer exposes the same configuration and queued-frame diagnostic.
- Added regression tests for frame-budget eviction, oversized-segment rejection, partial-render trimming, validation and clearing.
- Local clean ZIP: 81 files, integrity passed; SHA-256: 105f20385a06aec3e672270a6680bbb0cc2afb60009f6248d936c627db7bbb0d.
- Validation: 364 passed, 2 skipped, 96 subtests; compileall passed. The two skips are PySide6 smoke tests because PySide6 is unavailable in the local environment.
- No Windows build, physical audio-device, live IPTV, real-provider, or end-to-end A/V-sync test is claimed. Full src/ and tests/ mirror is still incomplete in this GitHub repository.

## Development snapshot v0.55.33 (2026-12-02)
- Tightened `CapturePCMAdapter` source-channel validation: only actual integer values 1 (mono) and 2 (stereo) are accepted; bool, float, string, zero and unsupported channel counts are rejected.
- Added regression coverage for invalid channel-count types.
- Validation on a cleanly extracted package: 348 passed, 2 skipped, 91 subtests; compileall passed.
- Clean ZIP: 81 files, 181,548 bytes; no caches/bytecode; ZIP integrity passed. SHA-256: 186d5ad5ac49354980c8bb6cd55687bb98d93231547d10601ecd77961acc585c.
- Patch SHA-256: 05645f504c7532593ed1704e441ed97b7d6a51c8934ea0e593442413796693e0.
- No Windows build, real Qt device, live IPTV, real provider, or A/V-sync test is claimed.

## Development snapshot v0.55.32 (2026-12-01)
- Added an atomic, lock-consistent PCM FIFO statistics snapshot for dropped, underrun and buffered-frame counters, avoiding mixed-time telemetry during concurrent audio callbacks.
- Validation: 347 passed, 2 skipped, 84 subtests; compileall passed. Qt-dependent tests remain skipped in the local environment.

## Development snapshot v0.55.31 (2026-12-01)
- Capture PCM adapter separates small timestamp jitter from material source-PTS discontinuities. At the configurable 0.5 s default threshold, it starts a bridge session and clears stale FIFO + queued dub audio, preventing old-timeline PCM leaking after seek/reconnect-sized gaps.
- Added validation for reset threshold and regressions covering session reset, old queue clearing, and jitter behavior.
- Validation: 346 passed, 2 skipped, 84 subtests; compileall passed. Clean archive: 81 files, 180,899 bytes; SHA-256 87594f8fccbd564e3746effdbcdf203a29abe26101f9fb85ad9f9c17845ff3dc.
- No Windows build, physical Qt device, live IPTV, real provider, or A/V sync test claimed. Full source mirror remains incomplete.

## Development snapshot v0.55.30 (2026-12-01)
- Corrected live UI telemetry wiring so capture-clock drift, sample/observation count, and timeline discontinuity/re-anchor count are passed from the active controller into the telemetry formatter. Added sample count display.
- Focused validation: 69 passed, 24 subtests. Full suite: 344 passed, 2 skipped, 79 subtests. compileall passed. Skips are Qt-dependent due to PySide6 unavailable.
- Archive integrity: 81 files, 180,089 bytes; no cache files. SHA-256: 5b45c0460376f6ad01dc14519aecbc22f4a38542452486b208d06d59a476350c.
- No Windows build, real audio device, live IPTV, real provider, or A/V synchronization validation is claimed. Full source mirror remains incomplete.

## Development snapshot v0.55.28 (2026-12-01)
- Exception-safe PCM controller detach: restores controller sink/session callback and clears coordinator refs even when detach raises; failure is surfaced as DetachError telemetry.
- Local validation: 341 passed, 2 skipped, 79 subtests; compileall passed. Full source package locally validated; GUI skips because PySide6 unavailable.
- GitHub repository source mirror remains incomplete; Windows workflow is source-gated and will not report absent source as tested.
- Clean archive SHA-256: ad330ffd7bca03f8ca619a2d39edbdda79328e1cd3e13aeb584f96d25ca86c73.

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
