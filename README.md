# Bharat Fasal Mitra - Smart Agriculture Platform

A comprehensive smart agriculture platform designed to empower Indian farmers with AI-powered tools for crop management, disease detection, yield prediction, and market analysis.

## 🌟 Features

### Core Features
- **Smart Yield Prediction**: AI-powered crop yield forecasting using machine learning
- **Disease Detection**: Computer vision-based plant disease identification and treatment recommendations
- **Market Analysis**: Real-time market prices, trends, and selling recommendations
- **Smart Assistant**: AI chatbot for farming advice and support
- **Multi-language Support**: English, Hindi, Telugu, and other Indian languages

### Advanced Features
- **Real-time Notifications**: Weather alerts, market updates, and farming reminders
- **Expert Consultation**: Connect with agricultural experts
- **Government Schemes**: Information about subsidies and schemes
- **Weather Integration**: Weather-based farming recommendations
- **File Upload**: Secure image and CSV file processing

## 🚀 Quick Start

### Prerequisites
- Node.js (v18 or higher)
- MongoDB (local or cloud)
- Git

### Backend Setup

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd bharat-fasal-mitra-main
   ```

2. **Navigate to backend directory**
   ```bash
   cd backend
   ```

3. **Install dependencies**
   ```bash
   npm install
   ```

4. **Run setup script**
   ```bash
   npm run setup
   ```

5. **Configure environment variables**
   ```bash
   # Edit .env file with your configuration
   nano .env
   ```

6. **Start MongoDB** (if using local instance)
   ```bash
   # Using Docker
   docker run -d -p 27017:27017 --name mongodb mongo:latest
   
   # Or install MongoDB locally
   # Follow MongoDB installation guide for your OS
   ```

7. **Seed database** (optional)
   ```bash
   npm run seed
   ```

8. **Start development server**
   ```bash
   npm run start:dev
   ```

### Frontend Setup

1. **Navigate to project root**
   ```bash
   cd ..
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Start development server**
   ```bash
   npm run dev
   ```

4. **Open in browser**
   ```
   http://localhost:5173
   ```

## 🔧 Configuration

### Environment Variables

Create a `.env` file in the backend directory:

```env
# Server Configuration
PORT=5000
NODE_ENV=development

# Database
MONGODB_URI=mongodb://localhost:27017/bharat-fasal-mitra

# JWT Configuration
JWT_SECRET=your-super-secret-jwt-key-here
JWT_EXPIRE=7d

# Cloudinary (for image uploads)
CLOUDINARY_CLOUD_NAME=your-cloud-name
CLOUDINARY_API_KEY=your-api-key
CLOUDINARY_API_SECRET=your-api-secret

# OpenAI API (for smart assistant)
OPENAI_API_KEY=your-openai-api-key

# Twilio (for SMS notifications)
TWILIO_ACCOUNT_SID=your-twilio-account-sid
TWILIO_AUTH_TOKEN=your-twilio-auth-token
TWILIO_PHONE_NUMBER=your-twilio-phone-number

# Email Configuration
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=your-email@gmail.com
EMAIL_PASS=your-app-password

# External APIs
WEATHER_API_KEY=your-weather-api-key
MARKET_DATA_API_KEY=your-market-data-api-key

# Frontend URL
FRONTEND_URL=http://localhost:5173
```

### API Keys Setup

