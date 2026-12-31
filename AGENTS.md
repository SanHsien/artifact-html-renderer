# AGENTS.md — artifact-html-renderer

- Target repo: `SanHsien/artifact-html-renderer` (MIT, standalone pure Python stdlib CLI).
- Windows 11 native first; keep dependencies zero (stdlib only).
- Before pushing: run `pwsh -NoProfile -File tools/dev_check.ps1` and `python -m ruff check tools tests`.
- Never commit secrets, tokens, or local user paths.
- Keep `docs/` relative links valid (`python tools/check_links.py`).
- Verify `git remote get-url origin` points to `SanHsien/artifact-html-renderer` before push/PR.
