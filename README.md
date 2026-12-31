# artifact-html-renderer

**繁體中文 | [English](README.en.md)**

零依賴純 Python 標準函式庫渲染器，將精簡語意草稿確定性編譯為含嚴格 CSP 的單檔離線 HTML。

## 快速開始

```powershell
python tools/render_artifact_html.py --help
pwsh -NoProfile -File tools/dev_check.ps1
```

## 檔案索引

- `tools/render_artifact_html.py`：確定性單檔 HTML 編譯器（預設零外部資源）
- `tests/test_render_artifact_html.py`：22 項編譯、XSS 跳脫與確定性測試
- `docs/visual-agent-artifacts-engineering-spec.md`：工程規格與 Token 節流實測

## 維護文件

- [AGENTS.md](AGENTS.md)
- [ROADMAP.md](ROADMAP.md)
- [REVIEW.md](REVIEW.md)
- [CHANGELOG.md](CHANGELOG.md)
- [CONTRIBUTING.md](CONTRIBUTING.md)
- [SECURITY.md](SECURITY.md)
- [NOTICE.md](NOTICE.md)
- [docs/DECISIONS.md](docs/DECISIONS.md)
- [docs/DEVELOPMENT.md](docs/DEVELOPMENT.md)
