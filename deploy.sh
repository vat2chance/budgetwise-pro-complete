#!/bin/bash

# 🚀 BudgetWise Pro - Multi-Platform Deployment Script
# This script automates deployment to multiple platforms

set -e  # Exit on any error

echo "🚀 Starting BudgetWise Pro Multi-Platform Deployment..."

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

# Check if required tools are installed
check_requirements() {
    print_status "Checking deployment requirements..."
    
    # Check Node.js
    if ! command -v node &> /dev/null; then
        print_error "Node.js is not installed. Please install Node.js 18+ first."
        exit 1
    fi
    
    # Check npm
    if ! command -v npm &> /dev/null; then
        print_error "npm is not installed. Please install npm first."
        exit 1
    fi
    
    # Check git
    if ! command -v git &> /dev/null; then
        print_error "git is not installed. Please install git first."
        exit 1
    fi
    
    print_success "All requirements met!"
}

# Deploy Frontend to Vercel
deploy_vercel() {
    print_status "Deploying frontend to Vercel..."
    
    if ! command -v vercel &> /dev/null; then
        print_warning "Vercel CLI not found. Installing..."
        npm install -g vercel
    fi
    
    cd budgetwise-pro
    
    # Check if already logged in
    if ! vercel whoami &> /dev/null; then
        print_warning "Please login to Vercel first: vercel login"
        return 1
    fi
    
    # Deploy to Vercel
    vercel --prod --yes
    
    print_success "Frontend deployed to Vercel!"
    cd ..
}

# Deploy Frontend to Netlify
deploy_netlify() {
    print_status "Deploying frontend to Netlify..."
    
    if ! command -v netlify &> /dev/null; then
        print_warning "Netlify CLI not found. Installing..."
        npm install -g netlify-cli
    fi
    
    cd budgetwise-pro
    
    # Build the project
    print_status "Building Next.js project..."
    npm run build
    
    # Deploy to Netlify
    netlify deploy --prod --dir=.next
    
    print_success "Frontend deployed to Netlify!"
    cd ..
}

# Deploy Backend to Railway
deploy_railway() {
    print_status "Deploying backend to Railway..."
    
    if ! command -v railway &> /dev/null; then
        print_warning "Railway CLI not found. Installing..."
        npm install -g @railway/cli
    fi
    
    cd backend
    
    # Check if already logged in
    if ! railway whoami &> /dev/null; then
        print_warning "Please login to Railway first: railway login"
        return 1
    fi
    
    # Deploy to Railway
    railway up
    
    print_success "Backend deployed to Railway!"
    cd ..
}

# Deploy Backend to Render
deploy_render() {
    print_status "Deploying backend to Render..."
    print_warning "Render deployment requires manual setup in the Render dashboard."
    print_status "Please visit https://render.com and connect your GitHub repository."
    print_status "Use the render.yaml configuration file for automatic setup."
}

# Setup Supabase Database
setup_supabase() {
    print_status "Setting up Supabase database..."
    print_warning "Supabase setup requires manual configuration."
    print_status "Please visit https://supabase.com and:"
    print_status "1. Create a new project"
    print_status "2. Get your connection string"
    print_status "3. Update your backend environment variables"
}

# Setup Environment Variables
setup_env_vars() {
    print_status "Setting up environment variables..."
    
    # Frontend environment template
    if [ ! -f "budgetwise-pro/.env.local" ]; then
        cp budgetwise-pro/env.local.example budgetwise-pro/.env.local
        print_warning "Frontend .env.local created. Please update with your values."
    fi
    
    # Backend environment template
    if [ ! -f "backend/.env" ]; then
        cp backend/env.example backend/.env
        print_warning "Backend .env created. Please update with your values."
    fi
    
    print_success "Environment files created!"
}

# Setup GitHub Actions for CI/CD
setup_github_actions() {
    print_status "Setting up GitHub Actions for CI/CD..."
    
    mkdir -p .github/workflows
    
    cat > .github/workflows/deploy.yml << 'EOF'
name: Deploy to Production
on:
  push:
    branches: [main]
  pull_request:
    branches: [main]

jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Use Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
          cache: 'npm'
      
      - name: Install dependencies (Frontend)
        run: |
          cd budgetwise-pro
          npm ci
      
      - name: Install dependencies (Backend)
        run: |
          cd backend
          npm ci
      
      - name: Run tests (Frontend)
        run: |
          cd budgetwise-pro
          npm test
      
      - name: Run tests (Backend)
        run: |
          cd backend
          npm test

  deploy-frontend:
    needs: test
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/main'
    steps:
      - uses: actions/checkout@v3
      - name: Deploy to Vercel
        uses: amondnet/vercel-action@v20
        with:
          vercel-token: ${{ secrets.VERCEL_TOKEN }}
          vercel-org-id: ${{ secrets.ORG_ID }}
          vercel-project-id: ${{ secrets.PROJECT_ID }}
          working-directory: ./budgetwise-pro

  deploy-backend:
    needs: test
    runs-on: ubuntu-latest
    if: github.ref == 'refs/heads/main'
    steps:
      - uses: actions/checkout@v3
      - name: Deploy to Railway
        uses: bervProject/railway-deploy@v1.0.0
        with:
          railway_token: ${{ secrets.RAILWAY_TOKEN }}
          service: budgetwise-pro-backend
EOF
    
    print_success "GitHub Actions workflow created!"
}

# Main deployment function
main() {
    echo "🎯 BudgetWise Pro Deployment Options:"
    echo "1. Deploy Frontend to Vercel"
    echo "2. Deploy Frontend to Netlify"
    echo "3. Deploy Backend to Railway"
    echo "4. Deploy Backend to Render"
    echo "5. Setup Supabase Database"
    echo "6. Setup Environment Variables"
    echo "7. Setup GitHub Actions CI/CD"
    echo "8. Deploy to All Platforms (Recommended)"
    echo "9. Exit"
    
    read -p "Choose an option (1-9): " choice
    
    case $choice in
        1)
            deploy_vercel
            ;;
        2)
            deploy_netlify
            ;;
        3)
            deploy_railway
            ;;
        4)
            deploy_render
            ;;
        5)
            setup_supabase
            ;;
        6)
            setup_env_vars
            ;;
        7)
            setup_github_actions
            ;;
        8)
            print_status "Deploying to all platforms..."
            check_requirements
            setup_env_vars
            deploy_vercel
            deploy_netlify
            deploy_railway
            deploy_render
            setup_supabase
            setup_github_actions
            print_success "Deployment to all platforms completed!"
            ;;
        9)
            print_status "Exiting deployment script."
            exit 0
            ;;
        *)
            print_error "Invalid option. Please choose 1-9."
            main
            ;;
    esac
}

# Check if script is run from the correct directory
if [ ! -d "budgetwise-pro" ] || [ ! -d "backend" ]; then
    print_error "Please run this script from the main project directory (BudgetWise Pro)."
    exit 1
fi

# Run main function
main
