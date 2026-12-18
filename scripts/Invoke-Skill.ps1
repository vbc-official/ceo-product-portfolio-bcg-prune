<#
.SYNOPSIS
PowerShell runner for standalone skill repository ceo-product-portfolio-bcg-prune.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/ceo-product-portfolio-bcg-prune'
)

$ErrorActionPreference = 'Stop'
$SkillId = '494'
$SkillSlug = 'ceo-product-portfolio-bcg-prune'
$RepoUrl = 'https://github.com/vbc-official/ceo-product-portfolio-bcg-prune.git'

$RequiredInputs = @(
    @{ Field = 'Doanh thu & Biên lợi nhuận từng SKU/Mảng'; Detail = 'Doanh thu, giá vốn, chi phí bán hàng/marketing trực tiếp và lợi nhuận ròng từng dòng sản phẩm trong 12-24 tháng.' },
    @{ Field = 'Tốc độ tăng trưởng thị trường từng mảng'; Detail = 'Mức tăng trưởng nhu cầu thị trường của từng nhóm sản phẩm/ngành hàng.' },
    @{ Field = 'Thị phần tương đối hoặc Vị thế cạnh tranh'; Detail = 'So sánh doanh số/thị phần của công ty với đối thủ dẫn đầu trong từng mảng.' },
    @{ Field = 'Vốn lưu động & Nguồn lực bị chiếm dụng'; Detail = 'Giá trị tồn kho, công nợ và thời gian của đội ngũ đang bị chôn vào từng mảng.' }
)
$Checklist = @(
    'Bảng phân tích Biên đóng góp & Vốn chiếm dụng theo từng dòng sản phẩm/mảng (SKU/BU P&L).',
    'Biểu đồ Ma trận BCG phân loại toàn bộ danh mục sản phẩm hiện hữu.',
    'Kế hoạch phân bổ vốn đầu tư cho nhóm Stars & Question Marks.',
    'Lộ trình ngừng kinh doanh/xả tồn kho/chuyển đổi khách hàng cho nhóm Dogs.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Đánh giá danh mục sản phẩm theo ma trận BCG và cắt bỏ mảng kém hiệu quả'
            Category = 'Chiến lược CEO, Quản trị & Khởi nghiệp'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
