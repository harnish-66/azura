-- Supabase Database Schema for Azura Portfolio
-- Run these migrations in the Supabase SQL Editor

-- 1. Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid";

-- 2. Contact messages table (for contact form)
CREATE TABLE IF NOT EXISTS contact_messages (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  name TEXT NOT NULL,
  email TEXT NOT NULL,
  service TEXT,
  message TEXT NOT NULL,
  is_read BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

-- 3. Software table (for software categories/themes)
CREATE TABLE IF NOT EXISTS software (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  name TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  description TEXT,
  theme_color TEXT NOT NULL,
  bg_gradient TEXT NOT NULL,
  icon_url TEXT,
  outfit_style TEXT,
  order_index INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

-- 4. Categories table (organizing projects by software)
CREATE TABLE IF NOT EXISTS categories (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  software_id UUID REFERENCES software(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  slug TEXT NOT NULL,
  order_index INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

-- 5. Projects table (main portfolio projects)
CREATE TABLE IF NOT EXISTS projects (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  title TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  software_id UUID REFERENCES software(id) ON DELETE SET NULL,
  category_id UUID REFERENCES categories(id) ON DELETE SET NULL,
  description TEXT,
  cover_image TEXT NOT NULL,
  before_image TEXT,
  after_image TEXT,
  video_url TEXT,
  project_date TEXT,
  is_featured BOOLEAN DEFAULT FALSE,
  status TEXT DEFAULT 'published' CHECK (status IN ('published', 'draft')),
  order_index INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

-- 6. Project images gallery table (additional images per project)
CREATE TABLE IF NOT EXISTS project_images (
  id UUID DEFAULT uuid_generate_v4() PRIMARY KEY,
  project_id UUID REFERENCES projects(id) ON DELETE CASCADE,
  url TEXT NOT NULL,
  is_primary BOOLEAN DEFAULT FALSE,
  order_index INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now())
);

-- 7. Set up default software entries (matching defaultSoftware in data.ts)
INSERT INTO software (id, name, slug, description, theme_color, bg_gradient, icon_url, outfit_style, order_index) VALUES
  ('00000000-0000-0000-0000-000000000001'::uuid, 'Adobe Photoshop', 'photoshop', 'Electric blue and dark background for high-end photo manipulation and digital art.', '0085FF', 'from-slate-950 via-blue-950 to-black', '🎨', 'Creative Streetwear', 1),
  ('00000000-0000-0000-0000-000000000002'::uuid, 'Adobe Illustrator', 'illustrator', 'Orange and charcoal background for vector artwork, logos, and typography.', 'FF6b00', 'from-zinc-950 via-orange-950 to-black', '✏️', 'Modern Designer', 2),
  ('00000000-0000-0000-0000-000000000003'::uuid, 'CorelDRAW', 'coreldraw', 'Emerald green and black theme for precision print design and vector illustrations.', '10B981', 'from-zinc-950 via-emerald-950 to-black', '📐', 'Professional Creative', 3),
  ('00000000-0000-0000-0000-000000000004'::uuid, 'Adobe Premiere Pro', 'premiere-pro', 'Purple and cinematic black theme for commercial videos and cinematic editing.', '8B5CF6', 'from-zinc-950 via-purple-950 to-black', '🎬', 'Video Editor', 4),
  ('00000000-0000-0000-0000-000000000005'::uuid, 'Adobe After Effects', 'after-effects', 'Violet and indigo theme for motion graphics and visual effects.', '6366F1', 'from-zinc-950 via-indigo-950 to-black', '✨', 'Futuristic Tech', 5)
ON CONFLICT (slug) DO NOTHING;

-- 8. Set up default categories
INSERT INTO categories (id, software_id, name, slug, order_index) VALUES
  -- Photoshop categories
  ('00000000-0000-0000-0000-000000000006'::uuid, '00000000-0000-0000-0000-000000000001'::uuid, 'Social Media Posts', 'social-media-posts', 1),
  ('00000000-0000-0000-0000-000000000007'::uuid, '00000000-0000-0000-0000-000000000001'::uuid, 'Advertising Posters', 'advertising-posters', 2),
  ('00000000-0000-0000-0000-000000000008'::uuid, '00000000-0000-0000-0000-000000000001'::uuid, 'Festival Designs', 'festival-designs', 3),
  ('00000000-0000-0000-0000-000000000009'::uuid, '00000000-0000-0000-0000-000000000001'::uuid, 'Photo Manipulation', 'photo-manipulation', 4),
  ('00000000-0000-0000-0000-00000000000A'::uuid, '00000000-0000-0000-0000-000000000001'::uuid, 'Product Advertising', 'product-advertising', 5),
  ('00000000-0000-0000-0000-00000000000B'::uuid, '00000000-0000-0000-0000-000000000001'::uuid, 'Thumbnails', 'thumbnails', 6),
  -- Illustrator categories
  ('00000000-0000-0000-0000-00000000000C'::uuid, '00000000-0000-0000-0000-000000000002'::uuid, 'Logo Design', 'logo-design', 1),
  ('00000000-0000-0000-0000-00000000000D'::uuid, '00000000-0000-0000-0000-000000000002'::uuid, 'Brand Identity', 'brand-identity', 2),
  ('00000000-0000-0000-0000-00000000000E'::uuid, '00000000-0000-0000-0000-000000000002'::uuid, 'Vector Illustration', 'vector-illustration', 3),
  ('00000000-0000-0000-0000-00000000000F'::uuid, '00000000-0000-0000-0000-000000000002'::uuid, 'Typography', 'typography', 4),
  ('00000000-0000-0000-0000-000000000010'::uuid, '00000000-0000-0000-0000-000000000002'::uuid, 'Packaging Design', 'packaging-design', 5),
  -- CorelDRAW categories
  ('00000000-0000-0000-0000-000000000011'::uuid, '00000000-0000-0000-0000-000000000003'::uuid, 'Visiting Cards', 'visiting-cards', 1),
  ('00000000-0000-0000-0000-000000000012'::uuid, '00000000-0000-0000-0000-000000000003'::uuid, 'Brochures', 'brochures', 2),
  ('00000000-0000-0000-0000-000000000013'::uuid, '00000000-0000-0000-0000-000000000003'::uuid, 'Banners', 'banners', 3),
  ('00000000-0000-0000-0000-000000000014'::uuid, '00000000-0000-0000-0000-000000000003'::uuid, 'Business Stationery', 'business-stationery', 4),
  ('00000000-0000-0000-0000-000000000015'::uuid, '00000000-0000-0000-0000-000000000003'::uuid, 'Print Designs', 'print-designs', 5),
  -- Premiere Pro categories
  ('00000000-0000-0000-0000-000000000016'::uuid, '00000000-0000-0000-0000-000000000004'::uuid, 'Instagram Reels', 'instagram-reels', 1),
  ('00000000-0000-0000-0000-000000000017'::uuid, '00000000-0000-0000-0000-000000000004'::uuid, 'Commercial Videos', 'commercial-videos', 2),
  ('00000000-0000-0000-0000-000000000018'::uuid, '00000000-0000-0000-0000-000000000004'::uuid, 'Cinematic Editing', 'cinematic-editing', 3),
  ('00000000-0000-0000-0000-000000000019'::uuid, '00000000-0000-0000-0000-000000000004'::uuid, 'Promotional Videos', 'promotional-videos', 4),
  -- After Effects categories
  ('00000000-0000-0000-0000-00000000001A'::uuid, '00000000-0000-0000-0000-000000000005'::uuid, 'Motion Graphics', 'motion-graphics', 1),
  ('00000000-0000-0000-0000-00000000001B'::uuid, '00000000-0000-0000-0000-000000000005'::uuid, 'Logo Animation', 'logo-animation', 2),
  ('00000000-0000-0000-0000-00000000001C'::uuid, '00000000-0000-0000-0000-000000000005'::uuid, 'Text Animation', 'text-animation', 3),
  ('00000000-0000-0000-0000-00000000001D'::uuid, '00000000-0000-0000-0000-000000000005'::uuid, 'Visual Effects', 'visual-effects', 4)
ON CONFLICT (slug) DO NOTHING;

-- 9. Set up default projects (matching defaultProjects in data.ts)
INSERT INTO projects (id, title, slug, software_id, category_id, description, cover_image, before_image, after_image, video_url, project_date, is_featured, status, order_index) VALUES
  ('00000000-0000-0000-0000-000000000022'::uuid, 'Cyberpunk Sneaker Campaign', 'cyberpunk-sneaker-campaign', '00000000-0000-0000-0000-000000000001'::uuid, '00000000-0000-0000-0000-000000000005'::uuid, 'High-end product advertising and photo manipulation for a futuristic sneaker brand featuring neon glowing effects and gritty urban textures.', 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=1200&auto=format&fit=crop', 'https://images.unsplash.com/photo-1515955656352-a1fa3ffcd111?q=80&w=600&auto=format&fit=crop', 'https://images.unsplash.com/photo-1542291026-7eec264c27ff?q=80&w=600&auto=format&fit=crop', NULL, 'November 2026', TRUE, 'published', 1),
  ('00000000-0000-0000-0000-000000000023'::uuid, 'Apex Tech Brand Identity', 'apex-tech-brand-identity', '00000000-0000-0000-0000-000000000002'::uuid, '00000000-0000-0000-0000-000000000007'::uuid, 'Comprehensive brand identity and vector logo design for an artificial intelligence corporation, utilizing precise geometric grids and bold typography.', 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?q=80&w=1200&auto=format&fit=crop', NULL, NULL, NULL, 'October 2026', TRUE, 'published', 2),
  ('00000000-0000-0000-0000-000000000024'::uuid, 'Luxury Corporate Brand Stationery', 'luxury-corporate-brand-stationery', '00000000-0000-0000-0000-000000000003'::uuid, '00000000-0000-0000-0000-000000000014'::uuid, 'Sophisticated print design and business stationery including embossed visiting cards, custom envelopes, and premium letterheads.', 'https://images.unsplash.com/photo-1589829545856-d10d557cf95f?q=80&w=1200&auto=format&fit=crop', NULL, NULL, NULL, 'September 2026', TRUE, 'published', 3),
  ('00000000-0000-0000-0000-000000000025'::uuid, 'Cinematic Thriller Reel & Trailer', 'cinematic-thriller-reel-trailer', '00000000-0000-0000-0000-000000000004'::uuid, '00000000-0000-0000-0000-000000000018'::uuid, 'High-pace cinematic video editing, color grading, and sound design for an independent thriller film teaser.', 'https://images.unsplash.com/photo-1574717024653-61fd2cf4d44d?q=80&w=1200&auto=format&fit=crop', NULL, NULL, 'https://www.youtube.com/embed/dQw4w9WgXcQ', 'August 2026', TRUE, 'published', 4),
  ('00000000-0000-0000-0000-000000000026'::uuid, 'Quantum Hologram Motion Graphics', 'quantum-hologram-motion-graphics', '00000000-0000-0000-0000-000000000005'::uuid, '00000000-0000-0000-0000-00000000001A'::uuid, 'Futuristic motion graphics and particle simulations created in After Effects for a science fiction documentary title sequence.', 'https://images.unsplash.com/photo-1550745165-9bc0b252726f?q=80&w=1200&auto=format&fit=crop', NULL, NULL, 'https://www.youtube.com/embed/dQw4w9WgXcQ', 'July 2026', TRUE, 'published', 5)
ON CONFLICT (slug) DO NOTHING;

-- 10. Create updated_at triggers
CREATE OR REPLACE FUNCTION handle_updated_at()
RETURNS TRIGGER AS $$
BEGIN
  NEW.updated_at = timezone('utc'::text, now());
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER handle_updated_at_contact_messages
  BEFORE UPDATE ON contact_messages
  FOR EACH ROW EXECUTE PROCEDURE handle_updated_at();

CREATE TRIGGER handle_updated_at_software
  BEFORE UPDATE ON software
  FOR EACH ROW EXECUTE PROCEDURE handle_updated_at();

CREATE TRIGGER handle_updated_at_categories
  BEFORE UPDATE ON categories
  FOR EACH ROW EXECUTE PROCEDURE handle_updated_at();

CREATE TRIGGER handle_updated_at_projects
  BEFORE UPDATE ON projects
  FOR EACH ROW EXECUTE PROCEDURE handle_updated_at();

CREATE TRIGGER handle_updated_at_project_images
  BEFORE UPDATE ON project_images
  FOR EACH ROW EXECUTE PROCEDURE handle_updated_at();

-- 11. Enable RLS (Row Level Security)
ALTER TABLE contact_messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE software ENABLE ROW LEVEL SECURITY;
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE projects ENABLE ROW LEVEL SECURITY;
ALTER TABLE project_images ENABLE ROW LEVEL SECURITY;

-- 12. RLS Policies for public read access
CREATE POLICY "Allow public read contact_messages" ON contact_messages FOR SELECT USING (true);
CREATE POLICY "Allow public read software" ON software FOR SELECT USING (true);
CREATE POLICY "Allow public read categories" ON categories FOR SELECT USING (true);
CREATE POLICY "Allow public read projects" ON projects FOR SELECT USING (status = 'published');
CREATE POLICY "Allow public read project_images" ON project_images FOR SELECT USING (true);

-- 13. RLS Policies for authenticated admin operations
CREATE POLICY "Allow authenticated admin contact_messages" ON contact_messages FOR ALL USING (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated admin software" ON software FOR ALL USING (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated admin categories" ON categories FOR ALL USING (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated admin projects" ON projects FOR ALL USING (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated admin project_images" ON project_images FOR ALL USING (auth.role() = 'authenticated');