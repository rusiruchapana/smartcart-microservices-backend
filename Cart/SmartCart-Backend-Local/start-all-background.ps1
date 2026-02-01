# SmartCart Backend - Start All in Background
# Alternative: Starts all services as background jobs in single terminal

Write-Host "Starting all services as background jobs...`n" -ForegroundColor Cyan

# API Gateway first
Write-Host "Starting API Gateway..." -ForegroundColor Yellow
$apiGateway = Start-Job -ScriptBlock {
    Set-Location $using:PWD\api-gateway
    java -jar target\api-gateway-0.0.1-SNAPSHOT.jar
}

Start-Sleep -Seconds 15
Write-Host "API Gateway started`n" -ForegroundColor Green

# Backend services
$services = @("customer-service", "user-service", "product-service", "cart-service", "bill-service")

foreach ($service in $services) {
    Write-Host "Starting $service..." -ForegroundColor Yellow
    Start-Job -ScriptBlock {
        Set-Location $using:PWD\$using:service
        java -jar "target\$using:service-0.0.1-SNAPSHOT.jar"
    } | Out-Null
    Start-Sleep -Seconds 3
}

Write-Host "`nAll services started as background jobs!" -ForegroundColor Green
Write-Host "View jobs: Get-Job" -ForegroundColor Yellow
Write-Host "View output: Receive-Job -Id [ID] -Keep" -ForegroundColor Yellow
Write-Host "Stop all: Get-Job | Stop-Job; Get-Job | Remove-Job" -ForegroundColor Yellow
