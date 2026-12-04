# Lightweight validator for AI WORKFORCE 7 config/workforce.yaml.
# Uses a minimal structural/value check; does not require installing a YAML module.
$ErrorActionPreference = "Stop"
$Root = "C:\AI-WORKFORCE-7"
$Config = Join-Path $Root "config\workforce.yaml"

if (-not (Test-Path -LiteralPath $Config -PathType Leaf)) {
    Write-Error "FAIL: config/workforce.yaml not found."
    exit 1
}

$content = Get-Content -LiteralPath $Config -Raw
$required = @(
    'name:\s*AI-WORKFORCE-7',
    'edition:\s*free-first',
    'timezone:\s*Asia/Kuala_Lumpur',
    'command_center:\s*Telegram',
    'orchestrator:\s*true',
    'execution_mode:\s*hermes-task-delegation',
    'approval_for_external_actions:\s*true',
    'approval_for_paid_usage:\s*true',
    'secrets_in_logs:\s*false',
    'new_paid_services_allowed:\s*false'
)

$failed = @()
foreach ($pattern in $required) {
    if ($content -notmatch "(?m)^\s*$pattern\s*$") { $failed += $pattern }
}

if ($failed.Count -gt 0) {
    Write-Host "FAIL: configuration checks did not pass:" -ForegroundColor Red
    $failed | ForEach-Object { Write-Host " - $_" }
    exit 1
}

Write-Host "PASS: required AI WORKFORCE 7 configuration values are present." -ForegroundColor Green
Write-Host "NOTE: this is a lightweight project-specific check, not a complete YAML schema parser."
Write-Host "NOTE: it does not verify Hermes runtime settings, provider availability, or filesystem ACLs."
exit 0