1. **Cloudinary** (for image uploads)
   - Sign up at [cloudinary.com](https://cloudinary.com)
   - Get your cloud name, API key, and API secret

2. **OpenAI** (for smart assistant)
   - Sign up at [openai.com](https://openai.com)
   - Get your API key

3. **Twilio** (for SMS notifications)
   - Sign up at [twilio.com](https://twilio.com)
   - Get your account SID, auth token, and phone number

## 📱 API Documentation

### Authentication Endpoints
- `POST /api/auth/register` - User registration
- `POST /api/auth/login` - User login
- `GET /api/auth/me` - Get current user
- `POST /api/auth/logout` - User logout
- `POST /api/auth/verify-email` - Verify email
- `POST /api/auth/forgot-password` - Forgot password
- `POST /api/auth/reset-password` - Reset password

### User Management
- `GET /api/users/profile` - Get user profile
- `PUT /api/users/profile` - Update user profile
- `PUT /api/users/password` - Change password
- `GET /api/users/dashboard` - Get dashboard data
- `GET /api/users/notifications` - Get notifications

### Yield Prediction
- `POST /api/yield/predict` - Create yield prediction
- `GET /api/yield/predictions` - Get user predictions
- `GET /api/yield/predictions/:id` - Get specific prediction
- `PUT /api/yield/predictions/:id/actual` - Update actual yield
- `GET /api/yield/analytics` - Get prediction analytics

### Disease Detection
- `POST /api/disease/detect` - Detect disease from image
- `GET /api/disease/detections` - Get user detections
- `GET /api/disease/detections/:id` - Get specific detection
- `PUT /api/disease/detections/:id/follow-up` - Update follow-up
- `GET /api/disease/analytics` - Get detection analytics

### Market Analysis
- `GET /api/market/analysis` - Get market analysis
- `GET /api/market/price-history` - Get price history
- `GET /api/market/commodities` - Get available commodities
- `GET /api/market/weather` - Get weather data
- `GET /api/market/news` - Get agricultural news

### Chat Assistant
- `POST /api/chat/message` - Send message to assistant
- `GET /api/chat/history` - Get chat history
- `POST /api/chat/voice` - Process voice message
- `GET /api/chat/quick-questions` - Get quick questions

### File Upload
- `POST /api/upload/image` - Upload image
- `POST /api/upload/csv` - Upload CSV file
- `POST /api/upload/multiple` - Upload multiple files
- `DELETE /api/upload/:publicId` - Delete file
- `GET /api/upload/usage` - Get upload usage

## 🏗️ Architecture

### Backend Architecture
```
backend/
├── models/           # Database models
├── routes/           # API routes
├── middleware/       # Custom middleware
├── scripts/          # Utility scripts
├── logs/            # Log files
└── server.js        # Main server file
```

### Frontend Architecture
```
src/
├── components/       # Reusable components
├── pages/           # Page components
├── contexts/        # React contexts
├── services/        # API services
├── hooks/           # Custom hooks
├── lib/             # Utility functions
└── assets/          # Static assets
```

## 🛠️ Development

### Available Scripts

#### Backend
```bash
npm run start:dev    # Start development server
npm run start:prod   # Start production server
npm test            # Run tests
npm run lint        # Check code quality
npm run setup       # Setup development environment
npm run seed        # Seed database with sample data
```

#### Frontend
```bash
npm run dev         # Start development server
npm run build       # Build for production
npm run preview     # Preview production build
npm run lint        # Check code quality
```

### Code Quality
- ESLint for code linting
- Prettier for code formatting
- TypeScript for type safety
- Jest for testing

## 🚀 Deployment

### Backend Deployment

1. **Prepare for production**
   ```bash
   cd backend
   npm run build
   ```

2. **Set environment variables**
   ```bash
   export NODE_ENV=production
   export MONGODB_URI=your-production-mongodb-uri
   # ... other production variables
   ```

3. **Start production server**
   ```bash
   npm run start:prod
   ```

### Frontend Deployment

1. **Build for production**
   ```bash
   npm run build
   ```

2. **Deploy to your hosting service**
   - Vercel
   - Netlify
   - AWS S3 + CloudFront
   - Any static hosting service

### Docker Deployment

1. **Build Docker image**
   ```bash
   docker build -t bharat-fasal-mitra .
   ```

2. **Run container**
   ```bash
   docker run -p 5000:5000 bharat-fasal-mitra
   ```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- Indian Government for agricultural data and policies
- Open source community for amazing tools and libraries
- Farmers and agricultural experts for their valuable feedback

## 📞 Support

For support, email support@bharatfasalmitra.com or join our community forum.

---

**Made with ❤️ for Indian Farmers**