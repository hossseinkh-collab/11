$ErrorActionPreference = 'Stop'
$nl = [Environment]::NewLine
$lf = [string][char]10
$crlf = [string][char]13 + [char]10
$utf8 = [System.Text.UTF8Encoding]::new($false)

function Write-Utf8($Path, $Value) {
    [System.IO.File]::WriteAllText($Path, $Value, $utf8)
}

$ingestPath = Join-Path $PWD 'src/dubbing/input/ingest.py'
$ingest = [System.IO.File]::ReadAllText($ingestPath).Replace($crlf, $lf)
$old = '        self._stop=threading.Event(); self._capture_finished=threading.Event(); self._watchdog_triggered=threading.Event(); self._processing_failed=threading.Event()'
if (-not $ingest.Contains('self._initial_activity = threading.Event()')) {
    if (-not $ingest.Contains($old)) { throw 'Ingest initialization anchor missing.' }
    $ingest = $ingest.Replace($old, $old + $lf + '        # Startup handshake distinguishes a live stream from an immediate reader exit.' + $lf + '        self._initial_activity = threading.Event()' + $lf + '        self._first_chunk_seen = False')
}
$old = '            self._stop.clear(); self._capture_finished.clear(); self._watchdog_triggered.clear(); self._processing_failed.clear()'
if (-not $ingest.Contains('self._initial_activity.clear()')) {
    if (-not $ingest.Contains($old)) { throw 'Ingest reset anchor missing.' }
    $ingest = $ingest.Replace($old, $old + $lf + '            self._initial_activity.clear(); self._first_chunk_seen = False')
}
$anchor = '    @property' + $lf + '    def capture_idle_seconds(self):'
$method = @'
    def wait_for_initial_chunk_or_exit(self, timeout: float = 0.1) -> bool | None:
        """Return True on first PCM, False on early exit, None on timeout."""
        if isinstance(timeout, bool) or not isinstance(timeout, (int, float)) or not math.isfinite(timeout) or timeout < 0:
            raise ValueError("timeout must be a finite non-negative number")
        if not self._initial_activity.wait(float(timeout)):
            return None
        return self._first_chunk_seen

'@
if (-not $ingest.Contains('def wait_for_initial_chunk_or_exit(')) {
    if (-not $ingest.Contains($anchor)) { throw 'Ingest method insertion anchor missing.' }
    $ingest = $ingest.Replace($anchor, $method.Replace($crlf, $lf) + $anchor)
}
$old = '                if not data: continue' + $lf + '                with self._capture_activity_lock:'
if (-not $ingest.Contains('self._first_chunk_seen = True')) {
    if (-not $ingest.Contains($old)) { throw 'First PCM anchor missing.' }
    $new = '                if not data: continue' + $lf + '                self._first_chunk_seen = True' + $lf + '                self._initial_activity.set()' + $lf + '                with self._capture_activity_lock:'
    $ingest = $ingest.Replace($old, $new)
}
$old = "                    self._status(f'Audio capture failed (FFmpeg exit code {code})')" + $lf + '            # Wake the worker even if queue is full; stopping is prioritized.'
if (-not $ingest.Contains('self._initial_activity.set()' + $lf + '            # Wake the worker')) {
    if (-not $ingest.Contains($old)) { throw 'Reader exit anchor missing.' }
    $new = "                    self._status(f'Audio capture failed (FFmpeg exit code {code})')" + $lf + '            # Publish terminal diagnostics before waking startup waiters.' + $lf + '            self._initial_activity.set()' + $lf + '            # Wake the worker even if queue is full; stopping is prioritized.'
    $ingest = $ingest.Replace($old, $new)
}
Write-Utf8 $ingestPath $ingest

$controllerPath = Join-Path $PWD 'src/dubbing/controller.py'
$controller = [System.IO.File]::ReadAllText($controllerPath).Replace($crlf, $lf)
$old = '                    self._ingest.start(candidate["url"], audio_stream_index=candidate["audio_stream_index"], headers=candidate["headers"])' + $lf + '                    self._notify_source_change(candidate)' + $lf + '                    self.last_error = None'
if (-not $controller.Contains('wait_for_initial_chunk_or_exit(0.1)')) {
    if (-not $controller.Contains($old)) { throw 'Controller startup anchor missing.' }
    $new = @'
                    self._ingest.start(candidate["url"], audio_stream_index=candidate["audio_stream_index"], headers=candidate["headers"])
                    # Catch immediate decoder/read failures before reporting startup success.
                    # A timeout remains acceptable for a slow live stream's first packet.
                    initial_chunk = self._ingest.wait_for_initial_chunk_or_exit(0.1)
                    if initial_chunk is False and self._ingest.capture_end_reason in ("process_error", "capture_error", "processing_error"):
                        reason = self._ingest.last_error or self._ingest.capture_end_reason
                        labels = {"process_error": "FFmpeg process failed",
                                  "capture_error": "Audio capture read failed",
                                  "processing_error": "Audio ingest processing failed"}
                        self._status(f"{labels[self._ingest.capture_end_reason]}; {reason}")
                        raise RuntimeError(reason)
                    self._notify_source_change(candidate)
                    self.last_error = None
'@
    $controller = $controller.Replace($old, $new.Replace($crlf, $lf))
}
Write-Utf8 $controllerPath $controller

