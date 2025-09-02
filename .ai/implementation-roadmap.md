# Implementation Roadmap

## Phase 1: Build System Modernization (Week 1-2)

### 1.1 Update Makefile
- [ ] Change deployment target: `10.5` → `10.15`
- [ ] Remove obsolete architectures: `-arch i386 -arch ppc`
- [ ] Add Apple Silicon support: `-arch arm64`
- [ ] Update compiler flags for modern Xcode

### 1.2 Framework Updates
- [ ] Replace `CalendarStore` with `EventKit` in build flags
- [ ] Add required entitlements for calendar access
- [ ] Update linking flags

### 1.3 Validation
- [ ] Ensure project builds on Intel Mac
- [ ] Ensure project builds on Apple Silicon Mac
- [ ] Create universal binary

## Phase 2: ARC Conversion (Week 3-4)

### 2.1 Memory Management Cleanup
- [ ] Replace `NSAutoreleasePool` with `@autoreleasepool`
- [ ] Remove all `retain`/`release`/`autorelease` calls
- [ ] Add `-fobjc-arc` compiler flag
- [ ] Fix property declarations for ARC

### 2.2 Code Modernization
- [ ] Update property syntax to modern Objective-C
- [ ] Replace deprecated string methods
- [ ] Update collection enumeration to fast enumeration

### 2.3 Testing
- [ ] Run existing unit tests under ARC
- [ ] Fix memory-related test failures
- [ ] Validate no memory leaks with Instruments

## Phase 3: EventKit Migration (Week 5-8)

### 3.1 Core API Migration
- [ ] Replace `CalCalendarStore` with `EKEventStore`
- [ ] Update event querying: `eventsWithPredicate:` → `eventsMatchingPredicate:`
- [ ] Update task querying: `tasksWithPredicate:` → `remindersMatchingPredicate:`
- [ ] Handle async nature of EventKit APIs

### 3.2 Permission Handling
- [ ] Add calendar access authorization requests
- [ ] Handle authorization status changes
- [ ] Provide user-friendly error messages for denied access
- [ ] Add command-line flag to check authorization status

### 3.3 Data Model Updates
- [ ] Map `CalEvent` → `EKEvent` properties
- [ ] Map `CalTask` → `EKReminder` properties
- [ ] Update date handling for EventKit
- [ ] Preserve existing output format compatibility

### 3.4 Calendar Management
- [ ] Update calendar enumeration and filtering
- [ ] Handle calendar types (Local, CalDAV, Exchange, etc.)
- [ ] Maintain calendar color and metadata access

## Phase 4: Testing & Validation (Week 9-10)

### 4.1 Functional Testing
- [ ] Test all CLI commands with EventKit
- [ ] Validate output format compatibility
- [ ] Test configuration file loading
- [ ] Test localization functionality

### 4.2 Integration Testing
- [ ] Test with GeekTool integration
- [ ] Test with various calendar setups
- [ ] Test permission scenarios
- [ ] Performance benchmarking

### 4.3 Documentation Updates
- [ ] Update man pages for new permission requirements
- [ ] Update FAQ with EventKit-specific information
- [ ] Create migration guide for users
- [ ] Update installation instructions

## Phase 5: Deployment (Week 11-12)

### 5.1 Packaging
- [ ] Create universal binary installer
- [ ] Update deployment scripts
- [ ] Test installation on clean systems
- [ ] Validate uninstallation process

### 5.2 Release Preparation
- [ ] Version bump and changelog
- [ ] Create release notes highlighting changes
- [ ] Prepare backward compatibility documentation
- [ ] Final testing on multiple macOS versions

## Critical Path Dependencies

```mermaid
graph TD
    A[Build System] --> B[ARC Conversion]
    B --> C[EventKit Migration]
    C --> D[Testing]
    D --> E[Deployment]
    
    A1[Update Makefile] --> A2[Framework Updates]
    B1[Memory Cleanup] --> B2[Code Modernization]
    C1[Core API] --> C2[Permissions] --> C3[Data Model]
    D1[Functional] --> D2[Integration] --> D3[Documentation]
```

## Risk Mitigation Strategies

### High Priority Risks
1. **EventKit API Differences**
   - Create comprehensive API mapping document
   - Implement feature flags for gradual migration
   - Maintain extensive test coverage

2. **Permission Model Changes**
   - Implement graceful degradation
   - Provide clear user guidance
   - Add diagnostic commands

3. **Performance Regression**
   - Benchmark current performance
   - Profile EventKit implementation
   - Optimize critical paths

## Success Criteria

### Must Have
- [ ] All existing CLI commands work identically
- [ ] No functional regressions
- [ ] Builds and runs on macOS 10.15+
- [ ] Supports both Intel and Apple Silicon

### Should Have
- [ ] Performance within 10% of original
- [ ] Clear error messages for permission issues
- [ ] Smooth upgrade path for existing users

### Nice to Have
- [ ] Improved error handling
- [ ] Better debugging output
- [ ] Code quality improvements
