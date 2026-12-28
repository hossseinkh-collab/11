$ErrorActionPreference = 'Stop'
$nl = [Environment]::NewLine
$utf8 = [System.Text.UTF8Encoding]::new($false)
$telemetryPath = Join-Path $PWD 'src/ui/telemetry.py'
$telemetry = [System.IO.File]::ReadAllText($telemetryPath)
$replacements = @(
    @{ Old = '    latency = _number(getattr(stats, "average_latency_seconds", 0))'; New = '    latency = _number(getattr(stats, "average_latency_seconds", 0))' + $nl + '    latest_latency = _number(getattr(stats, "latest_latency_seconds", 0))' },
    @{ Old = '    if overflow or depth >= 6 or queue_wait >= 4.0 or oldest >= 5.0 or latency >= 12.0:'; New = '    if (overflow or depth >= 6 or queue_wait >= 4.0 or oldest >= 5.0' + $nl + '            or latency >= 12.0 or latest_latency >= 12.0):' },
    @{ Old = '            or synthesis >= 2.5 or schedule_late >= 1.5 or latency >= 6.0):'; New = '            or synthesis >= 2.5 or schedule_late >= 1.5 or latency >= 6.0' + $nl + '            or latest_latency >= 6.0):' },
    @{ Old = '    schedule_late = _number(getattr(stats, "average_schedule_lateness_seconds", 0))'; New = '    schedule_late = _number(getattr(stats, "average_schedule_lateness_seconds", 0))' + $nl + '    latest_latency = _number(getattr(stats, "latest_latency_seconds", 0))' },
    @{ Old = '    if max(queue_wait, translation, synthesis) < 2.0:'; New = '    if latest_latency >= 6.0:' + $nl + '        return "Recent latency spike: inspect the latest segment/provider response"' + $nl + '    if max(queue_wait, translation, synthesis) < 2.0:' },
    @{ Old = '            f"Latency {_seconds(getattr(stats, ''average_latency_seconds'', 0))} · "'; New = '            f"Latency {_seconds(getattr(stats, ''average_latency_seconds'', 0))} "' + $nl + '            f"(latest {_seconds(getattr(stats, ''latest_latency_seconds'', 0))}) · "' }
)
foreach ($replacement in $replacements) {
    if (-not $telemetry.Contains($replacement.Old)) { throw "Missing telemetry anchor: $($replacement.Old)" }
    $telemetry = $telemetry.Replace($replacement.Old, $replacement.New)
}
[System.IO.File]::WriteAllText($telemetryPath, $telemetry, $utf8)
$testLines = @(
    'from types import SimpleNamespace',
    '',
    'from src.ui.telemetry import bottleneck_hint, format_pipeline_telemetry, pipeline_health_state',
    '',
    '',
    'def stats(**overrides):',
    '    values = dict(',
    '        queue_depth=1,',
    '        queue_high_watermark=8,',
    '        average_queue_wait_seconds=0.2,',
    '        average_translation_seconds=0.8,',
    '        average_synthesis_seconds=0.5,',
    '        average_latency_seconds=1.0,',
    '        latest_latency_seconds=1.0,',
    '        average_schedule_lateness_seconds=0.0,',
    '        oldest_queue_age_seconds=0.1,',
    '    )',
    '    values.update(overrides)',
    '    return SimpleNamespace(**values)',
    '',
    '',
    'def test_latest_latency_spike_warns_even_when_average_is_low():',
    '    assert pipeline_health_state(stats(latest_latency_seconds=6.0)) == "warning"',
    '    assert pipeline_health_state(stats(latest_latency_seconds=7.2)) == "warning"',
    '    assert "Recent latency spike" in bottleneck_hint(stats(latest_latency_seconds=7.2))',
    '    assert "latest 7.2s" in format_pipeline_telemetry(stats(latest_latency_seconds=7.2))',
    '',
    '',
    'def test_latest_latency_spike_at_critical_threshold_is_critical():',
    '    assert pipeline_health_state(stats(latest_latency_seconds=12.0)) == "critical"',
    '',
    '',
    'def test_average_latency_thresholds_remain_unchanged():',
    '    assert pipeline_health_state(stats(average_latency_seconds=6.0)) == "warning"',
    '    assert pipeline_health_state(stats(average_latency_seconds=12.0)) == "critical"'
)
[System.IO.File]::WriteAllText((Join-Path $PWD 'tests/test_v05612_latency_health.py'), [string]::Join($nl, $testLines) + $nl, $utf8)
[System.IO.File]::WriteAllText((Join-Path $PWD 'VERSION'), '0.56.12' + $nl, $utf8)
$restorerPath = Join-Path $PWD 'scripts/restore_source_bundle.ps1'
$restorer = [System.IO.File]::ReadAllText($restorerPath).Replace('[string]$BundleVersion = "0.56.11"', '[string]$BundleVersion = "0.56.12"')
[System.IO.File]::WriteAllText($restorerPath, $restorer, $utf8)
$issPath = Join-Path $PWD 'packaging/LiveDubbing.iss'
$iss = [System.IO.File]::ReadAllText($issPath).Replace('AppVersion "0.56.11"', 'AppVersion "0.56.12"')
[System.IO.File]::WriteAllText($issPath, $iss, $utf8)
$readmePath = Join-Path $PWD 'README.md'
$readme = [System.IO.File]::ReadAllText($readmePath)
$readme = $readme.Replace('**Version: 0.56.11**', '**Version: 0.56.12**')
$readme = $readme.Replace('### Validation snapshot (v0.56.11)', '### Validation snapshot (v0.56.12)')
$readme = $readme.Replace('### Validation snapshot (v0.56.12)' + $nl, '### Validation snapshot (v0.56.12)' + $nl + '- Pipeline health now reacts to latest segment latency as well as rolling averages.' + $nl)
if (-not $readme.StartsWith('**Version: 0.56.12**')) { throw 'README version did not synchronize.' }
[System.IO.File]::WriteAllText($readmePath, $readme, $utf8)
$changelogPath = Join-Path $PWD 'CHANGELOG.md'
$changelog = [System.IO.File]::ReadAllText($changelogPath)
if (-not $changelog.StartsWith('### v0.56.12')) {
    $entry = '### v0.56.12' + $nl + '- Classify recent single-segment latency spikes in pipeline health instead of relying only on rolling averages.' + $nl + '- Display latest segment latency beside the rolling average and identify recent spikes in the bottleneck hint.' + $nl + $nl
    [System.IO.File]::WriteAllText($changelogPath, $entry + $changelog, $utf8)
}
