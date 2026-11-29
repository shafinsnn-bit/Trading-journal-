TRADING JOURNAL v23
Files: index.html, config.js, supabase-setup.sql, manifest.json, sw.js, .nojekyll, bg.jpg, logo.png, icons/

The page header must say "v23". If it does not, you are seeing an old copy.
- NEW in v23: new design copied from your Helios reference: near-black sidebar with a mauve gradient active item and line icons, plum-grey glass workspace, black rounded cards, pill buttons, Welcome header with your name, bell and settings buttons, and a new Account performance chart with 1W/1M/3M/6M/1Y/All filters. Poppins font loads from Google Fonts (needs internet). Light theme is a soft lilac version of the same design. No setup changes needed.
- NEW in v22: new colour palette taken from your reference site: deep green (#004323), emerald buttons (#15a463 to #22b170), warm off-white (#f8f7f4) in light mode, flat clean cards, no photo background by default. Admin > Site settings > Accent now offers Emerald (default) plus Ember (the old orange), Blue, Green, Purple and Red. Your old background choice is reset once; pick a photo again in Backup > Background if you want one.
- ALSO in v18: iPhone / iPad app mode. Launch splash screen, status-bar and keyboard fixes, an "Add to Home Screen" guide (login page, a banner, and Settings), and exports use the iPhone share sheet (Save to Files) when installed.
- NEW in v18: email verification code (OTP). After sign-up the page asks for the 6-digit code emailed to the person (with resend and a cooldown). Setup is in email-otp-template.txt: turn "Confirm email" ON in Supabase, paste the template, and use your own SMTP so emails reach everyone. If you leave "Confirm email" OFF, nothing changes and no code is asked.
- NEW in v17: phone navigation is now a floating text-only bar (no emoji icons) that slides to the active tab; header buttons on phones are plain text labels.
- NEW in v16: Market clocks at the top of the Dashboard (Sydney, Tokyo, London, New York and your own time) with open/closed status and countdowns, the US stock market (NYSE 9:30-16:00 ET) line, and the next London-New York overlap shown in your local time. Daylight saving is handled automatically.
- NEW in v15: full-width left-aligned layout, sharper corners, left sidebar rail, richer shades, two-column dashboard, live market-sessions clock (Sydney/Tokyo/London/New York, UTC) and a gridded equity chart. No setup changes needed.

WHAT CHANGED
- NEW in v21: Stats tab now has a monthly calendar heatmap and performance by session, weekday and setup. Calculator has Time and Setup fields and a risk alert (over your max risk %, daily loss room or prop limits). Journal has a Review column per trade: setup, mistakes and linked screenshots (add a photo straight to a trade or link an existing one). Playbook has a Review tab for the weekly review, and the Dashboard reminds you on weekends. New News tab shows the economic calendar (TradingView widget, needs internet). Settings has Trade setups, Accounts (separate journals for demo, live and prop) and Reminders (in-app alerts plus a calendar .ics file). No Supabase changes needed. Screenshots still need supabase-screenshots.sql to have been run.
- NEW in v20: (1) Daily loss lock: Settings > Daily loss lock. Set max losing trades, max daily loss % and max trades per day. When hit, the Dashboard and Calculator show a red lock banner and the Save trade button asks you to confirm an override (override trades are marked in the Journal). (2) Mistake tracking: in the Journal, open "Tag this trade" on any trade and pick what went wrong (or "Followed plan"). Dashboard and Stats show which habits cost you the most. (3) Prop-firm tracker: Settings > Prop-firm challenge. Set account size, profit target %, max drawdown %, daily loss limit % and static or trailing drawdown. The Dashboard shows progress bars for target, drawdown room and daily room. A prop limit breach also locks trading. No Supabase changes needed.
- NEW in v19: cleaner phone header (logo + full "Trading Journal" title + profile avatar, with your initials if you have no photo). Theme and Background moved from the header into Settings. Background removed from the Backup tab. Playbook tabs use consistent line icons instead of emoji. Checklist rules are readable (normal case, brighter text). Bottom navigation is docked to the screen edge instead of floating over your content. Email code (OTP) check is more forgiving and shows the real reason when an email cannot be sent.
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

INSTALL ON IPHONE / IPAD (works like an app, free)
1. Host the files (Netlify Drop or GitHub Pages) so you have an https link. A file opened from a folder cannot be installed.
2. On the iPhone open the link in Safari (Chrome works on iOS 16.4 or newer).
3. Tap Share (square with an arrow) > Add to Home Screen > Add.
4. Open "Journal" from the home screen. It runs full screen with its own icon.
5. Log in once. Your journal syncs to your account, so the same login works on any other phone or computer.
If you update the files later, close the app fully and open it again to get the new copy.
