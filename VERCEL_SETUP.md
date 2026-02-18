# Vercel – Full setup guide

Use this once to get the app building and deploying on Vercel.

---

## Option A: Deploy with GitHub Actions (recommended)

Build runs on GitHub; only the built site is sent to Vercel. No Flutter needed on Vercel.

### 1. Vercel: create project and get IDs

1. Go to [vercel.com/new](https://vercel.com/new) and import your repo **saroj-cmd/adminpanel** (or your GitHub repo).
2. In the import screen, set:
   - **Framework Preset:** Other  
   - **Root Directory:** `./` (leave default)  
   - **Build Command:** leave empty (we build in GitHub Actions)  
   - **Output Directory:** leave empty  
   - **Install Command:** leave empty  
3. Click **Deploy**. The first deploy may show 404; that’s OK.
4. After the project is created, open it → **Settings**:
   - **General** → copy **Project ID**.
   - **General** → under your team/account name, copy the **Vercel ID** (this is `VERCEL_ORG_ID`).
5. Create a token: [vercel.com/account/tokens](https://vercel.com/account/tokens) → **Create** → name e.g. `adminpanel-deploy` → copy the token and save it (you won’t see it again).

### 2. GitHub: add secrets

1. Open your repo on GitHub → **Settings** → **Secrets and variables** → **Actions**.
2. **New repository secret** for each:

| Name               | Value                          |
|--------------------|---------------------------------|
| `VERCEL_TOKEN`     | Token from step 1.5            |
| `VERCEL_ORG_ID`    | Vercel ID from step 1.4        |
| `VERCEL_PROJECT_ID`| Project ID from step 1.4       |

### 3. Ignore Vercel’s own build (avoid 404)

So only the GitHub Action deploys:

1. Vercel → your project → **Settings** → **Git**.
2. **Ignored Build Step**: turn it **On** and set the command to:
   ```bash
   exit 1
   ```
   So every Vercel Git build is skipped; the Action will do the real deploy.

### 4. Deploy

- Push to **main** (or run the workflow manually: **Actions** → **Build Flutter Web and Deploy to Vercel** → **Run workflow**).
- When the workflow finishes, the latest deployment on Vercel will be the one from the Action; the site should load without 404.

---

## Option B: Let Vercel run the build (optional)

Uses `scripts/vercel-install.sh` and `scripts/vercel-build.sh`. Build runs on Vercel (slower, more limits).

1. Import the repo at [vercel.com/new](https://vercel.com/new).
2. Set:
   - **Framework Preset:** Other  
   - **Root Directory:** `./`  
   - **Build Command:** leave empty (use `vercel.json`)  
   - **Output Directory:** leave empty (use `vercel.json`)  
   - **Install Command:** leave empty (use `vercel.json`)  
3. Deploy. Vercel will read `vercel.json` and run:
   - `installCommand`: install Flutter and `flutter pub get`
   - `buildCommand`: `flutter build web --release`
   - then serve **build/web**.

If the build fails (time/memory), use **Option A** instead.

---

## What’s in the repo

| File / folder              | Purpose |
|----------------------------|--------|
| `vercel.json`              | SPA rewrites + (optional) install/build/output for Vercel. |
| `scripts/vercel-install.sh`| Installs Flutter and runs `flutter pub get` (for Option B). |
| `scripts/vercel-build.sh`  | Runs `flutter build web --release` (for Option B). |
| `.github/workflows/deploy-vercel.yml` | Builds Flutter web and deploys `build/web` to Vercel (Option A). |
| `.vercel`                  | Ignored by Git (local Vercel project link). |

---

## Troubleshooting

- **404 on Vercel:**  
  - If using Option A: add the three GitHub secrets and run the workflow; set **Ignored Build Step** to `exit 1`.  
  - If using Option B: ensure **Build Command** and **Output Directory** are not overridden in the Vercel project (so `vercel.json` is used).

- **Action fails with “VERCEL_PROJECT_ID” or “VERCEL_TOKEN”:**  
  Add the missing repo secrets (step 2 of Option A).

- **Routes like /login or /home show 404:**  
  `vercel.json` rewrites `/(.*)` to `/` so the app is a SPA. If you changed `vercel.json`, keep that rewrite.
