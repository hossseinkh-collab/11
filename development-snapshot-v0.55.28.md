# Development Snapshot v0.55.28

- Base source archive: v0.55.27
- Change: exception-safe PCM controller bridge detachment.
- If controller detach raises, the coordinator still restores the original controller sink and session-reset callback and clears coordinator/adapter references.
- Detachment failure is recorded as `DetachError: ...` in PCM output telemetry instead of interrupting shutdown.
- Regression test covers thrown detach hook, restored callbacks/sink and cleared references.
- Validation: 341 passed, 2 skipped, 79 subtests passed; compileall successful.
- Skips: PySide6 unavailable in this environment, so two real GUI tests skipped.
- Windows build, installer, hardware audio, providers and live-stream A/V sync not validated.
- ZIP: 85 files; testzip clean; no pycache/pyc.
- SHA-256: 1425d54068fd56a635a84567347a007bb5bda8c01f2e7a7f5ec7521482ac5335
