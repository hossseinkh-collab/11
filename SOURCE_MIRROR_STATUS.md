# Source Mirror Status

Updated: 2026-12-01

## Confirmed

- GitHub repository: `hossseinkh-collab/11`
- Authenticated GitHub account has push permission.
- Local source archive v0.55.28 was extracted and validated.
- Test suite result from the extracted source: `341 passed, 2 skipped, 79 subtests passed`.
- `compileall` passed.
- A clean ZIP was created and validated: no Python caches/bytecode, ZIP testzip clean.
- Windows QA workflow added, but source-presence guard currently prevents it from pretending tests passed.

## Not yet completed

The full 92-entry archive cannot be transferred into the GitHub repository using the currently exposed GitHub connector operations in this session: file creation/update accepts UTF-8 text content, but there is no binary upload/release-asset operation, and no direct authenticated git push transport is available in the execution container. The archive is ~186 KB; re-encoding and sending the entire application through text API calls is not a viable reliable transfer method here.

Therefore no claim is made that the source code or tests are pushed. The repo currently contains a README source-status correction, development snapshot, and Windows CI workflow.

## To finish source synchronization

A Git-capable authenticated environment (local git with GitHub credentials or a GitHub Codespace) is required to push the complete extracted tree. Once it is mirrored, the workflow will run PySide6 smoke, full tests, compileall and Windows build smoke. Follow-up should verify the actual Actions run and Installer QA.

## Clean archive metadata

- Version: v0.55.28
- Archive SHA-256: `ad330ffd7bca03f8ca619a2d39edbdda79328e1cd3e13aeb584f96d25ca86c73`
- 92 ZIP entries
- ZIP integrity: OK
- cache/bytecode: none
