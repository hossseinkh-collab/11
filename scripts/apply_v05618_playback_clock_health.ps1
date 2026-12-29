$ErrorActionPreference = 'Stop'
$nl = [Environment]::NewLine
$utf8 = [System.Text.UTF8Encoding]::new($false)
function W($p,$s) { [IO.File]::WriteAllText($p,$s,$utf8) }

$tp='src/ui/telemetry.py'; $t=[IO.File]::ReadAllText($tp)
if (-not $t.Contains('def playback_clock_health(')) {
$t += @'

def playback_clock_health(snapshot, *, warning_seconds=0.25, critical_seconds=0.5):
    """Classify software-clock skew for UI attention; never adjusts playback."""
    import math
    if snapshot is None:
        return "waiting"
    try:
        thresholds = (warning_seconds, critical_seconds)
        if any(isinstance(v, bool) for v in thresholds):
            raise ValueError("boolean clock-health threshold")
        warning, critical = (float(v) for v in thresholds)
        if (not math.isfinite(warning) or not math.isfinite(critical)
                or warning < 0 or critical <= warning):
            raise ValueError("invalid clock-health thresholds")
        skew_values = (getattr(snapshot, "consumed_skew_seconds"),
                       getattr(snapshot, "queued_edge_skew_seconds"))
        if any(isinstance(v, bool) for v in skew_values):
            raise ValueError("boolean clock skew")
        skews = tuple(float(v) for v in skew_values)
        if not all(math.isfinite(v) for v in skews):
            raise ValueError("non-finite clock skew")
        magnitude = max(abs(v) for v in skews)
        if magnitude >= critical:
            return "critical"
        if magnitude >= warning:
            return "warning"
        return "healthy"
    except (AttributeError, TypeError, ValueError, OverflowError):
        return "warning"
'@
}
W $tp $t

$wp='src/ui/main_window.py'; $w=[IO.File]::ReadAllText($wp)
if (-not $w.Contains('playback_clock_health')) {
  $w=$w.Replace('format_av_arrival_skew, format_playback_clock)', 'format_av_arrival_skew, format_playback_clock, playback_clock_health)')
}
$old='        self.playback_clock_telemetry.setText(format_playback_clock(snapshot.playback_clock))'
$new=@'
        clock_health = playback_clock_health(snapshot.playback_clock)
        self.playback_clock_telemetry.setProperty("playbackClockHealth", clock_health)
        self.playback_clock_telemetry.setText(f"[{clock_health.upper()}] " + format_playback_clock(snapshot.playback_clock))
'@
if ($w.Contains($old) -and -not $w.Contains('clock_health = playback_clock_health(')) {
  $w=$w.Replace($old,$new.TrimEnd("`r","`n"))
}
W $wp $w

$tpTest='tests/test_ui_telemetry.py'; $test=[IO.File]::ReadAllText($tpTest)
if (-not $test.Contains('test_playback_clock_health_thresholds')) {
$test += @'

class PlaybackClockHealthTests(unittest.TestCase):
    def test_playback_clock_health_thresholds(self):
        from types import SimpleNamespace
        from src.ui.telemetry import playback_clock_health
        make = lambda a, b: SimpleNamespace(consumed_skew_seconds=a, queued_edge_skew_seconds=b)
        self.assertEqual(playback_clock_health(None), "waiting")
        self.assertEqual(playback_clock_health(make(.04, -.10)), "healthy")
        self.assertEqual(playback_clock_health(make(.25, 0)), "warning")
        self.assertEqual(playback_clock_health(make(-.51, .02)), "critical")

    def test_playback_clock_health_rejects_malformed_metrics_and_thresholds(self):
        from types import SimpleNamespace
        from src.ui.telemetry import playback_clock_health
        self.assertEqual(playback_clock_health(SimpleNamespace(consumed_skew_seconds=True,
            queued_edge_skew_seconds=0)), "warning")
        self.assertEqual(playback_clock_health(SimpleNamespace(consumed_skew_seconds=float("nan"),
            queued_edge_skew_seconds=0)), "warning")
        good = SimpleNamespace(consumed_skew_seconds=0, queued_edge_skew_seconds=0)
        self.assertEqual(playback_clock_health(good, warning_seconds=.5, critical_seconds=.4), "warning")
'@
}
W $tpTest $test

W 'VERSION' ('0.56.18'+$nl)
$ip='packaging/LiveDubbing.iss'; $i=[IO.File]::ReadAllText($ip).Replace('AppVersion "0.56.17"','AppVersion "0.56.18"')
if (-not $i.Contains('AppVersion "0.56.18"')) { throw 'Installer version anchor missing' }; W $ip $i
$rp='scripts/restore_source_bundle.ps1'; $r=[IO.File]::ReadAllText($rp).Replace('BundleVersion = "0.56.17"','BundleVersion = "0.56.18"')
if (-not $r.Contains('BundleVersion = "0.56.18"')) { throw 'Restorer version anchor missing' }; W $rp $r
$readme=[IO.File]::ReadAllText('README.md').Replace('**Version: 0.56.17**','**Version: 0.56.18**')
$readme=$readme.Replace('### Validation snapshot (v0.56.17)', '### Validation snapshot (v0.56.18)'+$nl+'- Classify software playback-clock skew as healthy/warning/critical (250/500 ms defaults) in the UI; malformed values warn safely.'+$nl+'- This is diagnostic only: it does not alter buffering, playback scheduling, or claim DAC/display synchronization.')
W 'README.md' $readme
$ch=[IO.File]::ReadAllText('CHANGELOG.md')
if (-not $ch.StartsWith('### v0.56.18')) {
  $entry='### v0.56.18'+$nl+'- Add a playback-clock health classifier for consumed and queued-edge software clock skew (warning 250 ms, critical 500 ms).'+$nl+'- Show health state in the playback-clock UI diagnostic; malformed metrics are reported as warning.'+$nl+'- Diagnostic-only; no playback scheduling or buffering policy changes and no physical A/V sync claim.'+$nl+$nl
  W 'CHANGELOG.md' ($entry+$ch)
}
"Applied v0.56.18 playback clock health diagnostics." >> $env:GITHUB_STEP_SUMMARY