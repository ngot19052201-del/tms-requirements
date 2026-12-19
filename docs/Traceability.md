# Traceability Matrix — TMS (Hệ thống Quản lý Đào tạo)

Ma trận truy vết hai chiều **NEED → FEAT → UC → SUPL** cho các yêu cầu đã tạo trong dự án TMS (Mục 5.3.9 & 5.3.10).

| Issue | NEED | FEAT | UC | SUPL | Priority | Milestone | Status |
|---|---|---|---|---|---|---|---|
| #1 | NEED-01 | --- | --- | --- | P0-Critical | Phase 1 — MVP | In Analysis |
| #2 | NEED-02 | --- | --- | --- | P1-High | Phase 2 — Enhanced | Backlog |
| #3 | NEED-01 | FEAT-01 | --- | --- | P0-Critical | Phase 1 — MVP | Specified |
| #4 | NEED-01 | FEAT-02 | --- | --- | P1-High | Phase 1 — MVP | In Analysis |
| #5 | NEED-02 | FEAT-03 | --- | --- | P2-Medium | Phase 2 — Enhanced | Backlog |
| #6 | NEED-01 | FEAT-01 | UC-DK-01 | --- | P0-Critical | Phase 1 — MVP | Specified |
| #7 | NEED-01 | FEAT-01 | UC-DK-02 | --- | P1-High | Phase 1 — MVP | In Analysis |
| #8 | NEED-01 | FEAT-01 | UC-DK-03 | --- | P2-Medium | Phase 1 — MVP | Backlog |
| #9 | NEED-01 | FEAT-01, FEAT-02 | --- | SUPL-P-01 | P0-Critical | Phase 1 — MVP | Specified |

## Kiểm tra GAP (Traceability Verification)
- **Tất cả UC (`UC-DK-01`, `UC-DK-02`, `UC-DK-03`)** đều có `FEAT ID: FEAT-01` và được liệt kê trong Task List của Epic `FEAT-01`.
- **Tất cả FEAT (`FEAT-01`, `FEAT-02`, `FEAT-03`)** đều liên kết về `NEED-01` hoặc `NEED-02`.
- **SUPL-P-01** liên kết đến `FEAT-01`, `FEAT-02` và được phân loại `FURPS-P`.
