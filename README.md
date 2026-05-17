# E-Commerce Platform - Spring Boot & Angular

A complete e-commerce platform built with **Spring Boot** (backend) and **Angular** (frontend) with PostgreSQL database and Docker support.

## 📋 Features

✅ Product Catalog & Management
✅ Shopping Cart & Checkout
✅ Order Management System
✅ User Authentication Ready
✅ RESTful API
✅ Responsive UI with Bootstrap
✅ Docker & Docker Compose Setup
✅ Nginx Reverse Proxy
✅ PostgreSQL Database

## 🏗️ Project Structure

```
ecommerce-project/
├── backend-api/              # Spring Boot REST API
│   ├── src/main/java/
│   │   └── com/ecommerce/
│   │       ├── entity/       # JPA entities
│   │       ├── repository/   # Data repositories
│   │       ├── service/      # Business logic
│   │       ├── controller/   # REST endpoints
│   │       └── dto/          # Data transfer objects
│   ├── pom.xml
│   └── Dockerfile
├── frontend/                 # Angular application
│   ├── src/
│   │   ├── app/
│   │   │   ├── components/   # Angular components
│   │   │   ├── services/     # Angular services
│   │   │   └── app.routes.ts # Routing config
│   │   ├── index.html
│   │   └── styles.scss
│   ├── package.json
│   └── Dockerfile
├── infrastructure/           # Docker configuration
│   ├── docker-compose.yml
│   ├── init.sql             # Database initialization
│   └── nginx/
│       └── default.conf     # Nginx reverse proxy
├── jenkins/                 # CI/CD configuration
└── README.md
```

## 🚀 Quick Start

### Prerequisites
- Docker & Docker Compose
- Java 21 (for local development)
- Node.js 20+ (for local development)
- Maven 3.9+ (for local development)

### Using Docker Compose (Recommended)

```bash
# Navigate to infrastructure directory
cd infrastructure

# Start all services
docker-compose up -d

# Access the application
# Frontend: http://localhost:4200
# Backend API: http://localhost:8080
# Nginx Proxy: http://localhost:80
```

### Local Development

#### Backend Setup
```bash
cd backend-api

# Update application.properties with your database credentials
# Then run:
./mvnw spring-boot:run
```

#### Frontend Setup
```bash
cd frontend

# Install dependencies
npm install

# Start development server
npm start

# Application runs on http://localhost:4200
```

## 📊 Database Schema

### Tables
- **users** - User accounts and profiles
- **products** - Product catalog
- **carts** - Shopping carts
- **cart_items** - Items in shopping carts
- **orders** - Customer orders
- **order_items** - Items in orders

### Initial Data
Sample users and products are inserted via `init.sql` for **development only**.
**⚠️ Change all default passwords before deploying to production.**
- Sample admin and customer users
- 5 sample electronic products

### Environment Setup
Before running, create `.env` from `.env.example`:
```bash
cd infrastructure
cp .env.example .env
# แก้ค่าใน .env ก่อนรัน docker-compose
```

## 🔌 API Endpoints

### Products
- `GET /api/products` - Get all products
- `GET /api/products/{id}` - Get product by ID
- `GET /api/products/category/{category}` - Get products by category
- `GET /api/products/search?q={term}` - Search products
- `POST /api/products` - Create product
- `PUT /api/products/{id}` - Update product
- `DELETE /api/products/{id}` - Delete product

### Cart
- `GET /api/cart/{userId}` - Get user's cart
- `POST /api/cart/{userId}/add?productId={id}&quantity={qty}` - Add to cart
- `DELETE /api/cart/{userId}/remove/{productId}` - Remove from cart
- `PUT /api/cart/{userId}/item/{productId}?quantity={qty}` - Update cart item
- `DELETE /api/cart/{userId}/clear` - Clear cart

### Orders
- `POST /api/orders/user/{userId}` - Create order
- `GET /api/orders/{id}` - Get order by ID
- `GET /api/orders/user/{userId}` - Get user's orders
- `PUT /api/orders/{id}/status?status={status}` - Update order status
- `PUT /api/orders/{id}/cancel` - Cancel order

## 🛠️ Technologies Used

### Backend
- **Spring Boot 3.5** - Framework
- **Spring Data JPA** - ORM
- **PostgreSQL** - Database
- **Maven** - Build tool
- **Lombok** - Reduce boilerplate
- **MapStruct** - DTO mapping

### Frontend
- **Angular 18** - Framework
- **TypeScript** - Language
- **Bootstrap 5** - CSS framework
- **RxJS** - Reactive programming
- **Angular Router** - Routing

### DevOps
- **Docker** - Containerization
- **Docker Compose** - Orchestration
- **Nginx** - Reverse proxy
- **PostgreSQL** - Database

## 📝 Configuration

### Database Configuration
Edit `backend-api/src/main/resources/application.properties`:
```properties
spring.datasource.url=jdbc:postgresql://localhost:5432/ecommerce_db
spring.datasource.username=postgres
spring.datasource.password=postgres
```

### API Base URL
Edit `frontend/src/app/services/api.service.ts`:
```typescript
private apiUrl = 'http://localhost:8080/api';
```

## 🧪 Testing

Run backend tests:
```bash
cd backend-api
./mvnw test
```

Run frontend tests:
```bash
cd frontend
npm test
```

## 🐛 Troubleshooting

### Port Already in Use
```bash
# Change ports in docker-compose.yml or kill existing processes
# For macOS/Linux:
lsof -i :8080
kill -9 <PID>
```

### Database Connection Issues
```bash
# Check if PostgreSQL container is running
docker ps

# View logs
docker logs ecommerce-postgres
```

### Frontend Can't Reach Backend
- Ensure backend is running on port 8080
- Check CORS configuration in backend
- Verify API URL in `api.service.ts`

## 📚 Additional Documentation

### Development Guidelines
- Follow REST API best practices
- Use DTOs for API responses
- Implement proper error handling
- Add unit tests for new features

### Deployment
For production deployment:
1. Update environment variables
2. Build Docker images
3. Use docker-compose.prod.yml
4. Configure SSL certificates for Nginx
5. Set up CI/CD pipeline with Jenkins

## 🤝 Contributing

1. Create a feature branch
2. Make your changes
3. Test thoroughly
4. Create a pull request

## 📄 License

This project is open source and available under the MIT License.

## 🎯 Future Enhancements

- [ ] User authentication with JWT
- [ ] Payment gateway integration (Stripe/PayPal)
- [ ] Email notifications
- [ ] Product reviews and ratings
- [ ] Admin dashboard
- [ ] Search with Elasticsearch
- [ ] Caching with Redis
- [ ] Microservices architecture
- [ ] GraphQL API
- [ ] Mobile app

## 📞 Support

For issues or questions, please create an issue in the repository.

---

**Happy Coding! 🚀**
