param([string]$PolicyFile = ".\configs\example-firewall-policy.md")

$ErrorActionPreference = "Stop"
if (-not (Test-Path $PolicyFile)) {
    Write-Host "FAIL: Policy file not found." -ForegroundColor Red
    exit 1
}

$content = Get-Content $PolicyFile -Raw
$checks = @(
    @{ Name = "Illustrative-only disclaimer"; Pattern = "illustrative policy" },
    @{ Name = "Trusted administrator HTTPS access"; Pattern = "HTTPS \(TCP 443\)" },
    @{ Name = "Untrusted WAN traffic blocked"; Pattern = "Untrusted WAN sources.*Protected LAN.*Block" },
    @{ Name = "Management access restricted"; Pattern = "Untrusted sources.*Firewall management.*Block" },
    @{ Name = "Rule-order and default-deny review"; Pattern = "default deny" },
    @{ Name = "Authorized lab testing requirement"; Pattern = "authorized lab systems" }
)

$passed = 0
$failed = 0
Write-Host "`n=== FIREWALL POLICY DOCUMENTATION CHECK ===" -ForegroundColor Cyan
foreach ($check in $checks) {
    if ($content -match $check.Pattern) {
        Write-Host "[PASS] $($check.Name)" -ForegroundColor Green
        $passed++
    } else {
        Write-Host "[FAIL] $($check.Name)" -ForegroundColor Red
        $failed++
    }
}
Write-Host "`nPassed: $passed | Failed: $failed"
Write-Host "Documentation validation only; no live pfSense rules were tested." -ForegroundColor Yellow
if ($failed -gt 0) { exit 1 }
