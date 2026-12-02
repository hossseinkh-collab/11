# Source Mirror Status

Updated: 2026-12-02

## Confirmed

- GitHub repository: `hossseinkh-collab/11`.
- Authenticated primary account has push permission; this update is being committed to `main`.
- Latest locally verified source package: v0.55.33.
- Full suite on a clean extraction: **348 passed, 2 skipped, 91 subtests passed**; `compileall` passed.
- Clean ZIP: 81 files, 181,548 bytes; ZIP integrity clean; no cache/bytecode.
- ZIP SHA-256: `186d5ad5ac49354980c8bb6cd55687bb98d93231547d10601ecd77961acc585c`.
- v0.55.33 source/test diff is committed as `patches/v0.55.33.patch`; patch SHA-256: `05645f504c7532593ed1704e441ed97b7d6a51c8934ea0e593442413796693e0`.
- README, CHANGELOG, VERSION, installer version and release notes are synchronized to v0.55.33.
- Latest Actions run #21 (2026-12-01) finished with conclusion success, but the source-presence guard skipped dependency installation, GUI smoke, pytest, compileall and Windows build smoke.

## Not yet completed

The full `src/` and `tests/` source trees are still not mirrored in this repository. The committed patch is a reviewable source diff, not an integrated full source tree. The binary ZIP is archived in the project Library/development conversation, not uploaded as a public GitHub release asset. Windows executable and installer QA remain unverified.

## Next step

Synchronize the complete extracted source tree into this repository through an authenticated Git-capable environment, then rerun Actions and confirm the PySide6 GUI smoke, full tests, compileall and Windows build/installer lifecycle actually execute rather than skip.
