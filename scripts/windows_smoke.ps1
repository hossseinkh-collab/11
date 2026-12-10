param(
    [Parameter(Mandatory = $true)]
    [string]$Executable,
    [int]$TimeoutSeconds = 45
)

$ErrorActionPreference = 'Stop'
if ($TimeoutSeconds -lt 1) { throw 'TimeoutSeconds must be positive' }
$resolvedExe = (Resolve-Path -LiteralPath $Executable).Path
$tempDir = Join-Path $env:TEMP ('LiveDubbing-Smoke-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tempDir | Out-Null
$stdout = Join-Path $tempDir 'stdout.txt'
$stderr = Join-Path $tempDir 'stderr.txt'

try {
    $process = Start-Process -FilePath $resolvedExe -ArgumentList '--smoke-test' -PassThru -NoNewWindow `
        -RedirectStandardOutput $stdout -RedirectStandardError $stderr
    if (-not $process.WaitForExit($TimeoutSeconds * 1000)) {
        try { $process.Kill($true) } catch { }
        throw "GUI smoke test timed out after $TimeoutSeconds seconds ($resolvedExe)"
    }
    $process.Refresh()
    if ($process.ExitCode -ne 0) {
        $outText = if (Test-Path $stdout) { Get-Content $stdout -Raw } else { '' }
        $errText = if (Test-Path $stderr) { Get-Content $stderr -Raw } else { '' }
        throw "GUI smoke test exited $($process.ExitCode). stdout: $outText; stderr: $errText"
    }
    if (Test-Path $stdout) { Get-Content $stdout | Write-Host }
    if (Test-Path $stderr) { Get-Content $stderr | Write-Host }
    Write-Host "Smoke test passed: $resolvedExe"
}
finally {
    Remove-Item -LiteralPath $tempDir -Recurse -Force -ErrorAction SilentlyContinue
}
