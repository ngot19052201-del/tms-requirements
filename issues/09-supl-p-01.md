# [SUPL] SUPL-P-01: Hiệu năng giờ cao điểm đăng ký môn học

- **Labels:** `non-functional`, `FURPS-P`, `NEED-01`, `P0-Critical`, `ready-for-dev`
- **Milestone:** `Phase 1 — MVP`

## Loại SUPL
Performance (FURPS-P)

## FEAT liên quan
- FEAT-01: Đăng ký môn học trực tuyến (#3)
- FEAT-02: Xếp thời khóa biểu tự động (#4)

## Mô tả
Hệ thống phải phản hồi trong <= 2 giây với tối đa 5.000 người dùng đồng thời trong giờ cao điểm đăng ký môn học.

## Acceptance Criteria
- [ ] Performance test với JMeter: 5.000 CCU, thời gian phản hồi trung bình <= 2s, percentile 95 <= 3s
- [ ] Test được thực hiện trước mỗi đợt đăng ký môn học

## Cách kiểm thử
- Dùng JMeter script `tests/performance/registration-load-test.jmx`
- Chạy trên môi trường staging với cấu hình tương đương production
