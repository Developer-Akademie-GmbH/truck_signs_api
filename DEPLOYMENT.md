# 🚀 Cloud VM Deployment Guide

## Server Information
- **IP**: 91.99.193.112
- **Port**: 8020
- **User**: tsabanovic

## 📋 Quick Deployment Steps

### Option 1: Automated Deployment (Recommended)

1. **SSH into your server:**
   ```bash
   ssh tsabanovic@91.99.193.112
   ```

2. **Download and run deployment script:**
   ```bash
   curl -fsSL https://raw.githubusercontent.com/ttariik/truck_signs_api/feature/meine-aenderungen/deploy.sh -o deploy.sh
   chmod +x deploy.sh
   ./deploy.sh
   ```

### Option 2: Manual Deployment

1. **SSH into your server:**
   ```bash
   ssh tsabanovic@91.99.193.112
   ```

2. **Update system and install Docker:**
   ```bash
   sudo apt-get update -y
   sudo apt-get install -y docker.io docker-compose git
   sudo systemctl start docker
   sudo systemctl enable docker
   sudo usermod -aG docker $USER
   ```

3. **Clone the repository:**
   ```bash
   mkdir -p ~/truck-signs-api
   cd ~/truck-signs-api
   git clone -b feature/meine-aenderungen https://github.com/ttariik/truck_signs_api.git .
   ```

4. **Configure environment:**
   ```bash
   cp env.example .env
   nano .env  # Edit with your settings
   ```

5. **Configure firewall:**
   ```bash
   sudo ufw allow 8020/tcp
   ```

6. **Deploy application:**
   ```bash
   docker-compose build
   docker-compose up -d
   ```

## 🔧 Environment Configuration

Edit `.env` file with your settings:

```bash
# Database
DB_NAME=trucksigns_db
DB_USER=trucksigns_user
DB_PASSWORD=your_secure_password_here

# Django
SECRET_KEY=your_very_secure_secret_key_here
CURRENT_ADMIN_DOMAIN=91.99.193.112:8020
ALLOWED_HOSTS=91.99.193.112,localhost,127.0.0.1

# Admin User
DJANGO_SUPERUSER_USERNAME=admin
DJANGO_SUPERUSER_EMAIL=admin@yourdomain.com
DJANGO_SUPERUSER_PASSWORD=your_secure_password

# Optional: Cloudinary
CLOUD_NAME=your_cloudinary_name
CLOUD_API_KEY=your_cloudinary_key
CLOUD_API_SECRET=your_cloudinary_secret

# Optional: Stripe
STRIPE_PUBLISHABLE_KEY=pk_test_...
STRIPE_SECRET_KEY=sk_test_...

# Optional: Email
EMAIL_HOST_USER=your_email@domain.com
EMAIL_HOST_PASSWORD=your_email_password
```

## 🌐 Access Your Application

After deployment, your application will be available at:

- **Main API**: http://91.99.193.112:8020
- **Admin Panel**: http://91.99.193.112:8020/admin
- **API Endpoints**: http://91.99.193.112:8020/truck-signs/

### Default Admin Credentials
- **Username**: admin
- **Password**: admin123 (change this immediately!)

## 📊 Management Commands

### Check Status
```bash
docker-compose ps
docker-compose logs -f
```

### Restart Services
```bash
docker-compose restart
```

### Stop Services
```bash
docker-compose down
```

### Update Application
```bash
git pull origin feature/meine-aenderungen
docker-compose build --no-cache
docker-compose up -d
```

### Database Management
```bash
# Create database backup
docker-compose exec db pg_dump -U trucksigns_user trucksigns_db > backup.sql

# Restore database
docker-compose exec -T db psql -U trucksigns_user trucksigns_db < backup.sql

# Access database shell
docker-compose exec db psql -U trucksigns_user trucksigns_db
```

### View Logs
```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f web
docker-compose logs -f db

# Last 50 lines
docker-compose logs --tail=50
```

## 🔒 Security Checklist

- [ ] Change default admin password
- [ ] Set strong SECRET_KEY in .env
- [ ] Configure proper ALLOWED_HOSTS
- [ ] Set up SSL certificate (recommended)
- [ ] Configure firewall properly
- [ ] Regular database backups
- [ ] Monitor logs for suspicious activity

## 🚨 Troubleshooting

### Container won't start
```bash
# Check logs
docker-compose logs web

# Rebuild containers
docker-compose build --no-cache
docker-compose up -d
```

### Database connection issues
```bash
# Check database container
docker-compose logs db

# Restart database
docker-compose restart db
```

### Port 8020 not accessible
```bash
# Check if port is open
sudo netstat -tlnp | grep :8020

# Configure firewall
sudo ufw allow 8020/tcp
sudo ufw status
```

### Application errors
```bash
# Check application logs
docker-compose logs web

# Access container shell
docker-compose exec web bash

# Run Django commands
docker-compose exec web python manage.py check
docker-compose exec web python manage.py migrate
```

## 📈 Production Optimization

### Use Production Docker Compose
```bash
# Use production configuration
docker-compose -f docker-compose.prod.yml up -d

# With Nginx (optional)
docker-compose -f docker-compose.prod.yml --profile nginx up -d
```

### Set up SSL with Let's Encrypt
```bash
# Install certbot
sudo apt-get install certbot

# Get certificate
sudo certbot certonly --standalone -d yourdomain.com

# Configure Nginx with SSL
# Edit nginx.conf to include SSL configuration
```

### Monitor Resources
```bash
# Check resource usage
docker stats

# Check disk usage
df -h
docker system df
```

## 🔄 Updates

To update your application:

1. **Pull latest changes:**
   ```bash
   git pull origin feature/meine-aenderungen
   ```

2. **Rebuild and restart:**
   ```bash
   docker-compose build --no-cache
   docker-compose up -d
   ```

3. **Run migrations if needed:**
   ```bash
   docker-compose exec web python manage.py migrate
   ```

## 📞 Support

If you encounter issues:

1. Check the logs: `docker-compose logs -f`
2. Verify environment variables in `.env`
3. Ensure all ports are accessible
4. Check Docker and Docker Compose versions

For more help, refer to the main README.md file.
