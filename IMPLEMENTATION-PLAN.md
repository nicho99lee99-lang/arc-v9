# ARC V9 — Implementation Plan

## V9 objectives
1. Preserve the established ARC V3–V8 module set and data migration path.
2. Reduce backend setup friction with an in-app Supabase configuration panel and copyable SQL.
3. Improve the Liquid Glass system with layered highlights, more coherent blur, refined hover/press states and reduced-motion support.
4. Improve the Workout explorer with photo-led exercise cards, searchable/filterable movements, muscle-group navigation and one-tap logging.

## Online architecture
- Supabase JS v2 is loaded from the official CDN.
- Public Project URL and anon/publishable key are configured in-app and stored locally.
- `arc_profiles` stores display names; `arc_user_data` stores each user's private JSON payload; `arc_leaderboard_entries` exposes display name and XP only.
- RLS policies restrict user data writes and reads to `auth.uid()`.
- Hosting remains separate: deploy the static PWA to GitHub Pages or another HTTPS host.

## Important boundary
The setup wizard guides the user through Supabase configuration; it cannot create a Supabase project or run SQL on the user's behalf. Never place service-role or AI provider secret keys in frontend code.
