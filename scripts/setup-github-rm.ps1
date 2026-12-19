<#
.SYNOPSIS
    Thiết lập Labels, Milestones trên GitHub repository từ cấu hình Chương 5 (Mục 5.3).
.EXAMPLE
    .\scripts\setup-github-rm.ps1 -Repo "OWNER/tms-requirements"
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Repo
)

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Write-Error "GitHub CLI (gh) chưa được cài đặt. Cài đặt tại: https://cli.github.com/"
    exit 1
}

Write-Host "=== 1. Tạo Labels từ .github/labels.json ===" -ForegroundColor Cyan
$labels = Get-Content ".github/labels.json" -Raw | ConvertFrom-Json
foreach ($label in $labels) {
    gh label create $label.name --repo $Repo --color $label.color --description $label.description --force
}

Write-Host "=== 2. Tạo 3 Milestones cho dự án TMS ===" -ForegroundColor Cyan
$milestones = @(
    @{ title = "Phase 1 — MVP"; description = "Tháng 1–4: NEED-01 + FEAT-01, FEAT-02, FEAT-04. UC cốt lõi: Đăng ký môn, Xếp TKB, Đăng nhập." },
    @{ title = "Phase 2 — Enhanced"; description = "Tháng 5–8: NEED-02 + FEAT-03. UC mở rộng: Tra cứu CTĐT, Xem lịch sử, Dashboard." },
    @{ title = "Phase 3 — Advanced"; description = "Tháng 9–12: NEED-03 + FEAT-05. UC nâng cao: Cảnh báo học vụ, Báo cáo phân tích, AI suggestions." }
)

foreach ($ms in $milestones) {
    gh api "repos/$Repo/milestones" -f title="$($ms.title)" -f description="$($ms.description)" 2>$null
    Write-Host "Đã tạo/kiểm tra milestone: $($ms.title)"
}

Write-Host "Hoàn tất thiết lập Labels & Milestones cho $Repo!" -ForegroundColor Green
