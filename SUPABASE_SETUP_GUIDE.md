# Supabase Integration Guide for Azura Portfolio

## 📋 Prerequisites
- GitHub repository with your code
- Supabase account at supabase.com
- Vercel account for deployment

## 🗄️ Step 1: Set Up Supabase Project

### 1.1 Create Supabase Project
1. Go to [supabase.com](https://supabase.com) and sign in
2. Click "New Project"
3. Enter project name (e.g., "azura-portfolio")
4. Choose organization and region (closest to you)
5. Click "Create new project"
6. Wait for provisioning (takes ~2 minutes)

### 1.2 Get API Credentials
1. Go to **Settings** → **API** in your Supabase dashboard
2. Copy these values:
   - **Project URL**: `https://xyzabcdef.supabase.co`
   - **anon public** key: `eyJhbGciOiJ...` (starts with `eyJ`)

### 1.3 Configure Environment Variables
1. Copy `.env.local.example` to `.env.local`:
   ```bash
   copy c:\Users\p\Music\azura\.env.local.example c:\Users\p\Music\azura\.env.local
   ```
2. Edit `.env.local` and replace:
   ```
   NEXT_PUBLIC_SUPABASE_URL=https://your-project-id.supabase.co
   NEXT_PUBLIC_SUPABASE_ANON_KEY=your-anon-key-here
   ```
3. **Important**: Add `.env.local` to `.gitignore` (already configured)

## 📊 Step 2: Run Database Migrations

### 2.1 Open SQL Editor
1. In Supabase dashboard, go to **SQL Editor**
2. Click "New Query"

### 2.2 Execute Migration
1. Copy the entire contents of `supabase_schema.sql`
2. Paste into SQL Editor
3. Click "Run"
4. Wait for all commands to succeed (should show green checkmarks)

### 2.3 Verify Tables Created
Run this query to verify:
```sql
SELECT table_name FROM information_schema.tables WHERE table_schema = 'public';
```
You should see: `contact_messages`, `software`, `categories`, `projects`, `project_images`

## 🔐 Step 3: Configure Row Level Security (RLS)

### 3.1 Enable RLS
The migration script already enables RLS on all tables. Verify by running:
```sql
SELECT policyname, cmd, roles FROM pg_policies WHERE schemaname = 'public';
```

### 3.2 Test Public Read Access
As an anonymous user, verify you can read:
- Published projects: `SELECT * FROM projects WHERE status = 'published'`
- Software categories: `SELECT * FROM software`
- All software: `SELECT * FROM software`

### 3.3 Test Admin Access
For admin operations (insert/update/delete), you'll need to authenticate:
- Sign in with Supabase auth
- Use the `auth.role() = 'authenticated'` policy

## 👤 Step 4: Set Up Authentication (Optional but Recommended)

### 4.1 Enable Email Auth
1. Go to **Authentication** → **Settings** in Supabase
2. Under "Providers", enable "Email"
3. Configure "Site URL" for redirects (e.g., `http://localhost:3000` or your Vercel URL)
4. Save changes

### 4.2 Create Admin User
1. Go to **Authentication** → **Users**
2. Click "Add User"
3. Enter admin email and password
4. Note the user ID

### 4.3 Admin Panel Access
Your Next.js admin panel (`src/app/admin/`) uses Supabase auth. Users must sign in to access:
- `/admin` - Login page
- `/admin/dashboard` - Protected dashboard

## 📁 Step 5: Storage Buckets (For Project Images)

### 5.1 Create Storage Bucket
1. Go to **Storage** in Supabase dashboard
2. Click "Create Bucket"
3. Name: `project-images`
4. Set Visibility: `public`
5. Click "Create"

### 5.2 Bucket Configuration
The portfolio uses external Unsplash URLs primarily. If you want to store images in Supabase:
- Upload images via the Supabase dashboard or SDK
- Images will be available at: `https://supabase-url/storage/v1/project-images/filename.jpg`
- Update `cover_image`, `before_image`, `after_image`, and `project_images` table with Supabase storage URLs

## 📦 Step 6: Seed Default Data

### 6.1 Verify Default Data Was Inserted
Run these queries to confirm data was seeded:

```sql
SELECT * FROM software ORDER BY order_index;
SELECT * FROM categories ORDER BY software_id, order_index;
SELECT * FROM projects ORDER BY order_index;
```

### 6.2 Expected Results
- **5 software entries**: Photoshop, Illustrator, CorelDRAW, Premiere Pro, After Effects
- **24 categories**: 6 per software tool
- **5 projects**: Cyberpunk Sneaker Campaign, Apex Tech, Luxury Stationery, Cinematic Thriller, Quantum Hologram

### 6.3 Add More Projects
To add projects via Supabase:
1. Go to **Table Editor** → `projects`
2. Click "Insert"
3. Fill in the fields matching your portfolio project
4. The `slug` must be unique (e.g., `my-new-project`)

## 🔄 Step 7: Update Next.js Integration

### 7.1 Verify API Calls Work
Your existing `src/lib/api.ts` should now work with the Supabase backend. Test by:

```bash
npm run dev
```

### 7.2 Expected API Behavior
- `getSoftware()` - Returns software from DB or defaultSoftware fallback
- `getFeaturedProjects()` - Returns featured projects from DB
- `getProjectBySlug(slug)` - Returns project by slug or fallback
- `getCategoriesBySoftware(softwareId)` - Returns categories for software

### 7.3 Troubleshooting
If API returns default data instead of DB data:
1. Check `.env.local` has correct Supabase credentials
2. Verify tables exist in Supabase
3. Check RLS policies allow read access
4. Ensure Node.js dev server is restarted

## 🚀 Step 8: Vercel Deployment

### 8.1 Add Environment Variables to Vercel
1. Go to [vercel.com](https://vercel.com) and sign in
2. Select your project or create new
3. Go to **Settings** → **Environment Variables**
4. Add:
   - `NEXT_PUBLIC_SUPABASE_URL` = your Supabase Project URL
   - `NEXT_PUBLIC_SUPABASE_ANON_KEY` = your Supabase anon key
5. Click "Save"

### 8.2 Redeploy
1. Go to "Deployments" tab
2. Click "Trigger Redeploy"
3. Select "Redeploy"
4. Wait for build to complete

### 8.3 Verify Live
1. Visit your live Vercel URL
2. Test all routes work:
   - `/` - Home
   - `/about` - About page (newly added)
   - `/portfolio` - Projects grid
   - `/software/photoshop` - Software category
   - `/project/cyberpunk-sneaker-campaign` - Project detail
   - `/contact` - Contact form
   - `/resume` - Resume page

## 🐛 Step 9: Testing & Verification

### 9.1 Test Contact Form
1. Visit `/contact` on live site
2. Submit the form
3. Check Supabase **Table Editor** → `contact_messages`
4. You should see the new message entry

### 9.2 Test Project Filtering
1. Visit `/portfolio`
2. Click on "Photoshop" software tab
3. Verify projects show (from DB or default)

### 9.3 Test Project Details
1. Click on a project from portfolio
2. Verify `/project/[slug]` loads correctly
3. Check cover image, description, gallery images

### 9.4 Test Admin Dashboard
1. Go to `/admin` 
2. Sign in with your Supabase auth credentials
3. Verify dashboard loads with projects/data

## ⚠️ Important Notes

### ❌ Never Commit Secrets
- `.env.local` is already in `.gitignore`
- Never push actual Supabase keys to GitHub
- Use `.env.local.example` for reference only (no real keys)

### 🔒 RLS Security
- Public can: Read published projects, read software/categories
- Authenticated users: All operations (admin panel)
- Adjust RLS policies if needed in Supabase SQL Editor

### 📊 Data Persistence
- Contact form submissions persist in Supabase
- Admin dashboard changes persist in Supabase
- Projects/categories can be managed via Supabase Table Editor

### 🌐 Image Handling
- Primary: Unsplash external URLs (already configured)
- Secondary: Supabase Storage (optional - create bucket if needed)
- The portfolio code works with both approaches

## 🛠️ Troubleshooting Common Issues

### Issue: "Supabase client not initialized" error
**Fix**: Verify `.env.local` has correct `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY`

### Issue: Projects show default data, not DB data
**Fix**: 
1. Check `.env.local` credentials
2. Verify SQL migration ran successfully
3. Check RLS policies allow public read access
4. Restart dev server: `Ctrl+C` then `npm run dev`

### Issue: Contact form not submitting
**Fix**:
1. Check browser console for errors
2. Verify Supabase anon key has correct permissions
3. Check `contact_messages` table RLS policy
4. Look at Supabase function logs

### Issue: Image not loading
**Fix**:
1. Verify image URLs are correct
2. If using Supabase Storage, check bucket is `public`
3. Ensure `cover_image` URLs include `https://`

## ✅ Completion Checklist

- [ ] Supabase project created
- [ ] API credentials copied to `.env.local`
- [ ] SQL migration executed successfully
- [ ] RLS policies configured
- [ ] Authentication enabled (optional)
- [ ] Storage bucket created (optional)
- [ ] Default data seeded (5 software, 24 categories, 5 projects)
- [ ] `.env.local` added to `.gitignore`
- [ ] Vercel environment variables set
- [ ] Live site tested: all 8 routes working
- [ ] Contact form tested and working
- [ ] Admin dashboard accessible
- [ ] No secrets committed to GitHub

---
*Your Azura portfolio Supabase integration is now set up! Follow the steps above to complete the connection between your Next.js code and Supabase backend.*