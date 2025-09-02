# GitHub Actions CI/CD Setup

## Workflows Created

### 1. CI Workflow (`.github/workflows/ci.yml`)
- **Triggers**: Push to any branch, PRs to master
- **Actions**: Build, test, upload artifacts
- **Platform**: macOS-latest (required for EventKit)

### 2. Release Workflow (`.github/workflows/release.yml`)
- **Triggers**: Push to master branch only
- **Actions**: Build, test, package, create GitHub release
- **Artifacts**: Binary + tarball with release notes
- **Auto-versioning**: Uses binary version output

### 3. Homebrew Update (`.github/workflows/homebrew.yml`)
- **Triggers**: Published releases
- **Actions**: Auto-update Homebrew formula
- **Requires**: `HOMEBREW_TOKEN` secret

## Setup Required

### 1. Repository Secrets
```bash
# Add to GitHub repo settings > Secrets
HOMEBREW_TOKEN=ghp_xxx  # GitHub token with public_repo scope
```

### 2. Release Process
```bash
# Development workflow
git checkout feature-branch
git push origin feature-branch  # Triggers CI tests only

# Release workflow
git checkout master
git merge feature-branch
git push origin master  # Triggers release creation
```

### 3. Branch Protection (Recommended)
- Require PR reviews before merging to master
- Require CI checks to pass
- Prevent direct pushes to master

## Benefits
- ✅ Test all branches automatically
- ✅ Release only from master
- ✅ Automatic versioning from binary
- ✅ Homebrew formula updates
- ✅ Universal binary validation
