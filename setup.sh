#!/bin/bash

# Feeya Grocery App Setup Script
echo "🚀 Setting up Feeya Grocery App..."

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed. Please install Flutter first:"
    echo "   https://flutter.dev/docs/get-started/install"
    exit 1
fi

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js first:"
    echo "   https://nodejs.org/"
    exit 1
fi

echo "✅ Prerequisites check passed"

# Setup Flutter App
echo "📱 Setting up Flutter app..."
cd app/
flutter pub get
echo "✅ Flutter dependencies installed"

# Setup Backend
echo "🔧 Setting up backend..."
cd ../backend/
npm install
echo "✅ Backend dependencies installed"

# Create .env file from example
if [ ! -f .env ]; then
    cp env.example .env
    echo "📝 Created .env file from template"
    echo "⚠️  Please update .env with your actual credentials"
else
    echo "✅ .env file already exists"
fi

echo ""
echo "🎉 Setup complete!"
echo ""
echo "To run the app:"
echo "1. Flutter app: cd app && flutter run"
echo "2. Backend API: cd backend && npm run dev"
echo ""
echo "📋 Next steps:"
echo "- Update backend/.env with your database credentials"
echo "- Add your Stripe keys to backend/.env"
echo "- Run 'flutter test' to run Flutter tests"
echo "- Run 'cd backend && npm test' to run backend tests"
echo ""
echo "🔗 Useful links:"
echo "- Firebase Console: https://console.firebase.google.com/"
echo "- Stripe Dashboard: https://dashboard.stripe.com/"
echo "- Twilio Console: https://console.twilio.com/"
