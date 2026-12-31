# REVIEW — artifact-html-renderer

本文件記錄 `SanHsien/artifact-html-renderer` 自獨立建庫以來的審查結論、已修復項目、本地與遠端驗證證據。

## 1. 基準與來源

- 類型：自有獨立工具 repo（MIT License）
- 建立日期：2026-12-31
- 來源檔案（保留副本於 `SanHsien/ai-inbox` 以相容既有筆記連結與測試）：
  - `tools/render_artifact_html.py`
  - `tests/test_render_artifact_html.py`
  - `docs/visual-agent-artifacts-engineering-spec.md`
- 建庫與修復 commit：`4131525`

## 2. 審查發現與修復

| ID | 嚴重度 | 檔案 | 問題描述 | 處置與狀態 |
| --- | --- | --- | --- | --- |
| AHR-01 | Low | `tools/render_artifact_html.py` | `FURB188`（手寫切片去前綴 `|`）與 `B007`（未使用迴圈變數 `n`） | 已改為 `s.removeprefix("|")` 與 `_n`（`4131525`，2026-12-31） |
| AHR-02 | Low | `tests/test_render_artifact_html.py` | `I001`/`PLW1510`/`RUF012`（import 排序、3 處 `subprocess.run` 缺 `check=False`、`VOID` 集合缺 `ClassVar`） | 已全數修正並保留必要 `# noqa: E402`（`4131525`，2026-12-31） |
| AHR-03 | Low | `docs/visual-agent-artifacts-engineering-spec.md` | 來源筆記相對連結 `../notes/...` 在獨立 repo 不存在 | 已改為純文字註記來源（`4131525`，2026-12-31） |
| AHR-04 | Low | `tools/check_links.py` | `SIM108` 且未剝離行內反引號（誤把行內程式碼中的連結語法範例視為斷鏈） | 已改寫三元運算並新增 `_INLINE_CODE_RE` 剝離（`4131525`，2026-12-31） |
| AHR-05 | Info | 維護腳手架 | 補齊 Windows-only CI（40 字元 pinned SHA）、CodeQL（`python`、`actions`）、`dependabot.yml`（含 `freshness`/`multi-commit` waiver）、契約測試與治理文件 | 已於 `4131525` 完成（2026-12-31） |

## 3. 本地驗證結果（`4131525`）

- `pwsh -NoProfile -File tools/dev_check.ps1`：`DEV CHECK PASSED`（exit `0`；24 tests OK，0.945s；15 份維護文件 0 缺檔；CLI `--help` 正常）。
- `python -m ruff check tools tests`：`All checks passed!`（exit `0`）。
- `PYTHONIOENCODING=cp1252` 連結檢查：exit `0`。

## 4. 遠端 CI、安全告警與分支保護（`4131525`）

- `CI`（run `52979165645`）：`completed / success`（22s；`Tests and lint (windows-latest, py3.11)`、`Tests and lint (windows-latest, py3.12)` 通過）。
- `CodeQL`（run `52979165759`）：`completed / success`（56s；`Analyze (python)`、`Analyze (actions)` 通過）。
- `code-scanning` open alerts：`0`；`dependabot` open alerts：`0`。
- 分支保護（`main`，`enforce_admins: false`）：已啟用 4 項必過 check contexts（`Tests and lint (windows-latest, py3.11)`、`Tests and lint (windows-latest, py3.12)`、`Analyze (python)`、`Analyze (actions)`）。

## 5. 殘留風險與限制

- 渲染器刻意不支援原始 HTML、圖片與 Markdown 連結以縮小 XSS 攻擊面；若需超連結請以純文字顯示網址。
- 歷史 git 紀錄自 `4131525` 起算。
