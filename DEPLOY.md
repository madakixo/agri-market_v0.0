# AgriMarket Deployment - Quick Start

## 🌐 Web App Deployment (Vercel) - 5 Minutes

### Step 1: Test Build Locally

```bash
cd c:\Users\LENOVO\Downloads\agrimarket-1
npm install
npm run build
npm run preview
```

### Step 2: Deploy to Vercel

**Option A: Vercel Dashboard (Easiest)**

1. Go to <https://vercel.com>
2. Sign up/Login with GitHub
3. Click "New Project"
4. Import `agrimarket-1` repository
5. Click "Deploy" (auto-detects settings)
6. Done! ✅

**Option B: Vercel CLI**

```bash
npm install -g vercel
vercel login
cd c:\Users\LENOVO\Downloads\agrimarket-1
vercel --prod
```

**Add API Key (Optional):**

- Vercel Dashboard → Settings → Environment Variables
- Add: `VITE_API_KEY=your_gemini_key`
- Redeploy

- Redeploy

---

## 🐍 Backend Deployment (Render.com) - 5 Minutes

The React app requires the Python/Flask backend to function. You must deploy this as a Web Service.

### Step 1: Create Backend Service

1. Push your code to GitHub.
2. Go to <https://render.com> and sign up.
3. Click **New +** -> **Web Service**.
4. Connect your GitHub repository.
5. Provide the following settings:
   - **Name**: `agrimarket-backend`
   - **Root Directory**: `backend` (Important!)
   - **Runtime**: Python 3
   - **Build Command**: `pip install -r requirements.txt`
   - **Start Command**: `gunicorn app:app`
6. Click **Create Web Service**.

### Step 2: Connect Frontend to Backend

1. Once deployed, copy your backend URL (e.g., `https://agrimarket-backend.onrender.com`).
2. Go back to your Vercel Dashboard for the frontend.
3. Go to **Settings** -> **Environment Variables**.
4. Add a new variable:
   - **Key**: `VITE_API_URL`
   - **Value**: `https://agrimarket-backend.onrender.com/api` (Make sure to include `/api`)
5. Redeploy your frontend on Vercel.

---

## 📱 Mobile App Deployment (Expo EAS)

### Part 1: One-Time Setup (~15 min)

```bash
# Install EAS CLI
npm install -g eas-cli

# Login to Expo (create account if needed)
eas login

# Navigate to mobile directory
cd c:\Users\LENOVO\Downloads\agrimarket-1\mobile

# Install dependencies
npm install

# Configure EAS (already done for you!)
# eas.json and app.json are ready
```

### Part 2: Create Preview Build (~20 min)

```bash
# Build Android APK for testing
eas build --platform android --profile preview
```

**What happens:**

- Uploads code to Expo
- Builds APK in cloud (~10-15 min)
- Gives download link
- Install APK on your Android device

### Part 3: Production Builds (~30 min)

**Android:**

```bash
# Build for Google Play
eas build --platform android --profile production
```

**iOS:**

```bash
# Build for App Store (requires Apple Developer account)
eas build --platform ios --profile production
```

### Part 4: Submit to Stores

```bash
# Android
eas submit --platform android

# iOS
eas submit --platform ios
```

---

## 📝 Configuration Files Created

✅ **vercel.json** - Web deployment config  
✅ **mobile/eas.json** - EAS build config  
✅ **mobile/app.json** - Updated with bundle IDs

---

## 🔐 Environment Variables

### Web App (Optional - has mock fallback)

Create `.env` file:

```env
VITE_API_KEY=your_gemini_api_key
```

### Mobile App (Optional - has mock fallback)

For local development, create `mobile/.env`:

```env
EXPO_PUBLIC_API_KEY=your_gemini_api_key
```

For production builds:

```bash
eas secret:create --scope project --name EXPO_PUBLIC_API_KEY --value your_api_key
```

---

## 🎯 Recommended Path

1. **Start with Web** (5 min):
   - Deploy to Vercel immediately
   - Test live app

2. **Then Mobile** (60 min total):
   - Create preview build for testing
   - Test on device
   - Create production build when ready
   - Submit to stores

---

## 💡 Important Notes

> The app works WITHOUT API keys thanks to mock services!

> Both apps are production-ready and well-structured.

> All configuration files are already created for you.

---

## 🆘 Need Help?

Run into issues? Check the full deployment guide for:

- Detailed troubleshooting steps
- Alternative deployment methods
- App store submission guides

**Ready to deploy?** Start with the web app now! 🚀
