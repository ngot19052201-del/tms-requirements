# Cấu hình Quản lý Yêu cầu với Jira (Mục 5.4)

## 1. Thông tin Project (Mục 5.4.2)
- **Name:** `TMS — Hệ thống Quản lý Đào tạo (ICTU)`
- **Key:** `TMS`
- **Template:** `Scrum`

## 2. Ánh xạ Tháp Yêu cầu → Jira Issue Types (Mục 5.4.3)
| Tầng tháp | Jira Issue Type | Cách dùng |
|---|---|---|
| NEED | `Epic` | Mỗi NEED là một Epic — mục tiêu kinh doanh lớn |
| FEAT | `Story` (label: `feature`) | Story mức cao, chứa các UC con |
| UC | `Story` | User Story kèm Acceptance Criteria |
| SUPL | `Task` (label: `non-functional`) | Task kỹ thuật liên kết nhiều Story |
| Change Request | Custom: `Change Request` | Yêu cầu thay đổi với workflow riêng |

## 3. Custom Fields cho RE (Mục 5.4.4)
1. `NEED ID` — Select List (single): `NEED-01`, `NEED-02`, `NEED-03`, ...
2. `FEAT ID` — Select List (single): `FEAT-01`, `FEAT-02`, ...
3. `Kano Category` — Select List (single): `Basic`, `Performance`, `Delighter`, `Indifferent`, `Reverse`
4. `MoSCoW Priority` — Select List (single): `Must-have`, `Should-have`, `Could-have`, `Won't-have`
5. `Stakeholder` — Select List (multiple): `Sinh viên`, `Giảng viên`, `Phòng Đào tạo`, `Ban Giám hiệu`, `Phụ huynh`
6. `FURPS+ Type` — Select List (single): `F`, `U`, `R`, `P`, `S`, `Design`, `Implementation`, `Interface`, `Physical`
7. `Acceptance Criteria` — Text (multi-line)
8. `Related UC / FEAT` — URL Field

## 4. Workflow "RE Lifecycle" (Mục 5.4.6)
```
Proposed → In Analysis → Specified → In Development → In Review → Done
               ↓
            Rejected
```
- **Validators cho Transition `In Analysis → Specified`:**
  - Field Required: `Acceptance Criteria`, `MoSCoW Priority`, `FEAT ID`
  - Permission Validator: Chỉ user trong nhóm `ba-team`
- **Workflow cho `Change Request`:**
  `Submitted → Impact Analysis → CCB Review → Approved / Rejected → Implemented → Verified → Closed`

## 5. JQL Queries phát hiện Traceability GAP (Mục 5.4.7)
```sql
-- 1. Tìm tất cả UC (Story) KHÔNG có FEAT ID
type = Story AND "FEAT ID" IS EMPTY AND labels != feature

-- 2. Tìm tất cả UC (Story) KHÔNG liên kết với Epic nào
type = Story AND "Epic Link" IS EMPTY AND labels != feature

-- 3. Tìm tất cả SUPL (Task) KHÔNG có FURPS+ Type
type = Task AND "FURPS+ Type" IS EMPTY AND labels = non-functional

-- 4. Tìm tất cả UC có MoSCoW = Must-have nhưng chưa được assign
type = Story AND "MoSCoW Priority" = "Must-have" AND assignee IS EMPTY

-- 5. Tìm tất cả UC đang bị blocked
type = Story AND status = "In Development" AND issueLinkType = "is blocked by"

-- 6. Tìm UC đã Specified nhưng quá 2 tuần chưa chuyển sang In Dev
type = Story AND status = Specified AND updated <= -2w
```

## 6. Dashboard "TMS — RE Dashboard" (Mục 5.4.8)
1. **Filter Results:** UC đang ở trạng thái `In Analysis` hoặc `Specified`.
2. **Two Dimensional Filter:** Ma trận UC theo `FEAT` (hàng) và `Status` (cột).
3. **Pie Chart:** Phân bố UC theo `MoSCoW Priority`.
4. **Issue Statistics:** Số lượng UC theo `Assignee`.
5. **Created vs Resolved:** Xu hướng UC tạo mới vs đóng mỗi tuần.
6. **Sprint Burndown:** Tiến độ hoàn thành UC trong sprint hiện tại.
