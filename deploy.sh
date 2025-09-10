#!/bin/bash

# 🚀 Truck Signs API - Cloud VM Deployment Script
# Server: 91.99.193.112:8020
# User: tsabanovic

set -e  # Exit on any error

echo "🚀 Starting Truck Signs API Deployment..."
echo "=========================================="

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Check if running as root
if [ "$EUID" -eq 0 ]; then
    print_warning "Running as root. Consider using a non-root user for better security."
fi

# Update system packages
print_status "Updating system packages..."
sudo apt-get update -y

# Install required packages
print_status "Installing required packages..."
sudo apt-get install -y \
    curl \
    wget \
    git \
    unzip \
    software-properties-common \
    apt-transport-https \
    ca-certificates \
    gnupg \
    lsb-release

# Install Docker if not present
if ! command -v docker &> /dev/null; then
    print_status "Installing Docker..."
    
    # Add Docker's official GPG key
    sudo mkdir -p /etc/apt/keyrings
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg | sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg
    
    # Set up the repository
    echo \
        "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
        $(lsb_release -cs) stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null
    
    # Install Docker Engine
    sudo apt-get update -y
    sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
    
    # Add current user to docker group
    sudo usermod -aG docker $USER
    
    print_success "Docker installed successfully!"
else
    print_success "Docker is already installed."
fi

# Install Docker Compose if not present
if ! command -v docker-compose &> /dev/null; then
    print_status "Installing Docker Compose..."
    
    # Download and install Docker Compose
    sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
    sudo chmod +x /usr/local/bin/docker-compose
    
    print_success "Docker Compose installed successfully!"
else
    print_success "Docker Compose is already installed."
fi

# Start and enable Docker service
print_status "Starting Docker service..."
sudo systemctl start docker
sudo systemctl enable docker

# Create application directory
APP_DIR="/home/tsabanovic/truck-signs-api"
print_status "Creating application directory: $APP_DIR"
mkdir -p $APP_DIR
cd $APP_DIR

# Clone or update repository
if [ -d ".git" ]; then
    print_status "Updating existing repository..."
    git pull origin feature/meine-aenderungen
else
    print_status "Cloning repository..."
    git clone -b feature/meine-aenderungen https://github.com/ttariik/truck_signs_api.git .
fi

# Copy environment file
if [ ! -f ".env" ]; then
    print_status "Creating environment file..."
    cp env.example .env
    
    print_warning "Please edit .env file with your configuration:"
    print_warning "nano .env"
    
    # Set default values for cloud deployment
    sed -i 's/DB_HOST=db/DB_HOST=db/' .env
    sed -i 's/CURRENT_ADMIN_DOMAIN=localhost:8020/CURRENT_ADMIN_DOMAIN=91.99.193.112:8020/' .env
fi

# Configure firewall for port 8020
print_status "Configuring firewall for port 8020..."
if command -v ufw &> /dev/null; then
    sudo ufw allow 8020/tcp
    print_success "UFW rule added for port 8020"
elif command -v firewall-cmd &> /dev/null; then
    sudo firewall-cmd --permanent --add-port=8020/tcp
    sudo firewall-cmd --reload
    print_success "Firewall rule added for port 8020"
else
    print_warning "No firewall detected. Make sure port 8020 is accessible."
fi

# Stop existing containers if running
print_status "Stopping existing containers..."
docker-compose down || true

# Build and start containers
print_status "Building and starting containers..."
docker-compose build --no-cache
docker-compose up -d

# Wait for containers to start
print_status "Waiting for containers to start..."
sleep 15

# Check container status
print_status "Checking container status..."
docker-compose ps

# Test application
print_status "Testing application..."
if curl -f -s http://localhost:8020/admin/ > /dev/null; then
    print_success "Application is running successfully!"
else
    print_warning "Application may still be starting. Check logs with: docker-compose logs"
fi

# Show logs
print_status "Recent application logs:"
docker-compose logs --tail=20

echo ""
echo "=========================================="
print_success "🎉 Deployment completed!"
echo ""
echo "📍 Your application is available at:"
echo "   🌐 http://91.99.193.112:8020"
echo "   🔧 Admin: http://91.99.193.112:8020/admin"
echo ""
echo "📋 Default admin credentials:"
echo "   👤 Username: admin"
echo "   🔑 Password: admin123"
echo ""
echo "🔧 Useful commands:"
echo "   📊 Check status: docker-compose ps"
echo "   📝 View logs: docker-compose logs -f"
echo "   🔄 Restart: docker-compose restart"
echo "   ⏹️  Stop: docker-compose down"
echo "   🆙 Update: git pull && docker-compose up --build -d"
echo ""
print_warning "Remember to:"
print_warning "1. Change default admin password"
print_warning "2. Configure your domain in .env file"
print_warning "3. Set up SSL certificate for production"
echo "=========================================="
