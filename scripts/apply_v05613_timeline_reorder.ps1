$ErrorActionPreference = 'Stop'
$nl = [Environment]::NewLine
$lf = [string][char]10
$crlf = [string][char]13 + [char]10
$utf8 = [System.Text.UTF8Encoding]::new($false)
$timelinePath = Join-Path $PWD 'src/playback/timeline.py'
$timeline = [System.IO.File]::ReadAllText($timelinePath).Replace($crlf, $lf)
$old = @'
    def __init__(self, *, smoothing: float = 0.08, max_drift_ppm: float = 1500,
                 discontinuity_seconds: float = 3.0):
        if not 0 < smoothing <= 1 or not math.isfinite(smoothing):
            raise TimelineError("smoothing must be finite in (0, 1]")
        if not math.isfinite(max_drift_ppm) or max_drift_ppm <= 0:
            raise TimelineError("max drift ppm must be positive and finite")
        if not math.isfinite(discontinuity_seconds) or discontinuity_seconds <= 0:
            raise TimelineError("discontinuity threshold must be positive and finite")
        self.smoothing = smoothing
        self.max_drift_ppm = max_drift_ppm
        self.discontinuity_seconds = discontinuity_seconds
'@
$new = @'
    def __init__(self, *, smoothing: float = 0.08, max_drift_ppm: float = 1500,
                 discontinuity_seconds: float = 3.0,
                 reorder_tolerance_seconds: float = 0.5):
        if not 0 < smoothing <= 1 or not math.isfinite(smoothing):
            raise TimelineError("smoothing must be finite in (0, 1]")
        if not math.isfinite(max_drift_ppm) or max_drift_ppm <= 0:
            raise TimelineError("max drift ppm must be positive and finite")
        if not math.isfinite(discontinuity_seconds) or discontinuity_seconds <= 0:
            raise TimelineError("discontinuity threshold must be positive and finite")
        if (isinstance(reorder_tolerance_seconds, bool) or
                not isinstance(reorder_tolerance_seconds, (int, float)) or
                not math.isfinite(reorder_tolerance_seconds) or reorder_tolerance_seconds < 0):
            raise TimelineError("reorder tolerance must be finite and non-negative")
        self.smoothing = smoothing
        self.max_drift_ppm = max_drift_ppm
        self.discontinuity_seconds = discontinuity_seconds
        self.reorder_tolerance_seconds = float(reorder_tolerance_seconds)