$testPath = Join-Path $PWD 'tests/test_audio_ingest.py'
$tests = [System.IO.File]::ReadAllText($testPath).Replace($crlf, $lf)
if (-not $tests.Contains('class IngestStartupHandshakeTests')) {
    $testBlock = @'

class IngestStartupHandshakeTests(unittest.TestCase):
    def test_wait_reports_immediate_capture_exit(self):
        class EmptyCapture:
            last_exit_code = 7
            def start(self, url, audio_stream_index=None, headers=None): pass
            def read_chunks(self, chunk_bytes=6400):
                if False: yield b""
            def stop(self): pass
        ingest = LiveAudioIngest(EmptyCapture(), asr=object(), on_text=lambda *args: None,
                                 capture_idle_timeout_seconds=None)
        ingest.start("fixture")
        self.assertIs(ingest.wait_for_initial_chunk_or_exit(1.0), False)
        self.assertEqual(ingest.capture_end_reason, "process_error")
        self.assertIn("exited with code 7", ingest.last_error)
        ingest._reader.join(1.0)
        ingest._worker.join(1.0)

    def test_wait_timeout_does_not_fail_slow_live_stream(self):
        import threading
        class DelayedCapture:
            last_exit_code = None
            def __init__(self): self.release = threading.Event()
            def start(self, url, audio_stream_index=None, headers=None): pass
            def read_chunks(self, chunk_bytes=6400):
                self.release.wait(1.0)
                if self.release.is_set(): yield silence(20)
            def stop(self): self.release.set()
        capture = DelayedCapture()
        ingest = LiveAudioIngest(capture, asr=object(), on_text=lambda *args: None,
                                 capture_idle_timeout_seconds=None)
        ingest.start("fixture")
        self.assertIsNone(ingest.wait_for_initial_chunk_or_exit(0.01))
        capture.release.set()
        self.assertIs(ingest.wait_for_initial_chunk_or_exit(1.0), True)
        capture.stop()
        ingest._reader.join(1.0)
        ingest._worker.join(1.0)
'@
    Write-Utf8 $testPath ($tests + $testBlock + $lf)
}

$workflowTest = @'
from pathlib import Path


def test_v05614_startup_guard_runs_before_source_export():
    workflow = Path(".github/workflows/windows-ci.yml").read_text(encoding="utf-8")
    assert workflow.index("Apply v0.56.14 capture startup guard") < workflow.index("Export reconstructed source for review")
    assert "apply_v05614_capture_startup_guard.ps1" in workflow
    assert Path("scripts/apply_v05614_capture_startup_guard.ps1").is_file()
'@
Write-Utf8 (Join-Path $PWD 'tests/test_v05614_workflow_patch.py') ($workflowTest + $nl)

Write-Utf8 (Join-Path $PWD 'VERSION') ('0.56.14' + $nl)
$restorerPath = Join-Path $PWD 'scripts/restore_source_bundle.ps1'
$restorer = [System.IO.File]::ReadAllText($restorerPath).Replace('[string]$BundleVersion = "0.56.13"', '[string]$BundleVersion = "0.56.14"')
Write-Utf8 $restorerPath $restorer
$issPath = Join-Path $PWD 'packaging/LiveDubbing.iss'
$iss = [System.IO.File]::ReadAllText($issPath).Replace('AppVersion "0.56.13"', 'AppVersion "0.56.14"')
Write-Utf8 $issPath $iss
$readmePath = Join-Path $PWD 'README.md'
$readme = [System.IO.File]::ReadAllText($readmePath)
$readme = $readme.Replace('**Version: 0.56.13**', '**Version: 0.56.14**').Replace('### Validation snapshot (v0.56.13)', '### Validation snapshot (v0.56.14)')
$readme = $readme.Replace('### Validation snapshot (v0.56.14)' + $nl, '### Validation snapshot (v0.56.14)' + $nl + '- Detect immediate FFmpeg/capture read failures before reporting startup success; delayed first packets remain allowed.' + $nl + '- Regression tests cover immediate process failure and delayed live PCM.' + $nl)
Write-Utf8 $readmePath $readme
$changelogPath = Join-Path $PWD 'CHANGELOG.md'
$changelog = [System.IO.File]::ReadAllText($changelogPath)
if (-not $changelog.StartsWith('### v0.56.14')) {
    $entry = '### v0.56.14' + $nl + '- Surface immediate FFmpeg process/read failures before the dubbing controller reports successful startup.' + $nl + '- Keep a short first-PCM grace period so delayed live streams are not rejected; ordinary EOF behavior is unchanged.' + $nl + '- Add regression tests for immediate failure and delayed PCM.' + $nl + $nl
    Write-Utf8 $changelogPath ($entry + $changelog)
}
"Applied v0.56.14 capture startup guard and regression tests." >> $env:GITHUB_STEP_SUMMARY
