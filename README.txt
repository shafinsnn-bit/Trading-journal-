TRADING JOURNAL v16  (market clocks on the dashboard, on top of the v15 design)
Files: index.html, config.js, supabase-setup.sql, manifest.json, sw.js, .nojekyll, bg.jpg, logo.png, icons/

The page header must say "version 16". If it does not, you are seeing an old copy.
- NEW in v16: Market clocks at the top of the Dashboard (Sydney, Tokyo, London, New York and your own time) with open/closed status and countdowns, the US stock market (NYSE 9:30-16:00 ET) line, and the next London-New York overlap shown in your local time. Daylight saving is handled automatically.
- NEW in v15: full-width left-aligned layout, sharper corners, left sidebar rail, richer shades, two-column dashboard, live market-sessions clock (Sydney/Tokyo/London/New York, UTC) and a gridded equity chart. No setup changes needed.

WHAT CHANGED
- NEW in v14: Screenshots (Playbook tab > Shots). Save chart screenshots with a type (Setup/Win/Loss/Mistake/Analysis/Other), a caption and an optional linked trade. Tap one to view it full size. Files are stored privately in Supabase Storage.
  ONE EXTRA STEP: run supabase-screenshots.sql once in Supabase (SQL Editor > New query > paste > Run). Without it, uploads say "Bucket not found".
- NEW in v13: Playbook tab. Write your rules and strategy once; they become a daily checklist (resets every day). Also a Pre-market analysis form (bias, levels, news, plan, daily limits), and a Notes section for findings/mistakes (pin a note to see it on your checklist). Everything is saved to your online account.
- Accounts and journals now live online in your own free Supabase project, not in each browser.
- Friends open your link, sign up with email + password, and their journal is saved to their account.
- Admin panel (header button) lists everyone who signed up, with their stats and trades.
- Dashboard, Profile and Settings (theme, log out) tabs from v11 are unchanged.
- Log in on any device and your journal is there. Changes save automatically (see the cloud badge in the header).

ONE-TIME SETUP (about 10 minutes)
1. Go to supabase.com, sign up free, click New project. Pick any name and a database password, wait until it is ready.
2. Left menu > SQL Editor > New query. Paste everything from supabase-setup.sql > Run. It should say Success.
3. Left menu > Authentication > Sign In / Providers (or Providers) > Email. Turn OFF "Confirm email" (easiest; otherwise each friend must click a link in their inbox first).
4. Left menu > Project Settings > API Keys. Copy the Project URL and the PUBLISHABLE key (starts with sb_publishable_). Older projects may show an "anon" key instead (long, starts with eyJ); that works too. NEVER use the secret / service_role key.
5. Open config.js in Notepad, paste the URL and key between the quotes, save.
6. Upload ALL the files to your host (Netlify Drop or GitHub Pages). Open the https link.
7. Authentication > URL Configuration: set Site URL to your website address (needed for the password-reset emails).
8. Open your site and Create account FIRST. The very first account becomes the admin. Then share the link with friends.

IMPORTANT
- You (the admin) can see every friend's trades. Tell them before they sign up. The sign-up screen also says it.
- Friends only ever see their own journal. This is enforced by the database rules in supabase-setup.sql, not just by the page.
- Admin panel: Make admin / Disable / Delete users, "Email reset link" (sends them a password-reset email), export their data, and Site settings (shared by everyone: title, announcement, hidden sections, pairs, sign-ups on/off).
- Forgot password: tap "Forgot password?" on the login page, type your email first. The free Supabase email sender is limited to a few emails per hour.
- Your old offline journal: the first time you log in on the SAME browser where you used v10/v11, the app offers to import it into your online account. You can also use Backup > Import backup.
- Edit, add or remove people directly in Supabase (Table Editor) if you ever need to.

GOOGLE LOGIN (optional)
Enable the Google provider in Supabase (Authentication > Providers), create a Google OAuth Client ID, put the same Client ID in config.js as googleClientId. Leave it empty to hide the Google button.

TROUBLESHOOTING
- Login page says "Not connected yet": config.js is empty or was not uploaded.
- "Your profile was not found": supabase-setup.sql was not run (or was run after you signed up). See the last lines of that file.
- "Not saved yet" badge: no internet or a rule error. It retries by itself; Settings > Sync now forces it.
