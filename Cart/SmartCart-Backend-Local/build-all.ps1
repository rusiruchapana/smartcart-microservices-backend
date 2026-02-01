# SmartCart Backend - Build All Services
# Builds all 6 microservices using Maven Wrapper

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "SmartCart Backend - Build All Services" -ForegroundColor Cyan
Write-Host "======================================`n" -ForegroundColor Cyan

Write-Host "Building all services..." -ForegroundColor Yellow
Write-Host "This may take a few minutes on first build...`n" -ForegroundColor Yellow

$services = @(
    "customer-service",
    "user-service",
    "product-service",
    "cart-service",
    "bill-service",
    "api-gateway"
)

$failed = @()

foreach ($service in $services) {
    Write-Host "Building $service..." -ForegroundColor Cyan
    Set-Location $service
    
    # Build using Maven wrapper
    ..\mvnw.cmd clean package -DskipTests 2>&1 | Out-Null
    
    if ($LASTEXITCODE -ne 0) {
        $failed += $service
        Write-Host "  FAILED" -ForegroundColor Red
    }
    else {
        Write-Host "  SUCCESS" -ForegroundColor Green
    }
    
    Set-Location ..
}

Write-Host "`n======================================" -ForegroundColor Cyan
Write-Host "Build Summary" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan

if ($failed.Count -eq 0) {
    Write-Host "`nAll services built successfully!" -ForegroundColor Green
    Write-Host "`nTo start services:" -ForegroundColor Yellow
    Write-Host "  cd api-gateway" -ForegroundColor White
    Write-Host "  java -jar target\api-gateway-0.0.1-SNAPSHOT.jar`n" -ForegroundColor White
}
else {
    Write-Host "`nSome services failed to build:" -ForegroundColor Red
    foreach ($svc in $failed) {
        Write-Host "  - $svc" -ForegroundColor Red
    }
    Write-Host "`nRebuild individually to see errors:" -ForegroundColor Yellow
    Write-Host "  cd [service-name]" -ForegroundColor White
    Write-Host "  ..\mvnw.cmd clean package -DskipTests" -ForegroundColor White
}
