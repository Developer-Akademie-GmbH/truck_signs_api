<div align="center">

![Truck Signs Logo](./screenshots/Truck_Signs_logo.png)

# 🚛 Truck Signs API

### *Professional Vinyl & Lettering E-Commerce Platform*

[![Python](https://img.shields.io/badge/Python-3.9+-3776ab?style=for-the-badge&logo=python&logoColor=white)](https://python.org)
[![Django](https://img.shields.io/badge/Django-2.2.8-092e20?style=for-the-badge&logo=django&logoColor=white)](https://djangoproject.com)
[![DRF](https://img.shields.io/badge/Django_REST-3.12.4-red?style=for-the-badge&logo=django&logoColor=white)](https://django-rest-framework.org)
[![PostgreSQL](https://img.shields.io/badge/PostgreSQL-13-336791?style=for-the-badge&logo=postgresql&logoColor=white)](https://postgresql.org)
[![Docker](https://img.shields.io/badge/Docker-Ready-2496ed?style=for-the-badge&logo=docker&logoColor=white)](https://docker.com)
[![Stripe](https://img.shields.io/badge/Stripe-Integrated-635bff?style=for-the-badge&logo=stripe&logoColor=white)](https://stripe.com)

---

*A comprehensive REST API for managing custom truck vinyl signs, lettering services, and e-commerce operations with integrated payment processing.*

[🚀 Quick Start](#-quick-start) • [📖 Documentation](#-api-documentation) • [🐳 Docker Setup](#-docker-deployment) • [🖼️ Screenshots](#-screenshots)

</div>

---

## ✨ Features

<div align="center">
<table>
<tr>
<td align="center" width="33%">

### 🎨 **Custom Design Engine**
Advanced vinyl customization system with logo integration and dynamic lettering options

</td>
<td align="center" width="33%">

### 💳 **Payment Processing**
Secure Stripe integration with order management and automated invoice generation

</td>
<td align="center" width="33%">

### ⚡ **RESTful API**
Comprehensive REST endpoints with Django REST Framework and detailed documentation

</td>
</tr>
<tr>
<td align="center" width="33%">

### 📱 **Responsive Admin**
Mobile-optimized Django admin panel for complete business management

</td>
<td align="center" width="33%">

### 🔒 **Enterprise Security**
Production-ready security features with environment-based configuration

</td>
<td align="center" width="33%">

### 🐳 **Docker Ready**
Complete containerization with PostgreSQL and automated deployment scripts

</td>
</tr>
</table>
</div>

---

## 🚀 Quick Start

### Prerequisites

- **Docker & Docker Compose** (Recommended)
- **Python 3.9+** (For local development)
- **PostgreSQL 13+** (If running locally)

### ⚡ One-Command Setup

```bash
# Clone the repository
git clone https://github.com/your-username/truck-signs-api.git
cd truck-signs-api

# Start with Docker (Recommended)
docker-compose up --build -d

# 🎉 Access your application
# API: http://localhost:8020
# Admin: http://localhost:8020/admin (admin/admin123)
```

### 🔧 Environment Configuration

```bash
# Copy and customize environment variables
cp env.example .env

# Edit .env with your configuration
nano .env
```

---

## 🐳 Docker Deployment

### Production-Ready Setup

```bash
# Build and start all services
docker-compose up --build -d

# Monitor logs
docker-compose logs -f

# Check status
docker-compose ps
```

### Container Architecture

```mermaid
graph TB
    A[🌐 Nginx Proxy] --> B[🐍 Django API]
    B --> C[🐘 PostgreSQL]
    B --> D[☁️ Cloudinary]
    B --> E[💳 Stripe API]
    
    style A fill:#2196F3,stroke:#1976D2,color:#fff
    style B fill:#4CAF50,stroke:#388E3C,color:#fff
    style C fill:#FF9800,stroke:#F57C00,color:#fff
    style D fill:#9C27B0,stroke:#7B1FA2,color:#fff
    style E fill:#673AB7,stroke:#512DA8,color:#fff
```

### Service Configuration

| Service | Port | Description |
|---------|------|-------------|
| **Web API** | `8020` | Django REST Framework API |
| **Database** | `5432` | PostgreSQL Database |
| **Admin Panel** | `8020/admin` | Django Administrative Interface |

---

## 📖 API Documentation

### 🛣️ Core Endpoints

<details>
<summary><b>🏷️ Product Management</b></summary>

```bash
GET    /truck-signs/categories/           # List all categories
GET    /truck-signs/products/             # List all products
GET    /truck-signs/product-detail/{id}/  # Product details
GET    /truck-signs/product-color/        # Available colors
POST   /truck-signs/upload-customer-image/ # Upload custom designs
```

</details>

<details>
<summary><b>🛒 Order & Payment</b></summary>

```bash
POST   /truck-signs/order/{id}/create/    # Create new order
GET    /truck-signs/order/{id}/retrieve/  # Get order details
POST   /truck-signs/order-payment/{id}/   # Process payment
```

</details>

<details>
<summary><b>💬 Customer Interaction</b></summary>

```bash
GET    /truck-signs/comments/             # List comments
POST   /truck-signs/comment/create/       # Create comment
GET    /truck-signs/truck-logo-list/      # Available logos
```

</details>

### 📊 Response Format

```json
{
  "status": "success",
  "data": {
    "id": 1,
    "name": "Custom Truck Lettering",
    "category": "Truck Logo",
    "price": 89.99,
    "colors": ["Red", "Blue", "White"],
    "created_at": "2023-01-01T00:00:00Z"
  },
  "message": "Product retrieved successfully"
}
```

---

## ⚙️ Configuration

### Environment Variables

<details>
<summary><b>🔐 Required Variables</b></summary>

```bash
# Database Configuration
DB_NAME=trucksigns_db
DB_USER=trucksigns_user
DB_PASSWORD=your_secure_password
DB_HOST=db
DB_PORT=5432

# Django Settings
SECRET_KEY=your_django_secret_key
DJANGO_SETTINGS_MODULE=truck_signs_designs.settings.docker
```

</details>

<details>
<summary><b>🔧 Optional Integrations</b></summary>

```bash
# Cloudinary (Media Storage)
CLOUD_NAME=your_cloudinary_name
CLOUD_API_KEY=your_api_key
CLOUD_API_SECRET=your_api_secret

# Stripe (Payment Processing)
STRIPE_PUBLISHABLE_KEY=pk_test_...
STRIPE_SECRET_KEY=sk_test_...

# Email Configuration
EMAIL_HOST_USER=your_email@domain.com
EMAIL_HOST_PASSWORD=your_email_password
EMAIL_ADMIN=admin@trucksigns.com

# Admin User
DJANGO_SUPERUSER_USERNAME=admin
DJANGO_SUPERUSER_EMAIL=admin@trucksigns.com
DJANGO_SUPERUSER_PASSWORD=secure_admin_password
```

</details>

---

## 🏗️ Architecture

### 📊 Database Schema

```mermaid
erDiagram
    Category ||--o{ Product : contains
    Product ||--o{ ProductVariation : has
    Product ||--o{ Order : ordered
    LetteringItemCategory ||--o{ LetteringItemVariation : defines
    ProductVariation ||--o{ LetteringItemVariation : includes
    Order ||--|| Payment : processes
    
    Category {
        int id PK
        string title
        decimal base_price
        string description
    }
    
    Product {
        int id PK
        string name
        int category_id FK
        decimal price
        string image_url
        boolean active
    }
    
    Order {
        int id PK
        int product_id FK
        string customer_email
        decimal total_amount
        string status
        datetime created_at
    }
```

### 🔄 Request Flow

```mermaid
sequenceDiagram
    participant Client
    participant API
    participant Database
    participant Stripe
    participant Email
    
    Client->>API: Create Order Request
    API->>Database: Validate Product
    Database-->>API: Product Details
    API->>Stripe: Process Payment
    Stripe-->>API: Payment Confirmation
    API->>Database: Save Order
    API->>Email: Send Confirmation
    API-->>Client: Order Success Response
```

---

## 🖼️ Screenshots

### 📱 Mobile Admin Interface

<div align="center">
<table>
<tr>
<td align="center">
<img src="./screenshots/Admin_Panel_View_Mobile.png" width="250" alt="Mobile Admin Dashboard"/>
<br><b>Dashboard Overview</b>
</td>
<td align="center">
<img src="./screenshots/Admin_Panel_View_Mobile_2.png" width="250" alt="Mobile Product Management"/>
<br><b>Product Management</b>
</td>
<td align="center">
<img src="./screenshots/Admin_Panel_View_Mobile_3.png" width="250" alt="Mobile Order Processing"/>
<br><b>Order Processing</b>
</td>
</tr>
</table>
</div>

### 🖥️ Desktop Admin Panel

<div align="center">

![Desktop Admin Dashboard](./screenshots/Admin_Panel_View.png)
*Comprehensive dashboard with real-time analytics*

---

![Product Management Interface](./screenshots/Admin_Panel_View_2.png)
*Advanced product catalog management*

---

![Order Management System](./screenshots/Admin_Panel_View_3.png)
*Complete order processing and tracking*

</div>

### 🎨 Product Showcase

<div align="center">
<table>
<tr>
<td align="center">
<img src="./screenshots/Logo_Grid.png" width="400" alt="Logo Grid"/>
<br><b>Logo Collection</b>
</td>
<td align="center">
<img src="./screenshots/Pricing_Grid.png" width="400" alt="Pricing Grid"/>
<br><b>Pricing Structure</b>
</td>
</tr>
<tr>
<td align="center">
<img src="./screenshots/Logo_Detail.png" width="400" alt="Logo Detail"/>
<br><b>Product Customization</b>
</td>
<td align="center">
<img src="./screenshots/Landing_Website_Mobile.png" width="400" alt="Mobile Landing"/>
<br><b>Mobile Experience</b>
</td>
</tr>
</table>
</div>

---

## 🛠️ Development

### Local Development Setup

```bash
# Create virtual environment
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Setup database
python manage.py migrate
python manage.py createsuperuser

# Run development server
python manage.py runserver
```

### 🧪 Testing

```bash
# Run tests
python manage.py test

# Run with coverage
coverage run --source='.' manage.py test
coverage report
```

### 🔍 Code Quality

```bash
# Format code
black .
isort .

# Lint code
flake8 .
pylint backend/
```

---

## 🚀 Deployment

### Production Checklist

- [ ] Set `DEBUG=False` in production settings
- [ ] Configure proper `ALLOWED_HOSTS`
- [ ] Set up SSL certificates
- [ ] Configure static file serving
- [ ] Set up database backups
- [ ] Configure monitoring and logging
- [ ] Set up environment variables securely

### 🔧 Production Commands

```bash
# Production build
docker-compose -f docker-compose.prod.yml up --build -d

# Database migration
docker-compose exec web python manage.py migrate

# Collect static files
docker-compose exec web python manage.py collectstatic --noinput

# Create superuser
docker-compose exec web python manage.py createsuperuser
```

---

## 📚 Resources

### 🔗 Documentation Links

| Resource | Description | Link |
|----------|-------------|------|
| **Django** | Web framework documentation | [docs.djangoproject.com](https://docs.djangoproject.com) |
| **DRF** | REST framework guide | [django-rest-framework.org](https://django-rest-framework.org) |
| **Docker** | Containerization docs | [docs.docker.com](https://docs.docker.com) |
| **PostgreSQL** | Database documentation | [postgresql.org/docs](https://postgresql.org/docs) |
| **Stripe** | Payment processing API | [stripe.com/docs](https://stripe.com/docs) |

### 🎓 Learning Resources

- [Django Best Practices](https://django-best-practices.readthedocs.io/)
- [REST API Design Guide](https://restfulapi.net/)
- [Docker Best Practices](https://docs.docker.com/develop/best-practices/)
- [PostgreSQL Performance Tuning](https://wiki.postgresql.org/wiki/Performance_Optimization)

---

## 🤝 Contributing

We welcome contributions! Please see our [Contributing Guidelines](CONTRIBUTING.md) for details.

### 🐛 Bug Reports

Found a bug? Please create an issue with:
- Clear description of the problem
- Steps to reproduce
- Expected vs actual behavior
- Environment details

### 💡 Feature Requests

Have an idea? We'd love to hear it! Open an issue with:
- Feature description
- Use case explanation
- Implementation suggestions

---

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🙏 Acknowledgments

- **Django Community** for the excellent framework
- **Stripe** for reliable payment processing
- **Docker** for containerization technology
- **PostgreSQL** for robust database solutions

---

<div align="center">

### 🌟 Star this repository if you find it helpful!

**Made with ❤️ for the trucking industry**

[⬆️ Back to Top](#-truck-signs-api)

</div>