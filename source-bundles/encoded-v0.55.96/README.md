# Encoded LiveDubbing v0.55.96 source bundle

This directory contains the complete source bundle as 26 UTF-8 Base64 text shards.
The shards are ordered lexicographically: part00.b64 through part25.b64.

Reconstructed archive:
- Name: LiveDubbing-source-v0.55.96.zip
- Size: 232,308 bytes
- SHA-256: f5eace0500b2304459ac91833f1019055980e48964b2b760f08321af65496464

The Windows QA workflow concatenates the text shards, decodes Base64, verifies
the SHA-256, extracts the archive, and only then runs source checks and tests.
The shard files are transport text, not executable source code themselves.
