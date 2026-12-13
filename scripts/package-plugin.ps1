param([string]$OutputDirectory = '', [string]$NativeDirectory = '', [string]$StyleDirectory = '')
$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
if (-not $OutputDirectory) { $OutputDirectory = Join-Path $repoRoot 'dist' }
if (-not $NativeDirectory) { $NativeDirectory = Join-Path $repoRoot 'dist/login-helper' }
if (-not $StyleDirectory) { $StyleDirectory = Join-Path $repoRoot 'dist/style-support/windows-amd64' }
$player = Get-Item -LiteralPath (Join-Path $StyleDirectory 'MyGo Music.exe')
if ($player.VersionInfo.FileVersion -ne '0.1.26') { throw 'Build the MyGo 0.1.26 enhancement before packaging.' }
# Go's ZIP writer preserves Unix executable bits even when packaging on Windows.
& go -C (Join-Path $repoRoot 'login-helper') run ./cmd/package -root $repoRoot -native $NativeDirectory -style $StyleDirectory -out $OutputDirectory
if ($LASTEXITCODE -ne 0) { throw 'Plugin packaging failed. Run node scripts/build-login-helper.mjs first.' }
