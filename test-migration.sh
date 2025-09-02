#!/bin/bash

# icalBuddy Migration Test Suite
echo "=== icalBuddy EventKit Migration Test ==="
echo "Testing migrated icalBuddy functionality..."
echo

# Test 1: Basic functionality
echo "1. Testing basic functionality..."
./icalBuddy --version > /dev/null && echo "✅ Version check passed" || echo "❌ Version check failed"
./icalBuddy --help > /dev/null && echo "✅ Help display passed" || echo "❌ Help display failed"

# Test 2: Calendar access
echo "2. Testing calendar access..."
CALENDAR_COUNT=$(./icalBuddy calendars 2>/dev/null | grep -c "•")
if [ "$CALENDAR_COUNT" -gt 0 ]; then
    echo "✅ Calendar access passed ($CALENDAR_COUNT calendars found)"
else
    echo "⚠️  No calendars found (may need permissions)"
fi

# Test 3: Event queries
echo "3. Testing event queries..."
./icalBuddy eventsToday > /dev/null 2>&1 && echo "✅ Events today query passed" || echo "❌ Events today query failed"
./icalBuddy eventsToday+7 > /dev/null 2>&1 && echo "✅ Events week query passed" || echo "❌ Events week query failed"

# Test 4: Task queries  
echo "4. Testing task queries..."
./icalBuddy tasksDueBefore:tomorrow > /dev/null 2>&1 && echo "✅ Tasks query passed" || echo "❌ Tasks query failed"
./icalBuddy uncompletedTasks > /dev/null 2>&1 && echo "✅ Uncompleted tasks query passed" || echo "❌ Uncompleted tasks query failed"

# Test 5: Output formatting
echo "5. Testing output formatting..."
./icalBuddy -f eventsToday > /dev/null 2>&1 && echo "✅ Formatted output passed" || echo "❌ Formatted output failed"
./icalBuddy -nc eventsToday > /dev/null 2>&1 && echo "✅ No color output passed" || echo "❌ No color output failed"

# Test 6: Binary info
echo "6. Binary information..."
echo "   Size: $(ls -lh icalBuddy | awk '{print $5}')"
echo "   Architecture: $(file icalBuddy | cut -d: -f2)"

echo
echo "=== Migration Test Complete ==="
