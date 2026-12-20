# Vercel Deployment Guide for Azura Portfolio

## ✅ What You Need

### 1. GitHub Repository
- Push your code to a GitHub repository
- Repository can be public or private (with your GitHub access)

### 2. Vercel Account
- Free account at [vercel.com](https://vercel.com)
- Sign in with GitHub account
- One-click deployment from dashboard

### 3. Supabase Project
- Already configured in your project
- Get `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY`
- These are read-only API keys, no special permissions needed

## 📋 Step-by-Step Deployment

### Step 1: Push to GitHub
```bash
# Or use GitHub Desktop, or the GitHub web interface
git add .
git commit -m "Complete portfolio with about page"
git push origin main
```

### Step 2: Import to Vercel
1. Go to [vercel.com](https://vercel.com) and sign in
2. Click "Add New..." → "Project"
3. Select your GitHub repository
4. Vercel auto-detects Next.js framework
5. Click "Import"

### Step 3: Configure Environment Variables
In Vercel Dashboard → Your Project → Settings → Environment Variables:

| Variable | Value |
|----------|-------|
| `NEXT_PUBLIC_SUPABASE_URL` | Your Supabase project URL (e.g., `https://xyzabcdef.supabase.co`) |
| `NEXT_PUBLIC_SUPABASE_ANON_KEY` | Your Supabase anonymous key |

### Step 4: Deploy
1. Click "Deploy"
2. Watch the build process (Turbopack for faster dev)
3. Once complete, your live URL will be provided

## 📸 Image Optimization

Your portfolio images work automatically:
- ✅ Unsplash external URLs - Direct support
- ✅ Public folder images - `/next/image` component
- ✅ Supabase storage - Automatic optimization
- ✅ Turbopack - Built-in Next.js 16 optimization

## 🔗 Live URL

After deployment, your portfolio will be available at:
- `https://your-project-name.vercel.app`
- Or with custom domain if configured

## All 8 Routes Will Work:
- `/` - Home
- `/about` - **Newly added**
- `/portfolio` - Projects grid
- `/software/[slug]` - Software categories
- `/project/[slug]` - Individual projects
- `/admin` - Admin dashboard
- `/contact` - Contact form
- `/resume` - Professional resume

## 🔑 Getting Supabase Credentials

1. Go to [supabase.com](https://supabase.com) and sign in
2. Select your project
3. Go to **Settings** → **API**
4. Copy `Project URL` and `anon public` key
5. Paste into Vercel environment variables

---
*Your Azura portfolio is ready for Vercel deployment! All code, including the new About page, is prepared and compatible.*