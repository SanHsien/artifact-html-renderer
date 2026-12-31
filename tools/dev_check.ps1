$ErrorActionPreference = "Stop"
Write-Host "==> Unit and contract tests"
python -m unittest discover -s tests -v
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "==> Documentation links"
python tools/check_links.py
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "==> CLI help smoke"
python tools/render_artifact_html.py --help | Out-Null
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host "DEV CHECK PASSED"
