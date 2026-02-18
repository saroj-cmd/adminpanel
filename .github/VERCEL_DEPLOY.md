# Deploy to Vercel via GitHub Actions

This workflow builds your Flutter web app and deploys the `build/web` folder to Vercel on every push to `main`.

## One-time setup

### 1. Get Vercel IDs and token

1. Go to [Vercel Dashboard](https://vercel.com/dashboard) → your **adminpanel** project.
2. **Project ID**: Settings → General → **Project ID** (copy it).
3. **Org/Team ID**: Settings → General → scroll to **Vercel ID** under your team name (or use your personal account id from [Account Settings](https://vercel.com/account)).
4. **Token**: [Vercel Account → Tokens](https://vercel.com/account/tokens) → Create Token → name it e.g. `github-adminpanel` → copy the token.

### 2. Add GitHub secrets

In your GitHub repo: **Settings → Secrets and variables → Actions → New repository secret**. Add:

| Secret name        | Value                    |
|--------------------|--------------------------|
| `VERCEL_TOKEN`     | The token from step 1.4  |
| `VERCEL_ORG_ID`    | The org/team id          |
| `VERCEL_PROJECT_ID`| The project id           |

### 3. (Recommended) Turn off Vercel’s built-in build

So only the GitHub Action deploys (and you avoid 404 from Vercel’s default Node build):

- Vercel project → **Settings → Git** → set **Ignored Build Step** to a command that always “skips”, e.g. `exit 1`  
  or disconnect the repo from Vercel and rely only on the action to deploy.

If you leave Vercel Git connected, the action will still deploy; you may see one failed and one successful deployment per push.

## After setup

- Push to `main` (or run the workflow manually: Actions → “Build Flutter Web and Deploy to Vercel” → Run workflow).
- The workflow builds Flutter web and deploys to Vercel; your site should load without 404.
