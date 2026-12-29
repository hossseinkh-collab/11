$ErrorActionPreference = 'Stop'
$nl = [Environment]::NewLine
$utf8 = [System.Text.UTF8Encoding]::new($false)
function W($p,$s) { [IO.File]::WriteAllText($p,$s,$utf8) }

$tp='src/ui/telemetry.py'; $t=[IO.File]::ReadAllText($tp)
if (-not $t.Contains('def format_playback_clock(')) {
$t += @'

def format_playback_clock(snapshot):
    """Format software clock estimates without implying physical A/V sync."""
    if snapshot is None:
        return "Playback clock: unavailable · Qt media timeline / software PCM estimate"
    try:
        values = (getattr(snapshot, "video_position_seconds"),
                  getattr(snapshot, "audio_consumed_seconds"),
                  getattr(snapshot, "audio_queue_seconds"),
                  getattr(snapshot, "consumed_skew_seconds"),
                  getattr(snapshot, "queued_edge_skew_seconds"))
        import math
        if any(isinstance(v, bool) for v in values):
            raise ValueError("boolean playback clock metric")
        values = tuple(float(v) for v in values)
        if not all(math.isfinite(v) for v in values) or any(v < 0 for v in values[:3]):
            raise ValueError("invalid playback clock metric")
        video, consumed, queue, consumed_skew, edge_skew = values
        return (f"Playback clock · Qt media {video:.2f}s · PCM consumed {consumed:.2f}s · "
                f"queue est. {queue * 1000:.0f}ms · consumed Δ {consumed_skew * 1000:+.0f}ms · "
                f"queued-edge Δ {edge_skew * 1000:+.0f}ms · software estimate only (not DAC/display sync)")
    except (AttributeError, TypeError, ValueError, OverflowError):
        return "Playback clock: metrics unavailable · software estimate only (not DAC/display sync)"
'@
}
W $tp $t

$wp='src/ui/main_window.py'; $w=[IO.File]::ReadAllText($wp)
if (-not $w.Contains('format_playback_clock')) {
  $w=$w.Replace('pipeline_health_state, format_av_arrival_skew)', 'pipeline_health_state, format_av_arrival_skew, format_playback_clock)')
}
if (-not $w.Contains('self.playback_clock_telemetry = QLabel')) {
  $a='        self.pcm_telemetry = QLabel("PCM output: disabled")'
  $b=@'
        self.playback_clock_telemetry = QLabel("Playback clock: unavailable · software estimate only")
        self.playback_clock_telemetry.setTextInteractionFlags(Qt.TextInteractionFlag.TextSelectableByMouse)
        layout.addWidget(self.playback_clock_telemetry)
'@
  if (-not $w.Contains($a)) { throw 'MainWindow PCM label anchor missing' }
  $w=$w.Replace($a,$b+$nl+$a)
}
if (-not $w.Contains('self.playback_clock_telemetry.setText(')) {
  $a='        self.av_sync_telemetry.setText(format_av_arrival_skew(snapshot.arrival_skew))'
  if (-not $w.Contains($a)) { throw 'MainWindow A/V refresh anchor missing' }
  $w=$w.Replace($a,$a+$nl+'        self.playback_clock_telemetry.setText(format_playback_clock(snapshot.playback_clock))')
}
W $wp $w

$sp='src/ui/smoke.py'; $s=[IO.File]::ReadAllText($sp)
$s=$s.Replace('"pcm_output_checkbox", "pcm_telemetry", "pcm_recover_btn"', '"pcm_output_checkbox", "pcm_telemetry", "playback_clock_telemetry", "pcm_recover_btn"')
$s=$s.Replace('("pipeline_telemetry", "pipeline_hint", "pcm_telemetry")','("pipeline_telemetry", "pipeline_hint", "pcm_telemetry", "playback_clock_telemetry")')
W $sp $s