'@
$old = $old.Replace($crlf, $lf)
$new = $new.Replace($crlf, $lf)
if (-not $timeline.Contains($old)) { throw 'SourceTimeline constructor anchor not found.' }
$timeline = $timeline.Replace($old, $new)
$old = '    def observe(self, source_pts: float, monotonic_time: float) -> bool:' + $lf + '        """Record an observation. Returns False if a discontinuity reset occurred."""'
$new = '    def observe(self, source_pts: float, monotonic_time: float) -> bool:' + $lf + '        """Record an observation.' + $lf + $lf + '        Small duplicate/backward PTS samples are ignored as packet reordering;' + $lf + '        a larger backward jump or material clock discontinuity starts a new' + $lf + '        calibration epoch. False means either an ignored sample or a re-anchor.' + $lf + '        """'
if (-not $timeline.Contains($old)) { throw 'SourceTimeline observe docstring anchor not found.' }
$timeline = $timeline.Replace($old, $new)
$old = '            ds = source_pts - self._last_source' + $lf + '            dc = monotonic_time - self._last_clock' + $lf + '            if ds <= 0 or dc <= 0 or abs(ds - dc) > self.discontinuity_seconds:'
$new = '            ds = source_pts - self._last_source' + $lf + '            dc = monotonic_time - self._last_clock' + $lf + '            # FFprobe packet order can contain duplicate or slightly regressing' + $lf + '            # presentation timestamps (e.g. reordered frames). Do not throw' + $lf + '            # away a healthy clock calibration for one such packet. Keep the' + $lf + '            # last accepted sample so the next forward PTS can resume normally.' + $lf + '            if dc > 0 and ds <= 0 and ds >= -self.reorder_tolerance_seconds:' + $lf + '                return False' + $lf + '            if ds <= -self.reorder_tolerance_seconds or dc <= 0 or abs(ds - dc) > self.discontinuity_seconds:'
if (-not $timeline.Contains($old)) { throw 'SourceTimeline observe condition anchor not found.' }
$timeline = $timeline.Replace($old, $new)
[System.IO.File]::WriteAllText($timelinePath, $timeline, $utf8)
$timelineTestLines = @(
'from src.playback.timeline import SourceTimeline, TimelineError',
'',
'',
'def test_small_backward_or_duplicate_packet_pts_is_ignored_without_reanchoring():',
'    timeline = SourceTimeline(reorder_tolerance_seconds=0.5)',
'    assert timeline.observe(10.0, 100.0) is True',
'    assert timeline.observe(11.0, 101.0) is True',
'    before = timeline.snapshot()',
'    assert timeline.observe(10.8, 101.1) is False  # reordered B-frame packet',
'    assert timeline.observe(11.0, 101.2) is False  # duplicate packet PTS',
'    after = timeline.snapshot()',
'    assert after.observations == before.observations',
'    assert after.source_anchor == before.source_anchor',
'    assert after.clock_anchor == before.clock_anchor',
'    assert timeline.observe(12.0, 102.0) is True',
'    assert abs(timeline.to_monotonic(13.0) - 103.0) < 0.01',
'',
'',
'def test_backward_pts_beyond_reorder_tolerance_starts_new_epoch():',
'    timeline = SourceTimeline(reorder_tolerance_seconds=0.5)',
'    timeline.observe(20.0, 50.0)',
'    timeline.observe(21.0, 51.0)',
'    assert timeline.observe(10.0, 52.0) is False',
'    assert timeline.snapshot().observations == 1',
'    assert timeline.to_monotonic(11.0) == 53.0',
'',
'',
'def test_reorder_tolerance_rejects_invalid_values():',
'    for value in (True, "0.5", float("nan"), float("inf"), -0.01):',
'        try:',
'            SourceTimeline(reorder_tolerance_seconds=value)',
'        except TimelineError:',
'            continue',
'        raise AssertionError(f"invalid tolerance accepted: {value!r}")'
)
[System.IO.File]::WriteAllText((Join-Path $PWD 'tests/test_v05613_timeline_reorder.py'), [string]::Join($nl, $timelineTestLines) + $nl, $utf8)
$workflowTestLines = @(
'from pathlib import Path',
'',
'',
'def test_v05613_timeline_reorder_step_runs_before_source_export():',
'    workflow = Path(".github/workflows/windows-ci.yml").read_text(encoding="utf-8")',
'    step = workflow.index("Apply v0.56.13 small PTS reorder tolerance")',
'    export = workflow.index("Export reconstructed source for review")',
'    assert step < export',
'    assert "apply_v05613_timeline_reorder.ps1" in workflow',
'    assert Path("scripts/apply_v05613_timeline_reorder.ps1").is_file()'
)
[System.IO.File]::WriteAllText((Join-Path $PWD 'tests/test_v05613_workflow_patch.py'), [string]::Join($nl, $workflowTestLines) + $nl, $utf8)
[System.IO.File]::WriteAllText((Join-Path $PWD 'VERSION'), '0.56.13' + $nl, $utf8)
$restorerPath = Join-Path $PWD 'scripts/restore_source_bundle.ps1'
$restorer = [System.IO.File]::ReadAllText($restorerPath).Replace('[string]$BundleVersion = "0.56.12"', '[string]$BundleVersion = "0.56.13"')
[System.IO.File]::WriteAllText($restorerPath, $restorer, $utf8)
$issPath = Join-Path $PWD 'packaging/LiveDubbing.iss'
$iss = [System.IO.File]::ReadAllText($issPath).Replace('AppVersion "0.56.12"', 'AppVersion "0.56.13"')
[System.IO.File]::WriteAllText($issPath, $iss, $utf8)
$readmePath = Join-Path $PWD 'README.md'
$readme = [System.IO.File]::ReadAllText($readmePath)
$readme = $readme.Replace('**Version: 0.56.12**', '**Version: 0.56.13**')
$readme = $readme.Replace('### Validation snapshot (v0.56.12)', '### Validation snapshot (v0.56.13)')
$readme = $readme.Replace('### Validation snapshot (v0.56.13)' + $nl, '### Validation snapshot (v0.56.13)' + $nl + '- SourceTimeline ignores duplicate or small backward packet PTS values within a configurable 0.5-second reorder tolerance instead of resetting a healthy clock calibration.' + $nl + '- Larger backward PTS jumps still start a new calibration epoch; invalid tolerance values are rejected.' + $nl + '- This improves packet-clock robustness only; it is not renderer/device presentation synchronization.' + $nl)
if (-not $readme.StartsWith('**Version: 0.56.13**')) { throw 'README version did not synchronize.' }
[System.IO.File]::WriteAllText($readmePath, $readme, $utf8)
$changelogPath = Join-Path $PWD 'CHANGELOG.md'
$changelog = [System.IO.File]::ReadAllText($changelogPath)
if (-not $changelog.StartsWith('### v0.56.13')) {
    $entry = '### v0.56.13' + $nl + '- Ignore duplicate and small backward packet PTS observations within a configurable reorder tolerance, preserving the existing clock calibration.' + $nl + '- Continue to re-anchor on larger backward discontinuities; add regression tests for reorder, duplicate, reset, and invalid tolerance cases.' + $nl + $nl
    [System.IO.File]::WriteAllText($changelogPath, $entry + $changelog, $utf8)
}
