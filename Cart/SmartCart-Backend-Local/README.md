# SmartCart-Backend-Local

A complete microservices backend for Smart Shopping Cart application, designed to run locally on Windows with Java 17 and Docker MySQL.

## 🏗️ Architecture

**6 Microservices**:

| Service | Port | Database | Purpose |
|---------|------|----------|---------|
| API Gateway | 3200 | - | Unified routing to all services |
| Customer Service | 4000 | smartcartdb_customer | Authentication & JWT |
| User Service | 6000 | smartcartdb_user | User profiles with RFID |
| Product Service | 5000 | smartcartdb_product | Product catalog |
| Cart Service | 7000 | smartcartdb_cart | Shopping cart |
| Bill Service | 8000 | smartcartdb_bill | Billing & checkout |

## 🚀 First-Time Setup (After Cloning from GitHub)

### 1. Prerequisites

Before starting, ensure you have:

- **Java 17** (JDK 17 or later)
  ```powershell
  java -version  # Should show version 17+
  ```

- **Docker Desktop** (for MySQL)
  - Download from: https://www.docker.com/products/docker-desktop
  - Must be running before starting services

- **Git** (to clone the repository)
  ```powershell
  git --version
  ```

- **Windows PowerShell** or **PowerShell Core**

### 2. Clone the Repository

```powershell
git clone <your-github-repo-url>
cd SmartCart-Backend-Local
```

### 3. Start MySQL Database

Create and start MySQL container:

```powershell
docker run -d --name smart-shopping-mysql `
  -p 3306:3306 `
  -e MYSQL_ROOT_PASSWORD=root `
  -e MYSQL_ROOT_HOST=% `
  mysql:8.0 --default-authentication-plugin=mysql_native_password
```

Verify MySQL is running:
```powershell
docker ps | findstr mysql
```

> **Note**: The databases (`smartcartdb_customer`, `smartcartdb_user`, etc.) will be created automatically when services start for the first time.

### 4. Build All Services

```powershell
.\build-all.ps1
```

This will build all 6 microservices. Expected output: `BUILD SUCCESS` for each service.

### 5. Start All Services

**Option A: Separate Windows (Recommended for Development)**
```powershell
.\start-all.ps1
```
This opens each service in its own PowerShell window for easy monitoring.

**Option B: Background Jobs**
```powershell
.\start-all-background.ps1
```

### 6. Verify Services are Running

Test the API Gateway:
```powershell
curl http://localhost:3200/api/products
```

Expected: Empty array `[]` (no products yet)

## 📡 API Gateway Routes

Access all services through `http://localhost:3200`:

- `http://localhost:3200/customer/**` → Customer Service
- `http://localhost:3200/users/**` → User Service  
- `http://localhost:3200/products/**` → Product Service
- `http://localhost:3200/cart/**` → Cart Service
- `http://localhost:3200/bills/**` → Bill Service

## 📚 Service Endpoints

### Customer Service (Port 4000)
JWT authentication and customer management

- `POST /customer/auth/register` - Register new customer
- `POST /customer/auth/login` - Login (returns JWT token)
- `GET /customer/profile` - Get profile (requires JWT)

### User Service (Port 6000)
User CRUD with RFID tag management

- `POST /users` - Create user
- `GET /users` - Get all users
- `GET /users/{id}` - Get user by ID
- `GET /users/rfid/{rfidTag}` - Get user by RFID tag
- `PUT /users/{id}` - Update user
- `DELETE /users/{id}` - Delete user

### Product Service (Port 5000)
Product catalog with price and stock tracking

- `POST /products` - Create product
- `GET /products` - Get all products
- `GET /products/{id}` - Get product by ID
- `GET /products/rfid/{rfidTag}` - Get product by RFID
- `PUT /products/{id}` - Update product
- `DELETE /products/{id}` - Delete product

### Cart Service (Port 7000)
Shopping cart operations

- `POST /cart` - Create cart
- `GET /cart` - Get all carts
- `GET /cart/{id}` - Get cart by ID
- `DELETE /cart/{id}` - Delete cart

### Bill Service (Port 8000)
Billing and checkout

