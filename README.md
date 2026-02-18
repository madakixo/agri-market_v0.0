
# AgriMarket - Fresh Connect

A sophisticated agricultural marketplace connecting farmers directly with buyers.

## 🚀 Local Development (Frontend Only)

### 1. Setup

- **Install deps:** `npm install`
- **Run:** `npm run dev`

### 2. AI Features

- **With API Key:** Create `.env` and add `VITE_API_KEY=your_gemini_key` to use real Google Gemini AI.
- **Without API Key:** The app will automatically use **Mock AI Services** (simulated responses).

## 🌍 Deployment

Deploy as a static site (SPA) to Vercel, Netlify, or similar platforms.

- Build command: `npm run build`
- Output directory: `dist`

## 🤖 AI Features

This app uses **Gemini** (or mocks) for:

- Auto-generating listing descriptions.
- Market price suggestions.
- Agricultural advisory chat for farmers.
