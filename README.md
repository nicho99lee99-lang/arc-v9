# ARC V9 — INFINITY ONLINE

A complete Android-first ARC PWA project. V9 is a separate version and does not overwrite V8 or older projects. It carries forward the V3–V8 workspace modules and adds a simpler in-app Supabase setup flow, refreshed Liquid Glass styling, smoother transitions, and a photo-led workout explorer. Exercise photos load from Unsplash and require an internet connection; a designed fallback appears if a photo cannot load.

## Included modules
Overview, Focus, Habits, Goals, Workout, Breathing, Recovery/Sleep, Journal, Study, Nutrition, AI Coach, Progress Scan, Leaderboard, Discipline, Calendar, Finance and Analytics.

## Start ARC
1. Extract this ZIP.
2. Upload the **contents** of `ARC-V9-INFINITY-ONLINE` to the root of a GitHub repository (keep the `supabase` folder).
3. Enable GitHub Pages for the `main` branch and `/ (root)`.
4. Open the HTTPS website. You can choose **Continue offline** to try ARC without accounts.

## Make ARC online — beginner flow
1. Open https://supabase.com/dashboard and create a project.
2. In ARC, tap **Set up cloud sync**.
3. In Supabase → SQL Editor → New query, use ARC's **Copy database setup SQL** button, paste the SQL, and press **Run**.
4. In Supabase → Project Settings → API, copy the **Project URL** and the **publishable/anon public key**.
5. Paste both into ARC's setup panel and tap **Save & test connection**.
6. Once it says Connected, create an ARC account. If email confirmation is enabled, confirm the email and sign in.
7. In Supabase → Authentication → URL Configuration, set the Site URL and Redirect URLs to your deployed HTTPS ARC URL.

The setup panel saves the public project URL and public anon/publishable key in this browser's local storage. This key is intended for browser use; Row Level Security protects private records. Never paste a `service_role` key or any secret key into ARC.

## What is online and what still needs configuration
- Email/password authentication, private cloud data sync and the XP leaderboard use Supabase.
- Google sign-in requires enabling Google as an OAuth provider in Supabase.
- The AI Coach is a local helper until a secure server-side AI provider is configured. Do not put AI provider secrets in frontend files.
- GitHub Pages or another HTTPS host is still required for a shareable live website. Supabase stores accounts and data; it does not host the ARC website.

## Data safety
- V9 reads existing local data from V8, V7, V6, V5, V4 and V3 keys, then writes to `arc-v9-data`. Earlier local keys are not intentionally deleted.
- `arc_user_data` is private to the authenticated account through Row Level Security.
- The leaderboard publishes only display name and XP. Journals, habits, workouts, finance and other personal records are not public.
- Back up your project and local data before major changes.

## Project structure
- `index.html` — app shell and cloud setup panel
- `styles.css` — responsive Liquid Glass interface and animations
- `app.js` — app modules, local state, auth and sync
- `config.js` — optional fallback configuration
- `supabase/schema.sql` — database tables and security policies
- `supabase/functions/arc-coach/` — optional server-side coach function scaffold
- `manifest.webmanifest`, `sw.js`, `icon.svg`, `icon-192.png`, `icon-512.png` — PWA assets

## QA checklist
- [ ] `node --check app.js`
- [ ] Validate `manifest.webmanifest` as JSON
- [ ] Test offline mode and V8 local-data migration
- [ ] Run `supabase/schema.sql` in a fresh Supabase project
- [ ] Test the in-app URL/key setup and sign-up/sign-in/sign-out
- [ ] Confirm RLS prevents cross-account data access
- [ ] Test leaderboard privacy and refresh
- [ ] Test workout search, filters, photos and add-to-log
- [ ] Test 360px, 390px, tablet and desktop layouts
