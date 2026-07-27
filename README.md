# Team Role Board — Supabase Edition

A drag-and-drop team role board with persistent storage via Supabase. Each member card has a confidence level (low / medium / high) shown as a colored dot.

## Setup

### 1. Create a Supabase project

Go to [supabase.com](https://supabase.com) → New Project. Note your **Project URL** and **anon key** (Settings → API).

### 2. Run the schema

Open the Supabase **SQL Editor**, paste the contents of `schema.sql`, and run it. This creates `roles` and `members` tables with RLS policies allowing public read/write.

### 3. Configure `index.html`

Open `index.html` and replace the two placeholder values at the top of the `<script>` section:

```js
const SUPABASE_URL = 'YOUR_SUPABASE_URL';
const SUPABASE_KEY = 'YOUR_SUPABASE_ANON_KEY';
```

### 4. Seed default data (optional)

Open `index.html` in your browser. Click the **"Seed Default Data"** button to insert the 9 default roles and 8 default members into Supabase.

### 5. Deploy via GitHub Pages

- Push this repo to GitHub.
- Repo Settings → Pages → Source: `main` branch, `/ (root)` folder.
- Your board will be live at `https://<username>.github.io/role-board-supabase/`.

## Features

- **Drag and drop** members between roles
- **Confidence levels** — click the colored dot on any card to cycle low → medium → high
- **Add / edit / delete / duplicate** roles and members
- **Persistent** — all changes saved to Supabase in real time
- **Dark theme** — same clean dark UI as the original
