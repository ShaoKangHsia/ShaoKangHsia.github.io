$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

$rubyRoot = Join-Path $PSScriptRoot 'local\rubyinstaller-3.4.11-1-x64'
$bundle = Join-Path $rubyRoot 'bin\bundle.bat'
if (-not (Test-Path $bundle)) {
  throw 'Local Ruby is missing. See README.md for the preview setup.'
}

$env:PATH = "$(Join-Path $rubyRoot 'bin');$(Join-Path $rubyRoot 'msys64\ucrt64\bin');$(Join-Path $rubyRoot 'msys64\usr\bin');$env:PATH"
$env:BUNDLE_PATH = Join-Path $PSScriptRoot 'local\gems'
$env:BUNDLE_DISABLE_SHARED_GEMS = 'true'
$env:JEKYLL_ENV = 'development'

# The deployed site minifies these files; concatenation is enough for local preview.
$sources = @(
  'assets\js\plugins\jquery.greedy-navigation.js',
  'assets\js\_main.js',
  'assets\js\theme.js'
)
$scripts = foreach ($source in $sources) {
  [System.IO.File]::ReadAllText((Join-Path $PSScriptRoot $source))
}
[System.IO.File]::WriteAllText(
  (Join-Path $PSScriptRoot 'assets\js\main.min.js'),
  ($scripts -join "`n;`n"),
  [System.Text.UTF8Encoding]::new($false)
)

try {
  $running = Invoke-WebRequest 'http://127.0.0.1:4000/' -UseBasicParsing -TimeoutSec 2
  if ($running.Content -match 'Shao-Kang Hsia') {
    Write-Host 'Preview is already running at http://127.0.0.1:4000/'
    return
  }
} catch {
  # No preview server is running yet.
}

Write-Host 'Preview: http://127.0.0.1:4000/ (Ctrl+C to stop)'
& $bundle exec jekyll serve --host 127.0.0.1 --port 4000 --livereload
exit $LASTEXITCODE
