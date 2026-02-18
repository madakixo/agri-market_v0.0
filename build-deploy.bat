# Build and Deployment Commands

# Web App Commands
echo "===== WEB APP DEPLOYMENT ====="

# Test build locally
echo "Testing web build..."
cd c:\Users\LENOVO\Downloads\agrimarket-1
npm install
npm run build
npm run preview

# Deploy with Vercel CLI (install first: npm install -g vercel)
# vercel login
# vercel --prod

echo "Web build complete!"
echo "To deploy: Install Vercel CLI (npm install -g vercel) then run: vercel --prod"

# Mobile App Commands  
echo ""
echo "===== MOBILE APP BUILD ====="

# Setup (one-time)
# npm install -g eas-cli
# eas login

# Build preview APK
echo "To build mobile app:"
echo "1. Install EAS CLI: npm install -g eas-cli"
echo "2. Login: eas login"
echo "3. Navigate: cd c:\Users\LENOVO\Downloads\agrimarket-1\mobile"
echo "4. Build: eas build --platform android --profile preview"

# Production builds
# eas build --platform android --profile production
# eas build --platform ios --profile production
