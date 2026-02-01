# SmartCart Backend - Start All Services
# Starts API Gateway first, then all backend services in separate windows

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "SmartCart Backend - Starting All Services" -ForegroundColor Cyan
Write-Host "======================================`n" -ForegroundColor Cyan

# Check Docker MySQL
Write-Host "Checking Docker MySQL container..." -ForegroundColor Yellow
$dockerRunning = docker ps --filter "name=smart-shopping-mysql" --format "{{.Names}}" 2>$null
if ($dockerRunning -ne "smart-shopping-mysql") {
    Write-Host "WARNING: MySQL Docker container not running!" -ForegroundColor Red
    Write-Host "Please start MySQL container first:" -ForegroundColor Yellow
    Write-Host "  docker start smart-shopping-mysql`n" -ForegroundColor White
    $continue = Read-Host "Continue anyway? (y/n)"
    if ($continue -ne "y") {
        exit 1
    }
}
else {
    Write-Host "MySQL container is running`n" -ForegroundColor Green
}

# Start API Gateway first
Write-Host "Starting API Gateway (Port 3200)..." -ForegroundColor Cyan
Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\api-gateway'; Write-Host 'API Gateway - Port 3200' -ForegroundColor Green; java -jar target\api-gateway-0.0.1-SNAPSHOT.jar"

# Wait for API Gateway to initialize
Write-Host "Waiting 15 seconds for API Gateway to start...`n" -ForegroundColor Yellow
Start-Sleep -Seconds 15

# Start backend services
$services = @(
    @{Name = "Customer Service"; Port = 4000; Dir = "customer-service" },
    @{Name = "User Service"; Port = 6000; Dir = "user-service" },
    @{Name = "Product Service"; Port = 5000; Dir = "product-service" },
    @{Name = "Cart Service"; Port = 7000; Dir = "cart-service" },
    @{Name = "Bill Service"; Port = 8000; Dir = "bill-service" }
)

foreach ($service in $services) {
    Write-Host "Starting $($service.Name) (Port $($service.Port))..." -ForegroundColor Cyan
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\$($service.Dir)'; Write-Host '$($service.Name) - Port $($service.Port)' -ForegroundColor Green; java -jar target\$($service.Dir)-0.0.1-SNAPSHOT.jar"
    Start-Sleep -Seconds 2
}

Write-Host "`n======================================" -ForegroundColor Cyan
Write-Host "All Services Started!" -ForegroundColor Green
Write-Host "======================================`n" -ForegroundColor Cyan

Write-Host "Services running in separate windows:" -ForegroundColor Yellow
Write-Host "  - API Gateway:      http://localhost:3200" -ForegroundColor White
Write-Host "  - Customer Service: http://localhost:4000" -ForegroundColor White
Write-Host "  - User Service:     http://localhost:6000" -ForegroundColor White
Write-Host "  - Product Service:  http://localhost:5000" -ForegroundColor White
Write-Host "  - Cart Service:     http://localhost:7000" -ForegroundColor White
Write-Host "  - Bill Service:     http://localhost:8000" -ForegroundColor White

Write-Host "`nAccess all services through API Gateway:" -ForegroundColor Yellow
Write-Host "  http://localhost:3200/customer/**" -ForegroundColor White
Write-Host "  http://localhost:3200/users/**" -ForegroundColor White
Write-Host "  http://localhost:3200/products/**" -ForegroundColor White

Write-Host "`nTo stop all services, close all PowerShell windows." -ForegroundColor Yellow
Write-Host "`nPress any key to exit this window..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
