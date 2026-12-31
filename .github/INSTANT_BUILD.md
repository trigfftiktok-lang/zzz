# Faster / Instant Builds

## GitHub-hosted macOS runners
Queue lagte pare (2–15 min). Instant na.

## Instant build options

### 1. Self-hosted macOS runner (recommended for instant)
1. Mac e GitHub Actions runner install
2. Repo → Settings → Actions → Runners → New self-hosted runner
3. Workflow e `runs-on: self-hosted` use kor

### 2. Manual runner select
Actions → Run workflow → `macos-14` / `macos-13` try kor (kono kono somoy faster queue)

### 3. Local build (instant)
Xcode e open → Product → Archive → Export (unsigned / ad-hoc)
