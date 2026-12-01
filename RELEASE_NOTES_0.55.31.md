# Live Dubbing v0.55.31

## Change
The capture PCM adapter now separates minor timestamp jitter (resampler phase reset only) from large source-PTS jumps. At the default 0.5-second threshold (configurable), it starts a new bridge session and clears stale FIFO frames and queued dub audio. This prevents old-timeline audio from leaking across seek/reconnect-sized discontinuities.

## Validation
- Full suite: 346 passed, 2 skipped, 84 subtests passed.
- compileall: passed.
- Clean ZIP: 81 files, 180,899 bytes, ZIP integrity clean, no caches.
- SHA-256: 87594f8fccbd564e3746effdbcdf203a29abe26101f9fb85ad9f9c17845ff3dc.
- No Qt device, Windows, live IPTV, provider, or A/V sync test is claimed.
