# Development

## Requirements

- Windows 11 (native) or any OS with Python 3.11+
- Zero runtime dependencies (stdlib only)
- Dev linter: `python -m ruff check tools tests`

## Checks

```powershell
pwsh -NoProfile -File tools/dev_check.ps1
python -m ruff check tools tests
```
