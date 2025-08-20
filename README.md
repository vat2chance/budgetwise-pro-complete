# BudgetWise Pro - Complete Financial Management Solution

A comprehensive financial management application with a modern Next.js frontend and a robust Node.js/Express backend, featuring Stripe payment integration, user authentication, and comprehensive budget tracking.

## 🏗️ Project Structure

This project consists of two main components:

### Frontend (`budgetwise-pro/`)
- **Next.js 14** application with TypeScript
- **Tailwind CSS** for styling
- **React Context** for state management
- **Stripe integration** for payments
- **Authentication system** with protected routes

**Repository**: [https://github.com/vat2chance/budgetwise-pro](https://github.com/vat2chance/budgetwise-pro)

### Backend (`backend/`)
- **Node.js/Express** API server
- **PostgreSQL** database with Prisma ORM
- **JWT authentication** and authorization
- **Stripe webhook handling** for subscriptions
- **Docker configuration** for easy deployment

**Repository**: [https://github.com/vat2chance/budgetwise-pro-backend](https://github.com/vat2chance/budgetwise-pro-backend)

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- PostgreSQL 12+
- Redis 6+
- Docker & Docker Compose (optional)
- Stripe account

### Option 1: Docker Setup (Recommended)

1. **Clone both repositories:**
   ```bash
   # Frontend
   git clone https://github.com/vat2chance/budgetwise-pro.git
   cd budgetwise-pro
   
   # Backend
   git clone https://github.com/vat2chance/budgetwise-pro-backend.git
   cd budgetwise-pro-backend
   ```

2. **Start the backend:**
   ```bash
   cd backend
   docker-compose up -d
   ```

3. **Start the frontend:**
   ```bash
   cd budgetwise-pro
   npm install
   cp env.local.example .env.local
   # Edit .env.local with your configuration
   npm run dev
   ```

### Option 2: Manual Setup

1. **Backend Setup:**
   ```bash
   cd backend
   npm install
   cp env.example .env
   # Edit .env with your configuration
   npx prisma generate
   npx prisma db push
   npm run dev
   ```

2. **Frontend Setup:**
   ```bash
   cd budgetwise-pro
   npm install
   cp env.local.example .env.local
   # Edit .env.local with your configuration
   npm run dev
   ```

## 🔧 Environment Configuration

### Frontend (`.env.local`)
```bash
NEXT_PUBLIC_API_URL=http://localhost:5001/api
NEXT_PUBLIC_STRIPE_PUBLISHABLE_KEY=pk_test_your_key_here
NEXT_PUBLIC_APP_URL=http://localhost:3000
NEXT_PUBLIC_MOCK_MODE=false
```

### Backend (`.env`)
```bash
PORT=5001
DATABASE_URL="postgresql://username:password@localhost:5432/budgetwise_pro"
JWT_SECRET=your_super_secret_key
STRIPE_SECRET_KEY=sk_test_your_key_here
STRIPE_WEBHOOK_SECRET=whsec_your_webhook_secret
```

## 🌟 Features

### Core Functionality
- **User Authentication**: Secure login/signup with JWT
- **Subscription Management**: Multiple tiers with Stripe integration
- **Budget Tracking**: Create, edit, and manage budgets
- **Transaction Management**: Track income and expenses
- **Business Tools**: Product/service management
- **Responsive Design**: Mobile-first approach

### Subscription Plans
- **Free Plan**: Basic budgeting features
- **Basic Plan**: $9.99/month - Enhanced features
- **Pro Plan**: $19.99/month - Advanced analytics
- **Enterprise Plan**: $49.99/month - Full feature set

### Technical Features
- **Full-Stack Application**: Next.js + Node.js/Express
- **Database**: PostgreSQL with Prisma ORM
- **Authentication**: JWT-based with secure middleware
- **Payment Processing**: Stripe integration
- **API Security**: Rate limiting, CORS, validation
- **Containerization**: Docker support

## 📚 Documentation

- **[Frontend Setup Guide](budgetwise-pro/README.md)** - Complete frontend documentation
- **[Backend Setup Guide](backend/README.md)** - Complete backend documentation
- **[Integration Guide](budgetwise-pro/FRONTEND_BACKEND_SETUP.md)** - How to connect frontend and backend
- **[Backend Setup Guide](backend/SETUP.md)** - Detailed backend setup instructions

## 🔒 Security Features

- **JWT Authentication**: Secure token-based authentication
- **Password Hashing**: bcrypt for secure password storage
- **Input Validation**: Comprehensive validation using express-validator
- **Rate Limiting**: API request throttling to prevent abuse
- **CORS Protection**: Configured for secure cross-origin requests
- **Secure Headers**: Helmet.js for security headers
- **SQL Injection Protection**: Prisma ORM prevents SQL attacks

## 🧪 Testing

### Frontend Testing
```bash
cd budgetwise-pro
npm run test
npm run test:watch
npm run test:coverage
```

### Backend Testing
```bash
cd backend
npm run test
npm run test:unit
npm run test:integration
```

## 🚀 Deployment

### Frontend Deployment
- **Vercel** (recommended for Next.js)
- **Netlify**
- **AWS Amplify**
- Any static hosting service

### Backend Deployment
- **Railway**
- **Render**
- **Heroku**
- **AWS EC2**
- **Google Cloud Run**

## 🤝 Contributing

1. Fork the repositories
2. Create a feature branch
3. Make your changes
4. Write tests
5. Submit a pull request

### Development Guidelines
- Follow TypeScript best practices
- Use ESLint and Prettier
- Write tests for new features
- Update documentation as needed
- Follow conventional commit messages

## 📝 License

This project is licensed under the MIT License.

## 🆘 Support

If you encounter any issues:

1. Check the troubleshooting guides in each repository
2. Review the setup documentation
3. Check GitHub issues for similar problems
4. Create a new issue with detailed information

## 🔮 Roadmap

- [ ] Real-time notifications
- [ ] Advanced analytics and reporting
- [ ] Mobile app (React Native)
- [ ] AI-powered financial insights
- [ ] Multi-currency support
- [ ] Tax reporting features
- [ ] Investment tracking
- [ ] Goal setting and tracking

## 🙏 Acknowledgments

- [Next.js](https://nextjs.org/) for the amazing React framework
- [Tailwind CSS](https://tailwindcss.com/) for the utility-first CSS framework
- [Stripe](https://stripe.com/) for payment processing
- [Prisma](https://www.prisma.io/) for the excellent ORM
- [Heroicons](https://heroicons.com/) for the beautiful icons

---

## 📁 Repository Links

- **Frontend**: [https://github.com/vat2chance/budgetwise-pro](https://github.com/vat2chance/budgetwise-pro)
- **Backend**: [https://github.com/vat2chance/budgetwise-pro-backend](https://github.com/vat2chance/budgetwise-pro-backend)

**BudgetWise Pro** - Take control of your finances with confidence! 💰✨
