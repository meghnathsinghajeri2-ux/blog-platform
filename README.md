# Cloud-Based Blog Platform (Next.js + Supabase)
1. Run `npm install`.
2. Create a Supabase project; enable Email authentication.
3. In SQL Editor run `schema.sql`.
4. Copy `.env.example` to `.env.local` and set project URL and anon key.
5. Run `npm run dev`.
6. Deploy to Vercel with the same environment variables.

For a production project, add a profile-creation trigger, author/profile policies, moderation, validation and rate limiting. Never expose the Supabase service-role key in browser code.
