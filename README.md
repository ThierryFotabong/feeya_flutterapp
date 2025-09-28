# Feeya Grocery - African Grocery Delivery App

A Flutter-based mobile application for 3-hour delivery of African groceries in Hasselt, Belgium.

## Project Structure

```
feeya_flutter/
├── app/                    # Flutter mobile application
│   ├── lib/
│   │   ├── core/          # Core utilities and constants
│   │   ├── features/       # Feature-based modules
│   │   └── shared/         # Shared components and services
│   └── assets/             # Images, fonts, translations
├── backend/                # Node.js/Express API
│   ├── src/
│   │   ├── controllers/    # Route controllers
│   │   ├── models/         # Data models
│   │   ├── routes/         # API routes
│   │   └── services/       # Business logic
│   └── config/             # Configuration files
└── docs/                   # Documentation
```

## Features

### Phase 1 (Current)
- ✅ Flutter project setup with proper architecture
- ✅ Design system implementation (Feeya brand colors & typography)
- ✅ Navigation structure with bottom navigation
- ✅ Basic screen layouts (Home, Categories, Cart, Orders, Profile)
- ✅ Address collection modal
- ✅ Internationalization (English, Dutch, French)
- ✅ Backend API structure with Express.js
- ✅ Basic route handlers for all endpoints

### Phase 2 (Planned)
- Product catalog with search and filtering
- Shopping cart functionality
- User authentication with OTP
- Payment integration with Stripe
- Order management system

## Getting Started

### Prerequisites

1. **Flutter SDK** (3.16+)
   ```bash
   # Install Flutter
   git clone https://github.com/flutter/flutter.git -b stable
   export PATH="$PATH:$HOME/flutter/bin"
   ```

2. **Node.js** (18+)
   ```bash
   # Install Node.js
   brew install node  # macOS
   # or download from https://nodejs.org/
   ```

3. **PostgreSQL** (14+)
   ```bash
   # Install PostgreSQL
   brew install postgresql  # macOS
   # or download from https://www.postgresql.org/
   ```

4. **Redis** (7+)
   ```bash
   # Install Redis
   brew install redis  # macOS
   # or download from https://redis.io/
   ```

### Flutter App Setup

```bash
# Navigate to app directory
cd app/

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Backend API Setup

```bash
# Navigate to backend directory
cd backend/

# Install dependencies
npm install

# Copy environment file
cp env.example .env

# Start development server
npm run dev
```

## Environment Variables

Create a `.env` file in the backend directory with the following variables:

```env
# Server Configuration
NODE_ENV=development
PORT=3000
FRONTEND_URL=http://localhost:3000

# Database Configuration
DATABASE_URL=postgresql://username:password@localhost:5432/feeya_grocery

# Firebase Configuration
FIREBASE_PROJECT_ID=your-firebase-project-id
FIREBASE_PRIVATE_KEY="-----BEGIN PRIVATE KEY-----\nYOUR_PRIVATE_KEY\n-----END PRIVATE KEY-----\n"

# Stripe Configuration
STRIPE_SECRET_KEY=sk_test_your_stripe_secret_key
STRIPE_PUBLISHABLE_KEY=pk_test_your_stripe_publishable_key

# Twilio Configuration
TWILIO_ACCOUNT_SID=your_twilio_account_sid
TWILIO_AUTH_TOKEN=your_twilio_auth_token
```

## API Endpoints

### Authentication
- `POST /api/auth/send-otp` - Send OTP to phone number
- `POST /api/auth/verify-otp` - Verify OTP and get token

### Products
- `GET /api/products` - Get products with search and filters
- `GET /api/products/:id` - Get product details

### Categories
- `GET /api/categories` - Get all categories

### Cart
- `GET /api/cart` - Get user's cart
- `POST /api/cart/items` - Add item to cart
- `PUT /api/cart/items/:id` - Update cart item quantity
- `DELETE /api/cart/items/:id` - Remove item from cart

### Orders
- `GET /api/orders` - Get user's orders
- `POST /api/orders` - Create new order
- `GET /api/orders/:id` - Get order details

### Payments
- `POST /api/payments/create-intent` - Create Stripe payment intent
- `POST /api/payments/confirm` - Confirm payment

## Design System

### Colors
- **Brand Yellow**: #E6D635
- **Deep Black**: #0A0A0A
- **Pure White**: #FFFFFF
- **Success Green**: #22C55E
- **Warning Orange**: #F97316
- **Error Red**: #EF4444

### Typography
- **Headlines**: Quicksand (Bold, SemiBold)
- **Body Text**: Inter (Regular, Medium, Bold)
- **Brand Text**: Caveat (for special occasions)

## Development

### Running Tests

```bash
# Flutter tests
cd app/
flutter test

# Backend tests
cd backend/
npm test
```

### Code Style

The project follows Flutter and Node.js best practices:
- Flutter: Uses `flutter_lints` package
- Backend: Uses ESLint with standard configuration

## Deployment

### Flutter App
- Build for iOS: `flutter build ios`
- Build for Android: `flutter build apk`

### Backend API
- Production: Deploy to Google Cloud Platform
- Environment: Use environment variables for configuration

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is proprietary software for Feeya Grocery.

## Support

For support, email support@feeya.be or create an issue in the repository.
