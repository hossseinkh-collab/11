from pathlib import Path


def test_v05616_clock_diagnostics_patch_runs_before_source_export():
    workflow = Path('.github/workflows/windows-ci.yml').read_text(encoding='utf-8')
    assert workflow.index('Apply v0.56.16 playback clock diagnostics') < workflow.index('Export reconstructed source for review')
    assert 'apply_v05616_playback_clock_diagnostics.ps1' in workflow
    assert Path('scripts/apply_v05616_playback_clock_diagnostics.ps1').is_file()


def test_v05616_clock_diagnostics_are_explicitly_software_estimates():
    source = Path('src/playback/clock_diagnostics.py').read_text(encoding='utf-8')
    assert 'not a hardware DAC' in source
    assert 'queued_edge_skew_seconds' in source
    assert 'confidence: str = "software-estimate"' in source
