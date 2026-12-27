[CmdletBinding()]
param(
    [string]$RepositoryRoot = (Get-Location).Path,
    [string]$BundleVersion = "0.56.09"
)

$ErrorActionPreference = "Stop"
$root = (Resolve-Path -LiteralPath $RepositoryRoot).Path
$bundleName = "encoded-v0.55.96"
$shardDir = Join-Path $root "source-bundles/$bundleName"
$parts = @(Get-ChildItem -LiteralPath $shardDir -Filter "part*.b64" -File | Sort-Object Name)
if ($parts.Count -ne 26) { throw "Expected 26 encoded source shards, found $($parts.Count)." }

$builder = [System.Text.StringBuilder]::new()
foreach ($part in $parts) { [void]$builder.Append([System.IO.File]::ReadAllText($part.FullName)) }
$bytes = [Convert]::FromBase64String($builder.ToString())
$archive = Join-Path $env:TEMP "LiveDubbing-source-$BundleVersion.zip"
[System.IO.File]::WriteAllBytes($archive, $bytes)
$expectedSha256 = "f5eace0500b2304459ac91833f1019055980e48964b2b760f08321af65496464"
$actualSha256 = (Get-FileHash -LiteralPath $archive -Algorithm SHA256).Hash.ToLowerInvariant()
if ($actualSha256 -ne $expectedSha256) { throw "Source archive SHA-256 mismatch: $actualSha256" }

$extract = Join-Path $env:TEMP "LiveDubbing-source-$BundleVersion"
Expand-Archive -LiteralPath $archive -DestinationPath $extract -Force
foreach ($item in (Get-ChildItem -LiteralPath $extract -Force | Where-Object { $_.Name -ne ".github" })) {
    $destination = Join-Path $root $item.Name
    if ($item.PSIsContainer) {
        New-Item -ItemType Directory -Force -Path $destination | Out-Null
        Copy-Item -Path (Join-Path $item.FullName "*") -Destination $destination -Recurse -Force
    } else {
        Copy-Item -LiteralPath $item.FullName -Destination $destination -Force
    }
}
Write-Host "Restored source bundle $bundleName ($($parts.Count) binary parts, SHA-256 $actualSha256)"
