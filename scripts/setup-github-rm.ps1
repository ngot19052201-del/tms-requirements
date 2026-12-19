<#
.SYNOPSIS
    Thiết lập Labels, Milestones và 9 Issues mẫu trên GitHub repository từ cấu hình Chương 5 (Mục 5.3).
.EXAMPLE
    .\scripts\setup-github-rm.ps1 -Repo "ngot19052201-del/tms-requirements"
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$Repo
)

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Write-Error "GitHub CLI (gh) chưa được cài đặt. Cài đặt tại: https://cli.github.com/"
    exit 1
}

Write-Host "=== 1. Tạo 21 Labels từ .github/labels.json ===" -ForegroundColor Cyan
$labels = Get-Content ".github/labels.json" -Raw -Encoding UTF8 | ConvertFrom-Json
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
    gh api "repos/$Repo/milestones" -f title="$($ms.title)" -f description="$($ms.description)" 2>$null | Out-Null
    Write-Host "Đã tạo/kiểm tra milestone: $($ms.title)"
}

Write-Host "=== 3. Tạo 9 Issues mẫu từ thư mục issues/ ===" -ForegroundColor Cyan
$existingIssues = gh issue list --repo $Repo --state all --limit 100 --json title | ConvertFrom-Json
$existingTitles = @($existingIssues | ForEach-Object { $_.title })

$issueFiles = Get-ChildItem "issues/*.md" | Sort-Object Name
foreach ($file in $issueFiles) {
    $lines = Get-Content $file.FullName -Encoding UTF8
    $title = ($lines[0] -replace '^#\s*', '').Trim()

    if ($existingTitles -contains $title) {
        Write-Host "Bỏ qua (đã tồn tại): $title" -ForegroundColor Yellow
        continue
    }

    $labelsLine = ($lines | Where-Object { $_ -match '^- \*\*Labels:\*\*' } | Select-Object -First 1)
    $issueLabels = @()
    if ($labelsLine) {
        $matches = [regex]::Matches($labelsLine, '`([^`]+)`')
        foreach ($m in $matches) { $issueLabels += $m.Groups[1].Value }
    }

    $msLine = ($lines | Where-Object { $_ -match '^- \*\*Milestone:\*\*' } | Select-Object -First 1)
    $milestone = ""
    if ($msLine -match '`([^`]+)`') {
        $milestone = $Matches[1]
    }

    # Phần body bắt đầu sau dòng Milestone/Labels (từ dòng ## đầu tiên)
    $bodyStartIndex = 0
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^##\s+') {
            $bodyStartIndex = $i
            break
        }
    }
    $body = ($lines[$bodyStartIndex..($lines.Count - 1)] -join "`n").Trim()

    $tmpBody = [System.IO.Path]::GetTempFileName()
    Set-Content -Path $tmpBody -Value $body -Encoding UTF8

    $argsList = @("issue", "create", "--repo", $Repo, "--title", $title, "--body-file", $tmpBody)
    if ($issueLabels.Count -gt 0) {
        $argsList += "--label"
        $argsList += ($issueLabels -join ",")
    }
    if ($milestone) {
        $argsList += "--milestone"
        $argsList += $milestone
    }

    & gh @argsList
    Remove-Item $tmpBody -ErrorAction SilentlyContinue
}

Write-Host "Hoàn tất thiết lập Labels, Milestones & Issues cho $Repo!" -ForegroundColor Green
