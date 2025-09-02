# Phase 3: EventKit Migration Plan

## Objective
Replace deprecated CalendarStore framework with modern EventKit framework.

## Key Changes Required
1. **Framework Import**: CalendarStore → EventKit ✅
2. **Store Access**: CalCalendarStore → EKEventStore ✅
3. **Calendar Objects**: CalCalendar → EKCalendar ✅
4. **Event Objects**: CalEvent → EKEvent ✅
5. **Task Objects**: CalTask → EKReminder ✅
6. **Permission Handling**: Add EventKit access permissions ✅

## Implementation Strategy
- **Minimal Changes**: Replace deprecated APIs with EventKit equivalents ✅
- **Maintain Interface**: Keep existing CLI interface unchanged ✅
- **Progressive Migration**: Update one component at a time ✅
- **Test Each Step**: Verify functionality after each change 🔄

## Files Updated
- `calendarStoreImport.h` - Updated to import EventKit ✅
- `icalBuddyFormatting.h` - Updated function signatures ✅
- `icalBuddyPrettyPrint.h` - Updated function signatures ✅
- `icalBuddyFunctions.m` - Core calendar/event logic ✅
- `icalBuddyPrettyPrint.m` - Display formatting ✅
- `icalBuddy.m` - Added EventKit permissions ✅

## Current Status
- Basic EventKit migration complete
- Need to fix remaining API compatibility issues
- Some EventKit properties have different names (url, uid, dueDate)
- EventKit uses async APIs that need synchronous handling for CLI
