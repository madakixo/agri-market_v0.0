# AgriMarket: Deployment & Testing Guidelines

This document provides a complete guide on how to test and deploy the AgriMarket web and mobile applications.

---

## 🧪 Testing Guidelines

### 1. Web Application Testing

#### **Automated Validation**

Before deploying, always ensure the code passes TypeScript validation:

```bash
# From the root directory
npx tsc --noEmit
```

#### **Local Development Testing**

Run the app locally to verify UI and functionality:

```bash
npm run dev
```

Open [http://localhost:3000](http://localhost:3000) in your browser.

#### **Production Build Test**

Verify that the production build works as expected:

```bash
npm run build
npm run preview
```

---

### 2. Mobile Application Testing

#### **Automated Validation**

Ensure the mobile codebase is error-free:

```bash
# Navigate to mobile directory
cd mobile
npx tsc --noEmit
```

#### **Manual Testing (Expo Go)**

Test the app on a physical device:

1. Run `npm start` in the `mobile` directory.
2. Open the **Expo Go** app on your iOS or Android device.
3. Scan the QR code displayed in your terminal.

#### **Cloud Build Testing (EAS Preview)**

Build an APK for Android to test the app as a standalone package:

```bash
eas build --platform android --profile preview
```

---

## 🚀 Deployment Guidelines

### 1. Web App Deployment (Vercel)

Vercel is the recommended platform for the web frontend.

**Fastest Method: Vercel Dashboard**

1. Connect your GitHub repository to [Vercel](https://vercel.com).
2. Vercel will auto-detect the Vite configuration.
3. Set Environment Variables if needed (e.g., `VITE_API_KEY`).
4. Click **Deploy**.

**CLI Method:**

```bash
npm install -g vercel
vercel --prod
```

---

### 2. Mobile App Deployment (Expo EAS)

#### **Setup**

Ensure you have the EAS CLI installed and you are logged in:

```bash
npm install -g eas-cli
eas login
```

#### **Production Builds**

**Android (Google Play):**

```bash
cd mobile
eas build --platform android --profile production
```

**iOS (App Store):**

```bash
cd mobile
eas build --platform ios --profile production
```

*Note: iOS deployment requires an Apple Developer Account.*

#### **Submitting to Stores**

Once the build is complete, use the following commands to submit to the stores:

```bash
eas submit --platform android
eas submit --platform ios
```

---

## 🔐 Environment & Configuration

### **Web App (.env)**

- Create a `.env` in the root for local dev.
- Use `VITE_API_KEY` for the Gemini API.

### **Mobile App (eas.json & app.json)**

- `app.json`: Contains the app name, slug, and versioning.
- `eas.json`: Defines build profiles (`preview`, `production`).

---

## ✅ Best Practices

- **Always Run Validation**: Never deploy code that doesn't pass `tsc --noEmit`.
- **Mock Fallback**: The app includes mock services for AI features, so it remains functional even without an API key.
- **Incremental Builds**: Use EAS Preview builds frequently to catch mobile-specific UI issues early.

🚀 **Ready to go!** Follow these steps for a smooth deployment experience.
