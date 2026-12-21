# Source mirror status

- Repository default branch: `main`.
- The full source tree currently represented by the repository remains the older v0.55.41 snapshot.
- Commit 29b015939c07c29d5bcfcd9e4b3274364535b782 adds the verified v0.55.96 incremental patch at `patches/v0.55.96-stale-capture-session-guard.patch`.
- The patch was developed and tested against the locally available v0.55.95 source archive. It must be applied to that matching source snapshot, not blindly to the v0.55.41 baseline.
- Full-source synchronization from v0.55.95/0.55.97 is still pending; no claim is made that every application file has been pushed.
- Local test evidence: 478 passed, 3 skipped, 139 subtests passed; compileall passed. PySide6 GUI, Windows installer, and real IPTV playback remain unverified here.
