# Decisions

## 2026-12-31 — Spin out as standalone repo

- **Context**: `tools/render_artifact_html.py` is zero-dependency and reusable outside `ai-inbox`.
- **Decision**: Create `SanHsien/artifact-html-renderer` (MIT) with fleet-standard Windows CI, CodeQL, and link/contract checks.
- **Consequence**: Source copies remain in `ai-inbox` for link/test compatibility; future development happens here.
