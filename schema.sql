CREATE TABLE IF NOT EXISTS roles (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  position INT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);

CREATE TABLE IF NOT EXISTS members (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  text TEXT NOT NULL,
  role_id UUID REFERENCES roles(id) ON DELETE SET NULL,
  confidence TEXT DEFAULT 'medium' CHECK (confidence IN ('low', 'medium', 'high')),
  position INT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);

ALTER TABLE roles ENABLE ROW LEVEL SECURITY;
ALTER TABLE members ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Public read access" ON roles FOR SELECT USING (true);
CREATE POLICY "Public insert access" ON roles FOR INSERT WITH CHECK (true);
CREATE POLICY "Public update access" ON roles FOR UPDATE USING (true);
CREATE POLICY "Public delete access" ON roles FOR DELETE USING (true);

CREATE POLICY "Public read access" ON members FOR SELECT USING (true);
CREATE POLICY "Public insert access" ON members FOR INSERT WITH CHECK (true);
CREATE POLICY "Public update access" ON members FOR UPDATE USING (true);
CREATE POLICY "Public delete access" ON members FOR DELETE USING (true);
