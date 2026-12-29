$ErrorActionPreference = 'Stop'
$nl = [Environment]::NewLine
$utf8 = [System.Text.UTF8Encoding]::new($false)
function W($p,$s) { [IO.File]::WriteAllText($p,$s,$utf8) }

$qtPath = 'tests/test_qt_multimedia_backend.py'
$qt = [IO.File]::ReadAllText($qtPath)
if (-not $qt.Contains('def position(self): return self._position_ms')) {
  $qt = $qt.Replace('self._state = 0; self.source = None; self.active_track = None; self.tracks = ["a", "b"]',
    'self._state = 0; self.source = None; self.active_track = None; self.tracks = ["a", "b"]; self._position_ms = 0')
  $qt = $qt.Replace('    def playbackState(self): return self._state',
    '    def playbackState(self): return self._state' + $nl + '    def position(self): return self._position_ms')
}
if (-not $qt.Contains('test_media_position_seconds_uses_qt_media_timeline')) {
  $anchor = '    def test_media_loaded_applies_deferred_audio_track(self):'
  if (-not $qt.Contains($anchor)) { throw 'Qt backend test insertion anchor missing' }
  $new = @'
    def test_media_position_seconds_uses_qt_media_timeline(self):
        self.backend.start("iptv")
        self.backend.player._position_ms = 12345
        self.assertAlmostEqual(self.backend.media_position_seconds, 12.345)
        # The media clock is independent from wall-clock elapsed time.
        self.backend._started_at -= 100
        self.assertAlmostEqual(self.backend.media_position_seconds, 12.345)

    def test_media_position_seconds_rejects_invalid_qt_samples(self):
        self.backend.start("iptv")
        for value in (True, "12", float("nan"), float("inf"), -1):
            self.backend.player.position = lambda value=value: value
            self.assertIsNone(self.backend.media_position_seconds)

    def test_media_position_seconds_unavailable_for_external_fallback(self):
        self.backend._external_active = True
        self.backend._url = "https://example.invalid/live.m3u8"
        self.assertIsNone(self.backend.media_position_seconds)

'@
  $qt = $qt.Replace($anchor, $new + $anchor)
}
W $qtPath $qt

$sessionPath = 'tests/test_media_session.py'
$session = [IO.File]::ReadAllText($sessionPath)
if (-not $session.Contains('test_dubbing_snapshot_omits_clock_when_qt_media_position_is_unavailable')) {
  $anchor = '    def test_pcm_coordinator_is_not_detached_when_capture_stop_times_out(self):'
  if (-not $session.Contains($anchor)) { throw 'Media session test insertion anchor missing' }
  $new = @'
    def test_dubbing_snapshot_omits_clock_when_qt_media_position_is_unavailable(self):
        class B(FakeBackend):
            media_position_seconds = None
        class Stats:
            output_processed_frames = 48000
            output_queued_frames_estimate = 9600
            sample_rate = 48000
        class PCM:
            stats = Stats()
            def attach_controller(self, controller, *, source_channels=1): pass
            def start(self): pass
            def stop(self, *, detach=True): pass
        session = MediaSession(B(), pcm_coordinator=PCM())
        controller = Mock(); controller.stop.return_value = True
        session.start_dubbing("clock-source", controller)
        self.assertIsNone(session.snapshot().playback_clock)
        self.assertTrue(session.stop())

'@
  $session = $session.Replace($anchor, $new + $anchor)
}
W $sessionPath $session

W 'VERSION' ('0.56.18' + $nl)
$restorePath = 'scripts/restore_source_bundle.ps1'
$restore = [IO.File]::ReadAllText($restorePath).Replace('BundleVersion = "0.56.17"', 'BundleVersion = "0.56.18"')
if (-not $restore.Contains('BundleVersion = "0.56.18"')) { throw 'Source restorer version anchor missing' }
W $restorePath $restore

$issPath = 'packaging/LiveDubbing.iss'
$iss = [IO.File]::ReadAllText($issPath).Replace('AppVersion "0.56.17"', 'AppVersion "0.56.18"')
if (-not $iss.Contains('AppVersion "0.56.18"')) { throw 'Installer version anchor missing' }
W $issPath $iss

$readmePath = 'README.md'
$readme = [IO.File]::ReadAllText($readmePath).Replace('0.56.17', '0.56.18')
$readme += $nl + '- v0.56.18: directly test Qt media-position sampling, invalid clock values, external fallback behavior, and missing media-clock handling.' + $nl
W $readmePath $readme

$changelogPath = 'CHANGELOG.md'
$changelog = [IO.File]::ReadAllText($changelogPath)
if (-not $changelog.StartsWith('### v0.56.18')) {
  $entry = '### v0.56.18' + $nl +
    '- Add direct Qt media-position regression tests for normal, invalid, and external-fallback states.' + $nl +
    '- Verify MediaSession omits the clock comparison when the Qt media clock is unavailable.' + $nl +
    '- No playback scheduling or audio behavior changes.' + $nl + $nl
  W $changelogPath ($entry + $changelog)
}

$workflowTest = @'
from pathlib import Path


def test_v05618_clock_regression_patch_runs_before_source_export():
    workflow = Path(".github/workflows/windows-ci.yml").read_text(encoding="utf-8")
    assert workflow.index("Apply v0.56.18 Qt media clock regression tests") < workflow.index("Export reconstructed source for review")
    assert "apply_v05618_qt_clock_tests.ps1" in workflow


def test_v05618_qt_clock_regression_cases_are_present():
    qt = Path("tests/test_qt_multimedia_backend.py").read_text(encoding="utf-8")
    assert "test_media_position_seconds_uses_qt_media_timeline" in qt
    assert "test_media_position_seconds_rejects_invalid_qt_samples" in qt
    assert "test_media_position_seconds_unavailable_for_external_fallback" in qt
    session = Path("tests/test_media_session.py").read_text(encoding="utf-8")
    assert "test_dubbing_snapshot_omits_clock_when_qt_media_position_is_unavailable" in session
'@
W 'tests/test_v05618_workflow_patch.py' $workflowTest
"Applied v0.56.18 Qt media clock regression tests." >> $env:GITHUB_STEP_SUMMARY
