$ErrorActionPreference = "Stop"

New-Item -ItemType Directory -Force -Path build/classes | Out-Null

$sources = @(
    "src/main/java/com/campusbook/model/*.java",
    "src/main/java/com/campusbook/service/*.java",
    "src/main/java/com/campusbook/ui/LoginController.java",
    "src/test/java/com/campusbook/auth/AuthAccessTest.java",
    "src/test/java/com/campusbook/report/ReportIntegrationTest.java"
)

Write-Host "Mengompilasi proyek..." -ForegroundColor Cyan
javac -d build/classes $sources
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

Write-Host "Menjalankan pengujian hak akses..." -ForegroundColor Cyan
java -cp build/classes com.campusbook.auth.AuthAccessTest
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

Write-Host "`nMenjalankan pengujian riwayat, laporan, dan integrasi..." -ForegroundColor Cyan
java -cp build/classes com.campusbook.report.ReportIntegrationTest
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}