- `POST /bills` - Create bill
- `GET /bills` - Get all bills
- `GET /bills/{id}` - Get bill by ID
- `DELETE /bills/{id}` - Delete bill

## 🛠️ Technology Stack

- **Spring Boot** 3.2.5
- **Java** 17
- **MySQL** 8.0 (Docker)
- **Spring Cloud Gateway**
- **Spring Data JPA**
- **Spring Security & JWT**
- **Maven**

## 📋 Testing

See [TESTING_GUIDE.md](TESTING_GUIDE.md) for detailed API examples.

Quick test:
```powershell
# Register a customer
curl -X POST http://localhost:4000/customer/auth/register `
  -H "Content-Type: application/json" `
  -d '{"username":"test","email":"test@example.com","password":"pass123","firstName":"Test","lastName":"User"}'
```

## 🗂️ Project Structure

```
SmartCart-Backend-Local/
├── api-gateway/          # Port 3200 - Routes all requests
├── customer-service/     # Port 4000 - Authentication
├── user-service/         # Port 6000 - User management
├── product-service/      # Port 5000 - Products
├── cart-service/         # Port 7000 - Shopping cart
├── bill-service/         # Port 8000 - Billing
├── mvnw.cmd             # Maven wrapper (Windows)
├── build-all.ps1        # Build script
├── start-all.ps1        # Start script
├── TESTING_GUIDE.md     # API testing examples
├── QUICKSTART.md        # Quick reference
└── README.md
```

## 🔧 Configuration

**MySQL Connection** (all services):
- Host: `localhost:3306`
- Username: `root`
- Password: `root`
- Databases auto-created on startup

**JWT** (customer-service):
- Token expiration: 24 hours
- Secret key configured in application.properties

## ✅ Features

- RESTful APIs for all services
- JWT authentication
- MySQL persistence (auto-create databases)
- API Gateway routing with CORS
- Spring Boot 3.2.5 + Java 17
- Maven wrapper included (no Maven installation needed)
- No complex dependencies (gRPC, Kafka, MQTT removed for simplicity)

## 🚨 Troubleshooting

### MySQL Connection Failed

**Error**: `Access denied for user 'root'@'172.20.0.1'`

**Solution**: Grant remote access
```powershell
docker exec -it smart-shopping-mysql mysql -uroot -proot -e "CREATE USER IF NOT EXISTS 'root'@'%' IDENTIFIED BY 'root'; GRANT ALL PRIVILEGES ON *.* TO 'root'@'%' WITH GRANT OPTION; FLUSH PRIVILEGES;"
```

See [fix-mysql.md](fix-mysql.md) for detailed MySQL troubleshooting.

### Missing JAR Files

**Error**: `Unable to access jarfile target\[service]-0.0.1-SNAPSHOT.jar`

**Solution**: Rebuild the service
```powershell
cd [service-name]
..\mvnw.cmd clean package -DskipTests
```

### Port Already in Use

**Solution**: Change `server.port` in service's `application.properties`

### MySQL Container Not Running

```powershell
docker ps | findstr mysql
docker start smart-shopping-mysql
```

### Build Errors

```powershell
cd [service-name]
..\mvnw.cmd clean package -DskipTests
```

## 🔄 Stopping Services

**If started with start-all.ps1**: Close each PowerShell window

**If started with start-all-background.ps1**:
```powershell
.\stop-all.ps1
```

Or manually:
```powershell
Get-Process -Name java | Stop-Process
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📝 License

Educational and local development purposes.

## 📞 Support

For issues and questions:
- Check [TESTING_GUIDE.md](TESTING_GUIDE.md) for API usage
- Review [fix-mysql.md](fix-mysql.md) for MySQL issues
- Check existing GitHub Issues

## 🎯 Recommended Next Steps

1. ✅ Clone and setup (you're here!)
2. 📚 Read [TESTING_GUIDE.md](TESTING_GUIDE.md)
3. 🧪 Test APIs with the examples provided
4. 🔧 Customize services for your use case
5. 🚀 Deploy to cloud (AWS, Azure, GCP) when ready
