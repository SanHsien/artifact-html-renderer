# Contributing

1. Run `pwsh -NoProfile -File tools/dev_check.ps1` and `python -m ruff check tools tests`.
2. Keep the CLI zero-dependency (Python standard library only).
3. Update `CHANGELOG.md` and `REVIEW.md` when behavior changes.