$testPath='tests/test_ui_telemetry.py'; $test=[IO.File]::ReadAllText($testPath)
if (-not $test.Contains('test_playback_clock_formats_software_estimates')) {
  $test=$test.Replace('pipeline_health_state)', 'pipeline_health_state, format_playback_clock)')
  $test += @'

class PlaybackClockTelemetryTests(unittest.TestCase):
    def test_playback_clock_formats_software_estimates(self):
        from types import SimpleNamespace
        snap = SimpleNamespace(video_position_seconds=12.0, audio_consumed_seconds=11.8,
            audio_queue_seconds=.2, consumed_skew_seconds=-.2, queued_edge_skew_seconds=0.0)
        text = format_playback_clock(snap)
        self.assertIn("Qt media 12.00s", text)
        self.assertIn("queue est. 200ms", text)
        self.assertIn("consumed Δ -200ms", text)
        self.assertIn("software estimate only", text)
        self.assertIn("not DAC/display sync", text)

    def test_playback_clock_handles_missing_and_invalid_metrics(self):
        from types import SimpleNamespace
        self.assertIn("unavailable", format_playback_clock(None))
        bad = SimpleNamespace(video_position_seconds=float("nan"), audio_consumed_seconds=1,
            audio_queue_seconds=0, consumed_skew_seconds=0, queued_edge_skew_seconds=0)
        self.assertIn("metrics unavailable", format_playback_clock(bad))
        bad.video_position_seconds = True
        self.assertIn("metrics unavailable", format_playback_clock(bad))
'@
}
W $testPath $test

$smokeTest='tests/test_ui_smoke_check.py'; $st=[IO.File]::ReadAllText($smokeTest)
$st=$st.Replace('("pipeline_telemetry", "pipeline_hint", "pcm_telemetry")','("pipeline_telemetry", "pipeline_hint", "pcm_telemetry", "playback_clock_telemetry")')
W $smokeTest $st

W 'VERSION' ('0.56.17'+$nl)
$rp='scripts/restore_source_bundle.ps1'; $r=[IO.File]::ReadAllText($rp).Replace('BundleVersion = "0.56.16"','BundleVersion = "0.56.17"')
if (-not $r.Contains('BundleVersion = "0.56.17"')) { throw 'Restorer version anchor missing' }; W $rp $r
$ip='packaging/LiveDubbing.iss'; $i=[IO.File]::ReadAllText($ip).Replace('AppVersion "0.56.16"','AppVersion "0.56.17"')
if (-not $i.Contains('AppVersion "0.56.17"')) { throw 'Installer version anchor missing' }; W $ip $i

$readme=[IO.File]::ReadAllText('README.md').Replace('**Version: 0.56.16**','**Version: 0.56.17**')
$readme=$readme.Replace('### Validation snapshot (v0.56.16)','### Validation snapshot (v0.56.17)')
$readme=$readme.Replace('### Validation snapshot (v0.56.17)', '### Validation snapshot (v0.56.17)'+$nl+'- Display Qt media position, PCM consumed time, estimated queue and both clock skews in a separate UI diagnostic line.'+$nl+'- Invalid samples are reported safely; the label explicitly says software estimate only, not DAC/display synchronization.')
W 'README.md' $readme
$ch=[IO.File]::ReadAllText('CHANGELOG.md')
if (-not $ch.StartsWith('### v0.56.17')) {
  $entry='### v0.56.17'+$nl+'- Add a dedicated UI line for Qt media position, PCM consumed time, estimated queue and consumed/queued-edge skew.'+$nl+'- Sanitize malformed clock samples and label the comparison as a software estimate, not physical A/V synchronization.'+$nl+'- Extend GUI smoke checks and formatter regression tests; no playback scheduling behavior changes.'+$nl+$nl
  W 'CHANGELOG.md' ($entry+$ch)
}
$wfTest=@'
from pathlib import Path


def test_v05617_ui_patch_runs_before_source_export():
    workflow = Path(".github/workflows/windows-ci.yml").read_text(encoding="utf-8")
    assert workflow.index("Apply v0.56.17 playback clock UI diagnostics") < workflow.index("Export reconstructed source for review")
    assert "apply_v05617_playback_clock_ui.ps1" in workflow
    assert Path("scripts/apply_v05617_playback_clock_ui.ps1").is_file()


def test_v05617_ui_clock_label_is_explicitly_software_estimate():
    source = Path("src/ui/telemetry.py").read_text(encoding="utf-8")
    assert "software estimate only (not DAC/display sync)" in source
    window = Path("src/ui/main_window.py").read_text(encoding="utf-8")
    assert "playback_clock_telemetry" in window
'@
W 'tests/test_v05617_workflow_patch.py' $wfTest
"Applied v0.56.17 playback clock UI diagnostics." >> $env:GITHUB_STEP_SUMMARY
