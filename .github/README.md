# GitHub Actions — Unsigned IPA Build

## Setup
1. Push this repo to GitHub
2. Create the Xcode project locally:
   - File → New → Project → iOS App
   - Product Name: `ATHFlux`
   - Bundle Identifier: `com.ath.flux.ios`
   - Add all files from `ThreeOneOSSix/` into the project
   - Commit `ATH_FLUX.xcodeproj`
3. Push to `main` → workflow builds unsigned IPA
4. Tag `v1.0.0` → IPA attaches to GitHub Release

## Manual trigger
Actions → Build unsigned IPA → Run workflow

## Notes
- Unsigned IPA (sideload with AltStore / SideStore / TrollStore)
- For signed build, use Xcode locally or add signing secrets
