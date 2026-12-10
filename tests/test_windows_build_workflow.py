from pathlib import Path


def test_windows_build_workflow_compiles_and_smoke_tests_installer():
    workflow = Path(".github/workflows/windows-ci.yml").read_text(encoding="utf-8")
    assert "Install Inno Setup" in workflow
    assert "Compile Windows installer" in workflow
    assert "packaging/LiveDubbing.iss" in workflow
    assert "Install and smoke-test installer" in workflow
    assert "/VERYSILENT" in workflow
    assert "windows_smoke.ps1" in workflow
    assert "unins000.exe" in workflow
    assert "installer-output/*.exe" in workflow
    assert "installProcess.ExitCode" in workflow
    assert "uninstallProcess.ExitCode" in workflow


def test_windows_smoke_harness_has_timeout_and_diagnostic_capture():
    script = Path("scripts/windows_smoke.ps1").read_text(encoding="utf-8")
    assert "WaitForExit($TimeoutSeconds * 1000)" in script
    assert "Kill($true)" in script
    assert "RedirectStandardOutput" in script
    assert "RedirectStandardError" in script
    assert "TimeoutSeconds = 45" in script
    assert "smoke-test" in script


def test_windows_build_workflow_runs_full_gui_enabled_test_suite_before_freeze():
    workflow = Path(".github/workflows/windows-ci.yml").read_text(encoding="utf-8")
    assert "Install FFmpeg test dependency" in workflow
    assert "requirements-test.txt -r requirements-ui.txt" in workflow
    assert "import PySide6" in workflow
    assert "python -m pytest -q" in workflow
    assert "QT_QPA_PLATFORM: offscreen" in workflow
    assert "python -m compileall -q main.py src scripts tests" in workflow
    assert workflow.index("Confirm PySide6 is present and run Windows QA suite") < workflow.index("Build Windows application")


def test_windows_build_workflow_runs_real_main_window_smoke_before_freeze():
    workflow = Path(".github/workflows/windows-ci.yml").read_text(encoding="utf-8")
    assert "python main.py --smoke-test" in workflow
    assert workflow.index("python -m pytest -q") < workflow.index("python main.py --smoke-test")
    assert workflow.index("python main.py --smoke-test") < workflow.index("Build Windows application")


def test_build_script_places_ffmpeg_in_runtime_discovery_directory():
    script = Path("build_windows.ps1").read_text(encoding="utf-8")
    assert '"dist/LiveDubbing/ffmpeg/bin"' in script
    assert 'Copy-Item "vendor/ffmpeg/bin/*.exe" $BundledFfmpegDir -Force' in script
    for tool in ("ffmpeg.exe", "ffprobe.exe", "ffplay.exe"):
        assert f'"{tool}"' in script
    main = Path("main.py").read_text(encoding="utf-8")
    assert 'app_dir / "ffmpeg" / "bin"' in main
    assert 'os.environ["PATH"]' in main


def test_windows_build_workflow_publishes_junit_report_even_on_failure():
    workflow = Path(".github/workflows/windows-ci.yml").read_text(encoding="utf-8")
    assert "--junitxml=test-results/windows-pytest.xml" in workflow
    assert "Preserve Windows test report" in workflow
    assert "if: always()" in workflow
    assert "test-results/windows-pytest.xml" in workflow


def test_windows_build_workflow_stops_on_native_command_failures():
    workflow = Path(".github/workflows/windows-ci.yml").read_text(encoding="utf-8")
    commands = (
        "python -c \"import PySide6; print('PySide6', PySide6.__version__)\"",
        "python -m pytest -q --junitxml=test-results/windows-pytest.xml",
        "python main.py --smoke-test",
        "python -m compileall -q main.py src scripts tests",
    )
    for command in commands:
        position = workflow.index(command)
        following_lines = workflow[position:].splitlines()[1:3]
        assert any("$LASTEXITCODE -ne 0" in line for line in following_lines), command


def test_build_script_stops_when_dependency_install_or_pyinstaller_fails():
    script = Path("build_windows.ps1").read_text(encoding="utf-8")
    install = script.index("python -m pip install -r requirements-build.txt")
    install_guard = script.index("if ($LASTEXITCODE -ne 0)", install)
    pyinstaller = script.index("python -m PyInstaller")
    pyinstaller_guard = script.index("if ($LASTEXITCODE -ne 0)", pyinstaller)
    assert install < install_guard < pyinstaller < pyinstaller_guard
    assert "Build dependency installation failed" in script
    assert "PyInstaller failed" in script


def test_build_script_requires_a_non_empty_executable_before_success():
    script = Path("build_windows.ps1").read_text(encoding="utf-8")
    executable_check = script.index('Test-Path -LiteralPath $BuiltExecutable -PathType Leaf')
    non_empty_check = script.index('(Get-Item -LiteralPath $BuiltExecutable).Length -le 0')
    success_message = script.index('Write-Host "Build ready: $BuiltExecutable"')
    assert executable_check < non_empty_check < success_message
    assert "PyInstaller completed without producing the expected executable" in script
    assert "PyInstaller produced an empty executable" in script


def test_windows_ci_preflights_required_source_files_before_installing_dependencies():
    workflow = Path(".github/workflows/windows-ci.yml").read_text(encoding="utf-8")
    required = (
        '"main.py"',
        '"src/ui/main_window.py"',
        '"tests/test_pyside6_smoke.py"',
        '"tests/test_windows_build_workflow.py"',
        '"build_windows.ps1"',
        '"packaging/LiveDubbing.iss"',
    )
    preflight = workflow.index("Require complete application source")
    setup = workflow.index("Set up Python")
    assert preflight < setup
    for path in required:
        assert path in workflow
    assert "throw $message" in workflow
    assert "pull_request:" in workflow
