# Joins the installer parts and checks the SHA-256 against installer\manifest.json.
$ErrorActionPreference = 'Stop'
$dir = Join-Path $PSScriptRoot 'installer'
$m = Get-Content (Join-Path $dir 'manifest.json') -Raw | ConvertFrom-Json
$out = Join-Path $PSScriptRoot $m.file
$fs = [IO.File]::Create($out)
try { foreach ($p in $m.parts) { $in = [IO.File]::OpenRead((Join-Path $dir $p.name)); try { $in.CopyTo($fs) } finally { $in.Dispose() } } }
finally { $fs.Dispose() }
if ((Get-FileHash -LiteralPath $out -Algorithm SHA256).Hash -ne $m.sha256) { Remove-Item -LiteralPath $out; throw 'Checksum mismatch. The joined file was deleted.' }
Write-Host "OK: $out"
