$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $Root
python -m pip install -r requirements-build.txt
if ($LASTEXITCODE -ne 0) {
  throw "Build dependency installation failed with exit code $LASTEXITCODE"
}
if (-not (Test-Path "vendor/ffmpeg/bin/ffmpeg.exe")) {
  Write-Warning "FFmpeg binaries not found under vendor/ffmpeg/bin. The build will depend on FFmpeg being installed on the user's PATH."
}
python -m PyInstaller --noconfirm --clean --windowed --name LiveDubbing --onedir `
  --add-data "src;src" `
  --collect-submodules src `
  main.py
if ($LASTEXITCODE -ne 0) {
  throw "PyInstaller failed with exit code $LASTEXITCODE"
}
$BuiltExecutable = Join-Path $Root "dist/LiveDubbing/LiveDubbing.exe"
if (-not (Test-Path -LiteralPath $BuiltExecutable -PathType Leaf)) {
  throw "PyInstaller completed without producing the expected executable: $BuiltExecutable"
}
if ((Get-Item -LiteralPath $BuiltExecutable).Length -le 0) {
  throw "PyInstaller produced an empty executable: $BuiltExecutable"
}
if (Test-Path "vendor/ffmpeg/bin/ffmpeg.exe") {
  $BundledFfmpegDir = "dist/LiveDubbing/ffmpeg/bin"
  New-Item -ItemType Directory -Force -Path $BundledFfmpegDir | Out-Null
  Copy-Item "vendor/ffmpeg/bin/*.exe" $BundledFfmpegDir -Force
  foreach ($Tool in @("ffmpeg.exe", "ffprobe.exe", "ffplay.exe")) {
    if (-not (Test-Path (Join-Path $BundledFfmpegDir $Tool))) {
      throw "Bundled FFmpeg tool missing after copy: $Tool"
    }
  }
  Write-Host "Bundled FFmpeg tools copied to $BundledFfmpegDir"
}
Write-Host "Build ready: $BuiltExecutable"
