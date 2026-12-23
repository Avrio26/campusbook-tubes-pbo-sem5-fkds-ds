$ErrorActionPreference = "Stop"

New-Item -ItemType Directory -Force -Path build/classes | Out-Null

$sources = @(
    "src/main/java/com/campusbook/model/*.java",
    "src/main/java/com/campusbook/service/*.java",
    "src/test/java/com/campusbook/report/ReportDemo.java"
)

Write-Host "Mengompilasi model, service, dan ReportDemo (tanpa JavaFX)..." -ForegroundColor Cyan
javac -d build/classes $sources
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}

Write-Host "Menjalankan demo konsol Riwayat & Laporan CampusBook..." -ForegroundColor Green
java -cp build/classes com.campusbook.report.ReportDemo @args
if ($LASTEXITCODE -ne 0) {
    exit $LASTEXITCODE
}
