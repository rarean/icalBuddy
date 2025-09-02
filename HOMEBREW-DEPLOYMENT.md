# Homebrew Deployment Guide for icalBuddy 2.0.0

## Required Steps

### 1. Create GitHub Release
```bash
# Tag and push release
git tag v2.0.0
git push origin v2.0.0

# Create release on GitHub with build/icalBuddy-2.0.0.tar.gz
```

### 2. Get SHA256 Hash
```bash
# Calculate SHA256 of release tarball
shasum -a 256 icalBuddy-2.0.0.tar.gz
```

### 3. Update Formula
- Replace `SHA256_HASH_HERE` in `icalbuddy.rb` with actual hash
- Update URL to point to GitHub release tarball

### 4. Submit to Homebrew
```bash
# Fork homebrew-core
git clone https://github.com/Homebrew/homebrew-core.git
cd homebrew-core

# Update formula
cp /path/to/icalbuddy.rb Formula/icalbuddy.rb

# Test formula
brew install --build-from-source ./Formula/icalbuddy.rb
brew test icalbuddy
brew audit --strict icalbuddy

# Submit PR
git checkout -b icalbuddy-2.0.0
git add Formula/icalbuddy.rb
git commit -m "icalbuddy 2.0.0 (new formula)"
git push origin icalbuddy-2.0.0
```

## Key Changes for 2.0.0
- **Minimum macOS**: Changed to `:catalina` (10.15+)
- **Caveats**: Added permission requirement warning
- **License**: Confirmed MIT license
- **Dependencies**: Requires Xcode for EventKit framework

## Formula Location
- **Core Formula**: `Formula/icalbuddy.rb` in homebrew-core
- **Existing**: Check if formula already exists and needs update vs new submission
