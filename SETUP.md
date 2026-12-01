# FISHDEX – Android installable app

## What is included
- Mobile-first dark-ocean FISHDEX interface
- Catch posting with camera/gallery photo selection
- Photo resizing before local save to reduce phone storage use
- FishDex species collection and achievement tracking
- Local likes and comments for preview
- Optional exact GPS capture per catch; GPS is requested only after the checkbox is selected
- PWA manifest, app icon and offline app-shell caching
- Starter Supabase schema for a future multi-user public community

## Install on Android (no computer required for the install step)
1. The app must be hosted at an HTTPS address. A file opened directly from Downloads cannot be installed as a full offline PWA.
2. Upload this folder to a static HTTPS host (GitHub Pages is a free option; account and repository setup are required).
3. Open the hosted `index.html` in Chrome on Android.
4. Use the browser menu > **Install app** or **Add to Home screen**. If supported, the app also shows an Install button.
5. Open FISHDEX from the new home-screen icon. Visit once while online so the app shell can be cached for offline opening.

## Important current limitations
This is an installable PWA frontend, not a compiled APK. In this version, catches, likes, comments, profile and collection are saved only in the current browser on this phone. They are NOT visible to other users. Exact GPS is stored locally on the device in this preview and is NOT uploaded anywhere. Do not assume a location has been publicly shared.

AI fish recognition is not yet connected. The Identify button intentionally tells you this rather than inventing a species. A real AI feature requires a tested fish model and inference runtime or a hosted identification endpoint.

## Connect real public community features
1. Create a Supabase project (free tier has usage limits).
2. Run `supabase-schema.sql` in the Supabase SQL editor.
3. Create a private/public image storage design and configure strict authenticated storage policies.
4. Add Supabase Auth, database reads/writes, storage uploads, realtime feed, account deletion and moderation to the frontend.
5. Use only the Supabase anon/public key in client code with correct Row Level Security. Never put a service-role key in the app.
6. Implement consent-aware coordinate upload. Do not upload GPS unless the user opted in for that individual catch.

## Before public launch
Add reporting/blocking, moderation, spam/rate limits, terms, privacy policy, account deletion, data export, image validation, and security review. A public social app should not launch with open write policies.
