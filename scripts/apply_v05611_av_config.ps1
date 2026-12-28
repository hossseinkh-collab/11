$ErrorActionPreference = 'Stop'
$timelinePath = Join-Path $PWD 'src/playback/timeline.py'
$timeline = [System.IO.File]::ReadAllText($timelinePath)
$oldAge = '        if not math.isfinite(max_pair_age) or max_pair_age <= 0:'
$oldWarning = '        if not math.isfinite(warning_seconds) or warning_seconds <= 0:'
if (-not $timeline.Contains($oldAge) -or -not $timeline.Contains($oldWarning)) { throw 'Expected v0.56.10 A/V threshold validation anchors were not found.' }
$timeline = $timeline.Replace($oldAge, '        max_pair_age = _require_finite_number(max_pair_age, "max pair age")' + [Environment]::NewLine + '        warning_seconds = _require_finite_number(warning_seconds, "warning threshold")' + [Environment]::NewLine + '        if max_pair_age <= 0:')
$timeline = $timeline.Replace($oldWarning, '        if warning_seconds <= 0:')
[System.IO.File]::WriteAllText($timelinePath, $timeline, [System.Text.UTF8Encoding]::new($false))
$testPath = Join-Path $PWD 'tests/test_timeline.py'
$tests = [System.IO.File]::ReadAllText($testPath)
$testClass = @'
class AVArrivalConfigValidationTests(unittest.TestCase):
    def test_pair_age_and_warning_threshold_reject_invalid_numeric_types(self):
        from src.playback.timeline import AVArrivalSkewMonitor
        invalid = (True, False, "0.5", b"0.5", float("nan"), float("inf"), -float("inf"))
        for value in invalid:
            with self.subTest(max_pair_age=value):
                with self.assertRaises(TimelineError):
                    AVArrivalSkewMonitor(max_pair_age=value)
            with self.subTest(warning_seconds=value):
                with self.assertRaises(TimelineError):
                    AVArrivalSkewMonitor(warning_seconds=value)

    def test_pair_age_and_warning_threshold_accept_integer_values(self):
        from src.playback.timeline import AVArrivalSkewMonitor
        monitor = AVArrivalSkewMonitor(max_pair_age=2, warning_seconds=1)
        monitor.observe_video(10.0)
        self.assertAlmostEqual(monitor.observe_audio(10.5), 0.5)

'@
if (-not $tests.Contains('class AVArrivalConfigValidationTests')) {
    $tests = [regex]::Replace($tests, '(?m)^class TimelineTests', ($testClass + 'class TimelineTests'), 1)
}
if (-not $tests.Contains('class AVArrivalConfigValidationTests')) { throw 'Failed to insert A/V threshold regression tests.' }
[System.IO.File]::WriteAllText($testPath, $tests, [System.Text.UTF8Encoding]::new($false))
