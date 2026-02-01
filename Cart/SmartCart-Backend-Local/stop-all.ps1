# SmartCart Backend - Stop All Services
# Stops all running Java services

Write-Host "Stopping all SmartCart services..." -ForegroundColor Yellow

# Find and stop all java processes running SmartCart services
$processes = Get-Process -Name java -ErrorAction SilentlyContinue | Where-Object {
    $_.MainWindowTitle -like "*smartcart*" -or 
    $_.CommandLine -like "*customer-service*" -or
    $_.CommandLine -like "*user-service*" -or
    $_.CommandLine -like "*product-service*" -or
    $_.CommandLine -like "*cart-service*" -or
    $_.CommandLine -like "*bill-service*" -or
    $_.CommandLine -like "*api-gateway*"
}

if ($processes) {
    $processes | Stop-Process -Force
    Write-Host "Stopped $($processes.Count) service(s)" -ForegroundColor Green
}
else {
    Write-Host "No SmartCart services found running" -ForegroundColor Yellow
}
