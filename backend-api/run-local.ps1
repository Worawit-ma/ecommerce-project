# Run Spring Boot with local profile
# ─────────────────────────────────────────────────────────────
# SETUP (ครั้งแรกครั้งเดียว):
#   Copy-Item src\main\resources\application-local.properties.example `
#             src\main\resources\application-local.properties
#   แล้วแก้ค่า DB host/user/password ใน application-local.properties
# ─────────────────────────────────────────────────────────────

$localProps = "src\main\resources\application-local.properties"

if (-not (Test-Path $localProps)) {
    Write-Host ""
    Write-Host "ERROR: ไม่พบ $localProps" -ForegroundColor Red
    Write-Host ""
    Write-Host "ทำครั้งแรกก่อน:" -ForegroundColor Yellow
    Write-Host "  Copy-Item src\main\resources\application-local.properties.example ``"
    Write-Host "            src\main\resources\application-local.properties"
    Write-Host "  แล้วแก้ค่า DB host / username / password ให้ตรงกับของคุณ"
    Write-Host ""
    exit 1
}

Write-Host "Starting Spring Boot (profile: local) ..." -ForegroundColor Cyan
.\mvnw spring-boot:run "-Dspring-boot.run.profiles=local"
