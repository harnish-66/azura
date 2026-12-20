# Harnish Kanpariya - Premium 3D Design Portfolio

A high-end, production-ready interactive 3D graphic design portfolio built with Next.js 14, Supabase, Tailwind CSS, and Framer Motion.

## 🚀 Technical Architecture

- **Frontend**: Next.js 14 (App Router), TypeScript, Tailwind CSS
- **Animations**: GSAP, Framer Motion
- **Backend**: Supabase (PostgreSQL, Auth, Storage)
- **3D Visuals**: Three.js integration ready
- **Admin**: Secure Admin Dashboard at `/admin`

## 🛠️ Setup Instructions

### 1. Supabase Configuration

1. Create a new project at [Supabase](https://supabase.com/).
2. Go to the **SQL Editor** and paste the contents of `supabase_schema.sql` to initialize your database tables and RLS policies.
3. Go to **Authentication > Users** and create an admin user for yourself.
4. Go to **Storage** and create a public bucket named `portfolio`. Set up RLS for it (Allow public read, authenticated upload).

### 2. Environment Variables

Create a `.env.local` file in the root directory (use `.env.local.example` as a template):

```env
NEXT_PUBLIC_SUPABASE_URL=your_supabase_url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your_supabase_anon_key
SUPABASE_SERVICE_ROLE_KEY=your_service_role_key
ADMIN_EMAIL=admin@harnishkanpariya.com
```

### 3. Installation

```bash
npm install
```

### 4. Local Development

```bash
npm run dev
```

The application will be available at `http://localhost:3000`.

## 📂 Project Structure

- `/src/app`: Next.js App Router pages (Home, Software, Project, Admin, etc.)
- `/src/components`: Reusable UI components (Navbar, Hero, Grids)
- `/src/lib`: API utilities, Supabase client, and default data
- `/src/types`: TypeScript definitions
- `/supabase_schema.sql`: Database schema for Supabase

## 🎨 Personalization

- To update the 3D visual style, modify `src/components/Hero.tsx`.
- To add more software categories, use the Admin Dashboard after logging in.
- The project is designed to be fully dynamic; changes in the database reflect instantly on the site.

## 📄 License

Private Portfolio of Harnish Kanpariya.
