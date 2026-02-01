# Quick Start Guide - SmartCart Backend

## One-Command Startup (Recommended)

### Start All Services
```powershell
.\start-all.ps1
```

This will:
1. ✅ Check MySQL Docker is running
2. ✅ Start API Gateway first (Port 3200)
3. ✅ Wait 15 seconds for gateway to initialize
4. ✅ Start all 5 backend services in separate windows
5. ✅ Each service opens in its own PowerShell window

**Result:** 6 PowerShell windows (one per service)

### Stop All Services
```powershell
.\stop-all.ps1
```

Or simply close all PowerShell windows.

## Alternative: Background Mode

### Start in Background (Single Terminal)
```powershell
.\start-all-background.ps1
```

Services run as PowerShell background jobs.

**Manage Background Jobs:**
```powershell
# View all jobs
Get-Job

# Check output
Receive-Job -Id 1 -Keep

# Stop all jobs
Get-Job | Stop-Job
Get-Job | Remove-Job
```

## Build First Time

Before starting, build all services:
```powershell
.\build-all.ps1
```

## Service Ports

| Service | Direct Port | Via Gateway |
|---------|-------------|-------------|
| API Gateway | 3200 | - |
| Customer | 4000 | /customer/** |
| User | 6000 | /users/** |
| Product | 5000 | /products/** |
| Cart | 7000 | /cart/** |
| Bill | 8000 | /bills/** |

## Test APIs

**Via API Gateway (Recommended):**
```powershell
# Register customer
curl -X POST http://localhost:3200/customer/auth/register `
  -H "Content-Type: application/json" `
  -d '{"username":"test","email":"test@test.com","password":"test123","firstName":"Test","lastName":"User"}'

# Create user
curl -X POST http://localhost:3200/users `
  -H "Content-Type: application/json" `
  -d '{"email":"user@test.com","name":"User One","rfidTag":"RFID001","phone":"+1234567890"}'

# Create product
curl -X POST http://localhost:3200/products `
  -H "Content-Type: application/json" `
  -d '{"rfidTag":"PROD001","name":"Test Product","price":19.99,"stockQuantity":100}'
```

See [TESTING_GUIDE.md](TESTING_GUIDE.md) for complete examples.

## Troubleshooting

**MySQL not running:**
```powershell
docker start smart-shopping-mysql
```

**Port already in use:**
Edit service's `application.properties` and change `server.port`

**Service won't start:**
Check logs in the service's PowerShell window

## Scripts Summary

| Script | Purpose |
|--------|---------|
| `build-all.ps1` | Build all 6 services |
| `start-all.ps1` | Start all services (separate windows) |
| `start-all-background.ps1` | Start as background jobs |
| `stop-all.ps1` | Stop all running services |
