# Insert sample data into ecommerce_db
# ─────────────────────────────────────────────────────────────
# ต้องมี psql อยู่ใน PATH  (ติดตั้งมาพร้อม PostgreSQL client)
# ─────────────────────────────────────────────────────────────

param(
    [string]$Host     = "192.168.1.100",
    [string]$Port     = "5432",
    [string]$Database = "ecommerce_db",
    [string]$User     = "admin"
)

$sqlFile = Join-Path $PSScriptRoot "sample-data.sql"

if (-not (Test-Path $sqlFile)) {
    Write-Host "ERROR: ไม่พบ $sqlFile" -ForegroundColor Red
    exit 1
}

Write-Host "Connecting to $Host`:$Port/$Database as $User ..." -ForegroundColor Cyan

$env:PGPASSWORD = Read-Host "Enter password for $User" -AsSecureString |
    ForEach-Object { [Runtime.InteropServices.Marshal]::PtrToStringAuto(
        [Runtime.InteropServices.Marshal]::SecureStringToBSTR($_)) }

psql -h $Host -p $Port -U $User -d $Database -f $sqlFile

if ($LASTEXITCODE -eq 0) {
    Write-Host "`nDone — ข้อมูลถูก insert เรียบร้อย" -ForegroundColor Green
} else {
    Write-Host "`nERROR: psql ออกด้วย exit code $LASTEXITCODE" -ForegroundColor Red
}

Remove-Variable PGPASSWORD -Scope env -ErrorAction SilentlyContinue
