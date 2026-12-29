$ErrorActionPreference = 'Stop'
$nl = [Environment]::NewLine
$utf8 = [System.Text.UTF8Encoding]::new($false)
function Write-Utf8($Path, $Value) { [System.IO.File]::WriteAllText($Path, $Value, $utf8) }

$testPath = Join-Path $PWD 'tests/test_pcm_playback_coordinator.py'
$tests = [System.IO.File]::ReadAllText($testPath)
if (-not $tests.Contains('def test_end_to_end_pcm_capture_and_tts_duck_original_audio(')) {
    $anchor = '    def test_capture_pts_discontinuity_invalidates_inflight_dub_session(self):'
    if (-not $tests.Contains($anchor)) { throw 'PCM coordinator integration-test anchor missing.' }
    $block = @'
    def test_end_to_end_pcm_capture_and_tts_duck_original_audio(self):
        from src.dubbing.audio_mixer import MixSettings, RealtimeTimedAudioMixer
        rate = 8000
        frames = 4000  # 500 ms synthetic block; no physical audio device is used.
        settings = MixSettings(duck_db=-18, speech_threshold_db=-40,
            attack_ms=10, release_ms=50, envelope_ms=10, limiter_ceiling_db=0)
        mixer = RealtimeTimedAudioMixer(rate, 1, settings)
        coordinator = PCMPlaybackCoordinator(sample_rate=rate, channels=1,
            output_factory=FakeOutput, mixer=mixer, max_buffer_seconds=1.0)
        controller = FakeController()
        coordinator.attach_controller(controller)
        coordinator.start()
        try:
            asyncio.run(coordinator.dub_sink.play(
                self.make_wav([12000] * frames, rate=rate), 0.0, frames / rate))
            original = struct.pack('<' + 'h' * frames, *([10000] * frames))
            accepted = controller.callback(original, 0.0, rate)
            self.assertEqual(accepted, frames)
            mixed = coordinator.buffer.read(frames)
            values = struct.unpack('<' + 'h' * frames, mixed)
            self.assertGreater(values[-1], 12000)
            self.assertLess(values[-1], 15000)
            self.assertGreater(values[0], values[-1])
            self.assertEqual(coordinator.stats.dropped_frames, 0)
            self.assertEqual(coordinator.stats.underrun_frames, 0)
        finally:
            coordinator.stop()

'@ + $nl
    $tests = $tests.Replace($anchor, $block + $anchor)
    Write-Utf8 $testPath $tests
}

$workflowTest = @'
from pathlib import Path


def test_v05615_unified_ducking_integration_patch_runs_before_source_export():
    workflow = Path('.github/workflows/windows-ci.yml').read_text(encoding='utf-8')
    assert workflow.index('Apply v0.56.15 unified PCM ducking integration test') < workflow.index('Export reconstructed source for review')
    assert 'apply_v05615_unified_ducking_e2e.ps1' in workflow
    assert Path('scripts/apply_v05615_unified_ducking_e2e.ps1').is_file()
'@
Write-Utf8 (Join-Path $PWD 'tests/test_v05615_workflow_patch.py') ($workflowTest + $nl)

Write-Utf8 (Join-Path $PWD 'VERSION') ('0.56.15' + $nl)
$restorerPath = Join-Path $PWD 'scripts/restore_source_bundle.ps1'
$restorer = [System.IO.File]::ReadAllText($restorerPath).Replace('[string]$BundleVersion = "0.56.14"', '[string]$BundleVersion = "0.56.15"')
if (-not $restorer.Contains('[string]$BundleVersion = "0.56.15"')) { throw 'Source restorer version did not update.' }
Write-Utf8 $restorerPath $restorer
$issPath = Join-Path $PWD 'packaging/LiveDubbing.iss'
$iss = [System.IO.File]::ReadAllText($issPath).Replace('AppVersion "0.56.14"', 'AppVersion "0.56.15"')
if (-not $iss.Contains('AppVersion "0.56.15"')) { throw 'Installer version did not update.' }
Write-Utf8 $issPath $iss
$readmePath = Join-Path $PWD 'README.md'
$readme = [System.IO.File]::ReadAllText($readmePath)
$readme = $readme.Replace('**Version: 0.56.14**', '**Version: 0.56.15**')
$readme = $readme.Replace('### Validation snapshot (v0.56.14)', '### Validation snapshot (v0.56.15)')
$readme = $readme.Replace('### Validation snapshot (v0.56.15)' + $nl, '### Validation snapshot (v0.56.15)' + $nl + '- Add an end-to-end synthetic PCM test: timestamped dubbed WAV and captured original audio pass through the coordinator into one FIFO, with speech-driven ducking verified numerically.' + $nl + '- This validates the software mixing path only; it does not claim physical-device or live-stream A/V synchronization.' + $nl)
Write-Utf8 $readmePath $readme
$changelogPath = Join-Path $PWD 'CHANGELOG.md'
$changelog = [System.IO.File]::ReadAllText($changelogPath)
if (-not $changelog.StartsWith('### v0.56.15')) {
    $entry = '### v0.56.15' + $nl + '- Add end-to-end synthetic integration coverage for capture PCM plus timestamped dubbed WAV through the unified PCM coordinator and bounded output FIFO.' + $nl + '- Verify ducking numerically: dubbed speech remains audible while the original channel attenuates after the configured attack.' + $nl + '- Keep validation scope explicit: no physical audio device, live stream, or renderer presentation-sync claim.' + $nl + $nl
    Write-Utf8 $changelogPath ($entry + $changelog)
}
"Applied v0.56.15 unified PCM ducking integration regression." >> $env:GITHUB_STEP_SUMMARY
