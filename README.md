# TMS - Hệ thống Quản lý Đào tạo (ICTU)

> Repository thực hành Quản lý Yêu cầu (Requirements Management) theo **Chương 5 — Công cụ hỗ trợ quản lý yêu cầu**.

## Thông tin dự án

- **Môn học:** Phân tích và Quản lý Yêu cầu (AMS331)
- **Thời gian:** 12 tháng
- **Team:** 12 người (3 BA, 5 Dev, 2 QA, 1 PO, 1 RE Lead)
- **Mô hình:** Hybrid (upfront planning + Agile/Scrum)

## Cấu trúc quản lý yêu cầu

### Phân cấp yêu cầu

- **NEED** → Milestone (vd: `NEED-01: Tự động hóa đăng ký môn`) + Epic issue
- **FEAT** → Label `feature` + Epic issue
- **UC** → Issue với label `use-case`
- **SUPL** → Issue với label `non-functional`

### Trạng thái yêu cầu

| Cột Projects   | Ý nghĩa                               |
| -------------- | ------------------------------------- |
| Backlog        | Chưa được ưu tiên cho sprint hiện tại |
| In Analysis    | BA đang phân tích                     |
| Specified      | Đã có acceptance criteria             |
| In Development | Developer đang code                   |
| In Review      | QA đang test                          |
| Done           | Đã hoàn thành, đã merge               |

### Traceability

- Mỗi UC issue chứa task list hoặc tham chiếu liên kết đến FEAT và NEED tương ứng.
- Mỗi PR (Pull Request) phải mention ít nhất 1 issue (ví dụ: `Closes #12`).
- Ma trận truy vết tổng quan được duy trì tại [docs/Traceability.md](docs/Traceability.md).

### Liên kết nhanh (cập nhật `<OWNER>` bằng tài khoản GitHub của bạn)

- [Kanban Board](https://github.com/ngot19052201-del/tms-requirements/projects/1)
- [Issue Templates](https://github.com/ngot19052201-del/tms-requirements/issues/new/choose)
- [Ma trận Traceability](docs/Traceability.md)

## Cấu trúc thư mục thực hành

- `.github/ISSUE_TEMPLATE/` — Các mẫu chuẩn hóa yêu cầu (`FEAT`, `UC`, `BUG`, `CR`) và `config.yml`
- `.github/workflows/` — GitHub Actions tự động hóa RM (auto-label, auto-close, check-traceability, PR status update, AI classify)
- `issues/` — Tập các issue mẫu cho dự án TMS (NEED, FEAT, UC, SUPL) theo mục 5.3.5 & 5.3.10
- `scripts/` — Script thiết lập Labels, Milestones và Issues tự động qua GitHub CLI (`gh`) + script mô phỏng AI/CI
- `docs/` — Ma trận Traceability, hướng dẫn thiết lập GitHub Projects & Milestones, và bài giải Tự kiểm tra
- `jira/` — Cấu hình tham khảo mục 5.4 (Issue Types, Custom Fields, Workflow RE Lifecycle, JQL queries, Dashboard)
