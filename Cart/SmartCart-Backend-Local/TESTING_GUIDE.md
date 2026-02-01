# SmartCart Backend - Testing Guide

Complete API testing guide for all 6 microservices.

## Prerequisites

Ensure MySQL Docker container is running:
```powershell
docker ps | findstr mysql
```

## Testing Through API Gateway (Recommended)

All services accessible via `http://localhost:3200`

### 1. Customer Service - Authentication

**Register:**
```powershell
curl -X POST http://localhost:3200/customer/auth/register `
  -H "Content-Type: application/json" `
  -d '{
    "username": "john_doe",
    "email": "john@example.com",
    "password": "password123",
    "firstName": "John",
    "lastName": "Doe"
  }'
```

**Login:**
```powershell
curl -X POST http://localhost:3200/customer/auth/login `
  -H "Content-Type: application/json" `
  -d '{
    "username": "john_doe",
    "password": "password123"
  }'
```

Save the JWT token from response.

**Access Protected Profile:**
```powershell
curl http://localhost:3200/customer/profile `
  -H "Authorization: Bearer YOUR_JWT_TOKEN"
```

### 2. User Service - User Management

**Create User:**
```powershell
curl -X POST http://localhost:3200/users `
  -H "Content-Type: application/json" `
  -d '{
    "email": "user@example.com",
    "name": "Alice Smith",
    "rfidTag": "RFID12345",
    "phone": "+1234567890"
  }'
```

**Get All Users:**
```powershell
curl http://localhost:3200/users
```

**Get User by RFID:**
```powershell
curl http://localhost:3200/users/rfid/RFID12345
```

**Update User:**
```powershell
curl -X PUT http://localhost:3200/users/1 `
  -H "Content-Type: application/json" `
  -d '{
    "email": "updated@example.com",
    "name": "Alice Johnson",
    "phone": "+0987654321"
  }'
```

**Delete User:**
```powershell
curl -X DELETE http://localhost:3200/users/1
```

### 3. Product Service - Product Catalog

**Create Product:**
```powershell
curl -X POST http://localhost:3200/products `
  -H "Content-Type: application/json" `
  -d '{
    "rfidTag": "PROD001",
    "name": "Apple iPhone 15",
    "description": "Latest smartphone",
    "price": 999.99,
    "stockQuantity": 50
  }'
```

**Get All Products:**
```powershell
curl http://localhost:3200/products
```

**Get Product by RFID:**
```powershell
curl http://localhost:3200/products/rfid/PROD001
```

**Update Product:**
```powershell
curl -X PUT http://localhost:3200/products/1 `
  -H "Content-Type: application/json" `
  -d '{
    "name": "Apple iPhone 15 Pro",
    "price": 1199.99,
    "stockQuantity": 30
  }'
```

## Testing Direct Service Ports

### Customer Service (Port 4000)
```powershell
curl -X POST http://localhost:4000/customer/auth/register `
  -H "Content-Type: application/json" `
  -d '{"username":"test","email":"test@test.com","password":"pass","firstName":"T","lastName":"U"}'
```

### User Service (Port 6000)
```powershell
curl http://localhost:6000/users
```

### Product Service (Port 5000)
```powershell
curl http://localhost:5000/products
```

### Cart Service (Port 7000)
```powershell
curl http://localhost:7000/cart
```

### Bill Service (Port 8000)
```powershell
curl http://localhost:8000/bills
```

## Verify Database

Connect to MySQL:
```powershell
docker exec -it smart-shopping-mysql mysql -uroot -proot
```

Check databases:
```sql
SHOW DATABASES;
USE smartcartdb_customer;
SHOW TABLES;
SELECT * FROM customers;

USE smartcartdb_user;
SELECT * FROM users;

USE smartcartdb_product;
SELECT * FROM products;
```

## Complete Workflow Example

1. **Register Customer:**
```powershell
$response = curl -X POST http://localhost:3200/customer/auth/register `
  -H "Content-Type: application/json" `
  -d '{"username":"shopper1","email":"shopper@cart.com","password":"shop123","firstName":"Shop","lastName":"Per"}' | ConvertFrom-Json
```

2. **Login and Get Token:**
```powershell
$login = curl -X POST http://localhost:3200/customer/auth/login `
  -H "Content-Type: application/json" `
  -d '{"username":"shopper1","password":"shop123"}' | ConvertFrom-Json
$token = $login.token
```

3. **Create User with RFID:**
```powershell
curl -X POST http://localhost:3200/users `
  -H "Content-Type: application/json" `
  -d '{"email":"buyer@example.com","name":"Buyer One","rfidTag":"RFID_BUYER_001","phone":"+1111111111"}'
```

4. **Add Products:**
```powershell
curl -X POST http://localhost:3200/products `
  -H "Content-Type: application/json" `
  -d '{"rfidTag":"MILK001","name":"Whole Milk","price":3.99,"stockQuantity":100}'

curl -X POST http://localhost:3200/products `
  -H "Content-Type: application/json" `
  -d '{"rfidTag":"BREAD001","name":"Wheat Bread","price":2.49,"stockQuantity":50}'
```

5. **View All Products:**
```powershell
curl http://localhost:3200/products
```

## Common Issues

### Service Not Responding
Check if service is running:
```powershell
netstat -ano | findstr :4000
```

### Database Connection Error
Verify MySQL container:
```powershell
docker ps
docker logs smart-shopping-mysql
```

### JWT Token Expired
Re-login to get new token (24-hour expiration)

## Success Criteria

- ✅ Customer registration works
- ✅ Login returns valid JWT token
- ✅ JWT authentication protects endpoints
- ✅ User CRUD operations work
- ✅ Product CRUD operations work
- ✅ RFID tag lookups work
- ✅ Data persists in MySQL
- ✅ API Gateway routes correctly
- ✅ All services accessible through gateway

## Performance Notes

- First request may be slow (database initialization)
- Subsequent requests should be fast (<100ms)
- Each service creates tables automatically on first run
