# Hướng dẫn thiết lập Milestones, GitHub Projects & Built-in Automation (Mục 5.3.6 – 5.3.8)

## 1. Milestones (Mục 5.3.6)
Tạo 3 Milestones tại **Issues → Milestones → New Milestone**:

| Milestone | Thời gian dự kiến | Mô tả |
|---|---|---|
| `Phase 1 — MVP` | Tháng 1–4 | NEED-01 + FEAT-01, FEAT-02, FEAT-04. UC cốt lõi: Đăng ký môn, Xếp TKB, Đăng nhập. |
| `Phase 2 — Enhanced` | Tháng 5–8 | NEED-02 + FEAT-03. UC mở rộng: Tra cứu CTĐT, Xem lịch sử, Dashboard. |
| `Phase 3 — Advanced` | Tháng 9–12 | NEED-03 + FEAT-05. UC nâng cao: Cảnh báo học vụ, Báo cáo phân tích, AI suggestions. |

## 2. GitHub Projects — Kanban Board 6 cột (Mục 5.3.7)
1. Vào tab **Projects → New Project → Kanban**.
2. Đặt tên: `TMS — Requirement Tracker`.
3. Cấu hình **6 cột (Columns)**:
   - `Backlog`: Yêu cầu đã được ghi nhận nhưng chưa được ưu tiên cho sprint/phase hiện tại.
   - `In Analysis`: BA đang phân tích, làm rõ, viết acceptance criteria.
   - `Specified`: Yêu cầu đã được đặc tả đầy đủ, sẵn sàng cho developer (Ready for Dev).
   - `In Development`: Developer đang code (có branch/PR liên kết).
   - `In Review`: QA đang test; PR đang được review.
   - `Done`: Đã merge, đã deploy lên staging/production, đã verify.
4. Thêm custom field **Priority** (`P0-Critical`, `P1-High`, `P2-Medium`, `P3-Low`) để hỗ trợ sắp xếp ưu tiên.

## 3. Built-in Automation (Mục 5.3.8a)
Trong **Project → Workflows**, bật các rule sau:
- **Auto-add to project**: Khi issue mới tạo có label `use-case` (hoặc `feature`, `non-functional`) → tự động thêm vào board ở cột `Backlog`.
- **Item closed → Move to Done**: Khi issue được đóng (`closed`) → tự động chuyển sang cột `Done`.
- **Pull request merged → Move to In Review**: Khi PR liên kết với issue được merge → tự động chuyển issue sang cột `In Review`.
- **Item reopened → Move to In Analysis**: Khi issue được mở lại (`reopened`) → tự động chuyển về cột `In Analysis`.
