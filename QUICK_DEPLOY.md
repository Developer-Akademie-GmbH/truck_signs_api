# 🚀 Quick Deploy to Cloud VM

## Server: 91.99.193.112:8020

### 📋 Simple 3-Step Deployment

#### Step 1: SSH to your server
```bash
ssh tsabanovic@91.99.193.112
```

#### Step 2: Run the auto-deployment script
```bash
curl -fsSL https://raw.githubusercontent.com/ttariik/truck_signs_api/feature/meine-aenderungen/deploy.sh -o deploy.sh
chmod +x deploy.sh
./deploy.sh
```

#### Step 3: Access your app
- **Website**: http://91.99.193.112:8020
- **Admin**: http://91.99.193.112:8020/admin
- **Login**: admin / admin123

### 🔧 Alternative: Manual Commands

If the auto-script doesn't work, run these commands on your server:

```bash
# Update system
sudo apt-get update -y

# Install Docker
sudo apt-get install -y docker.io docker-compose git
sudo systemctl start docker
sudo usermod -aG docker $USER

# Clone project
git clone -b feature/meine-aenderungen https://github.com/ttariik/truck_signs_api.git
cd truck_signs_api

# Setup environment
cp env.example .env

# Open firewall
sudo ufw allow 8020/tcp

# Deploy
docker-compose build
docker-compose up -d
```

### ✅ Verify Deployment

Check if everything is running:
```bash
docker-compose ps
curl http://localhost:8020/admin/
```

### 🔄 Management Commands

```bash
# View logs
docker-compose logs -f

# Restart
docker-compose restart

# Stop
docker-compose down

# Update
git pull && docker-compose up --build -d
```

That's it! Your Truck Signs API should now be live at **http://91.99.193.112:8020** 🎉
