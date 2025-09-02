# icalBuddy 2.0.0 Release Notes

## 🚨 MAJOR VERSION - BREAKING CHANGES

### EventKit Migration
- **Complete Framework Replacement**: Migrated from deprecated CalendarStore to modern EventKit framework
- **System Requirements**: **Now requires macOS 10.15+ (Catalina or later)**
- **Permission Requirements**: **Must grant calendar access permission on first run**

### Breaking Changes
- **Minimum macOS**: 10.15+ (previously supported older versions)
- **Permissions**: Requires explicit calendar access (will prompt automatically)
- **Architecture**: Universal binary only (Intel + Apple Silicon)

### Technical Improvements
- **Modern APIs**: All operations use current EventKit methods
- **Better Stability**: Resolved all deprecation warnings
- **ARC Memory Management**: Automatic Reference Counting
- **Enhanced Performance**: Optimized universal binary (358KB)

### User Experience
- **Interface Unchanged**: All command-line options work identically
- **Output Compatible**: Same formatting and behavior
- **Script Compatible**: Existing automation continues to work

### Installation Notes
⚠️ **First Run**: Will request calendar permission via system dialog
📍 **Manual Setup**: System Preferences > Security & Privacy > Privacy > Calendars

## Why Version 2.0.0?
- **Breaking Change**: macOS version requirement increase
- **Framework Change**: Complete underlying technology replacement  
- **Permission Model**: New mandatory permission requirements
- **Architecture**: Universal binary requirement

This ensures icalBuddy remains functional on current and future macOS versions.
