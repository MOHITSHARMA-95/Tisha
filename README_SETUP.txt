TISHA BIRTHDAY WEBSITE — ADMIN CMS SETUP
========================================

WHAT IS INCLUDED
- index.html: public birthday journey, updated to load content from Supabase
- admin.html: private admin login and no-code content editor
- config.js: Supabase project URL and anon/public key placeholders
- schema.sql: database table, row-level security and public media bucket policies

IMPORTANT SECURITY NOTES
- Never put a Supabase service_role key in config.js. Use only the publishable key (or legacy anon key).
- Disable public sign-ups in Supabase Authentication settings. Create only your own admin user.
- The database policies allow writes only to authenticated users. With sign-ups disabled and only your owner account created, this is a single-owner admin.
- The birthday content and uploaded media are public by design because visitors need to see them. Do not upload private or sensitive photos/audio.

SETUP STEPS
1. Create a Supabase account/project at https://supabase.com/ .
2. In the Supabase project, open SQL Editor > New query. Paste all of schema.sql and Run.
3. Open Authentication > Providers / Sign-in settings. Keep Email enabled. Disable public sign-ups (wording may be "Allow new users to sign up").
4. Open Authentication > Users > Add user. Create your own email/password. Confirm the user if Supabase asks.
5. Open Project Settings > API (or Data API / API Keys depending on dashboard version). Copy the Project URL and the publishable key (preferred; starts with sb_publishable_). The legacy anon key also works.
6. Open config.js and replace the two placeholders with those values. Do not use the service_role/secret key.
7. Upload/replace these files in the ROOT of your existing GitHub repository MOHITSHARMA-95/Tisha:
   index.html, admin.html, config.js
   Keep the existing GitHub Pages settings: branch main, folder /(root).
8. Wait for GitHub Pages deployment to finish.
9. Open https://mohitsharma-95.github.io/Tisha/admin.html and sign in using the user created in step 4.
10. Edit content, use Preview changes, then Save and publish changes.
11. Open the public website in a fresh/incognito tab to verify.

CONTENT MANAGEMENT
- Questions: edit/add/remove question cards.
- Memory chapters: edit/add/remove chapters and upload a photo for each chapter.
- Relationships: edit Friend, Sibling, Partner, Colleague and Family introduction/question/closing text.
- Voice message: upload portrait and audio.
- Final wish: edit the closing message.

NOTES
- Changes to content publish directly to the Supabase database; no GitHub upload is needed for normal content edits.
- Replacing website layout/features in the future still requires updating the website files in GitHub.
- Uploaded assets are stored in the public Supabase Storage bucket "birthday-assets".
- The preview feature uses this browser's local storage and opens a preview tab. Preview is local to the browser where you are editing.
