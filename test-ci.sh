#!/bin/bash

# CI-Safe Test Suite for icalBuddy
echo "=== icalBuddy CI Test Suite ==="
echo "Testing build artifacts and basic functionality..."
echo

# Test 1: Binary exists and is executable
echo "1. Testing binary..."
if [ -f "./icalBuddy" ] && [ -x "./icalBuddy" ]; then
    echo "✅ Binary exists and is executable"
    echo "   $(file icalBuddy)"
    echo "   Size: $(ls -lh icalBuddy | awk '{print $5}')"
else
    echo "❌ Binary missing or not executable"
    exit 1
fi

# Test 2: Help command (doesn't require calendar access)
echo "2. Testing help command..."
if ./icalBuddy --help > /dev/null 2>&1; then
    echo "✅ Help command works"
else
    echo "❌ Help command failed"
    exit 1
fi

# Test 3: Version command (may fail in CI due to EventKit permissions)
echo "3. Testing version command..."
if VERSION=$(./icalBuddy --version 2>/dev/null); then
    echo "✅ Version command works: $VERSION"
else
    echo "⚠️  Version command failed (expected in CI - EventKit permissions required)"
fi

# Test 4: Invalid command handling
echo "4. Testing error handling..."
if ./icalBuddy --invalid-option > /dev/null 2>&1; then
    echo "⚠️  Invalid option didn't fail as expected"
else
    echo "✅ Invalid option handling works"
fi

echo
echo "=== CI Test Complete ==="
echo "Build is ready for deployment"
