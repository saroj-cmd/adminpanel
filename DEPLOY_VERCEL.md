# Deploy Flutter Web to Vercel

## 1. What’s already done

- **`vercel.json`** is set up with SPA rewrites so every path (`/login`, `/home`, etc.) is served by `index.html` and your app can handle routing.

## 2. Vercel project settings

In the Vercel project **Settings → General → Build & Development**:

| Setting            | Value |
|--------------------|--------|
| **Framework Preset** | Other |
| **Build Command**   | `flutter build web --release` |
| **Output Directory**| `build/web` |
| **Install Command** | `flutter pub get` (optional; Vercel may run it) |

Vercel’s default environment does **not** include the Flutter SDK, so the build will fail if you only set the build command.

## 3. Two ways to deploy

### Option A: Build locally, deploy `build/web` (simplest)

1. Install Flutter and build:
   ```bash
   flutter pub get
   flutter build web --release
   ```
2. In Vercel, create a project and deploy the **`build/web`** folder (e.g. drag-and-drop or “Import” and point to that folder).  
   No need to set Build Command or Install Command; use **Output Directory** only if you’re deploying from a repo that already contains `build/web`.

### Option B: Let Vercel run the Flutter build

You need an environment that has Flutter installed, for example:

- Use a **custom Docker image** that includes Flutter and run `flutter build web --release`, then expose `build/web`, or  
- Use a **GitHub Action** (or similar) that:
  1. Checks out the repo
  2. Sets up Flutter
  3. Runs `flutter build web --release`
  4. Deploys the `build/web` directory to Vercel (e.g. with the Vercel CLI or by uploading the folder).

## 4. After deployment

- Root and all paths (e.g. `your-domain.com/`, `your-domain.com/login`, `your-domain.com/home`) will serve the same `index.html` and your app will route correctly thanks to `vercel.json` rewrites.
