# UkuriAI

Coming-soon page for UkuriAI: independent, native-speaker testing of AI in African languages, starting with Kinyarwanda.

- `index.html`: the whole site. No build step.
- `signups.sql`: creates the private sign-up list in Supabase.

## Set up
1. Create a Supabase project and run `signups.sql` in its SQL Editor.
2. In Supabase, click **Connect** and copy the project URL and the publishable key.
3. Paste them into `SUPABASE_URL` and `SUPABASE_KEY` near the bottom of `index.html`.
4. Host the folder on any static host, such as Vercel.

Never put the secret key (`sb_secret_...`) in this repository or in the page.
