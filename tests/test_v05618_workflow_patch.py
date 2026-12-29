from pathlib import Path

def test_v05618_playback_clock_health_patch_runs_after_ui_diagnostics():
    workflow = Path(".github/workflows/windows-ci.yml").read_text(encoding="utf-8")
    ui = workflow.index("Apply v0.56.17 playback clock UI diagnostics")
    health = workflow.index("Apply v0.56.18 playback clock health diagnostics")
    export = workflow.index("Export reconstructed source for review")
    assert ui < health < export
    assert "apply_v05618_playback_clock_health.ps1" in workflow
    assert Path("scripts/apply_v05618_playback_clock_health.ps1").is_file()

def test_v05618_keeps_health_diagnostic_only():
    source = Path("src/ui/telemetry.py").read_text(encoding="utf-8")
    assert "def playback_clock_health(" in source
    assert 'return "critical"' in source
    window = Path("src/ui/main_window.py").read_text(encoding="utf-8")
    assert "playbackClockHealth" in window