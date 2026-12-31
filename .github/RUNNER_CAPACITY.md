# macOS Runner Capacity Issues

GitHub-hosted macOS runners (especially arm64 macos-14/15) often hit capacity limits.

## Fixes

### 1. Use macos-13 (Intel) — recommended
Workflow now defaults to `macos-13`. Manual run e oita select kor.

### 2. Self-hosted runner (best for reliability)
- Mac e [GitHub Actions runner](https://github.com/actions/runner) install
- Repo Settings → Actions → Runners → New self-hosted
- Workflow e `runs-on: self-hosted` use kor

### 3. Local build
Xcode e open → Product → Archive → Export unsigned IPA

### 4. Retry later
Peak hours (US daytime) e queue boro. Off-peak e try kor.
