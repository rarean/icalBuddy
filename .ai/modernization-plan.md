# icalBuddy Modernization Plan (arc42)

## 1. Introduction and Goals

### 1.1 Requirements Overview
Modernize 10+ year old icalBuddy codebase to work with current macOS versions while maintaining backward compatibility and existing functionality.

### 1.2 Quality Goals
| Priority | Quality Goal | Scenario |
|----------|-------------|----------|
| 1 | Compatibility | Works on macOS 10.15+ including Apple Silicon |
| 2 | Maintainability | Modern Objective-C/Swift, ARC, current APIs |
| 3 | Functionality | All existing features preserved |
| 4 | Performance | No regression in execution speed |

### 1.3 Stakeholders
- **End Users**: GeekTool users, terminal users, system administrators
- **Developers**: Future maintainers of the codebase
- **Platform**: macOS ecosystem compatibility

## 2. Architecture Constraints

### 2.1 Technical Constraints
- Must use EventKit instead of deprecated CalendarStore
- Requires ARC (Automatic Reference Counting)
- Minimum deployment target: macOS 10.15
- Support both Intel and Apple Silicon architectures

### 2.2 Organizational Constraints
- Maintain CLI interface compatibility
- Preserve existing configuration file formats
- Keep installation/deployment process similar

## 3. System Scope and Context

### 3.1 Business Context
```
[User Scripts] --> [icalBuddy CLI] --> [macOS Calendar Database]
[GeekTool] -----> [icalBuddy CLI] --> [EventKit Framework]
[Terminal] -----> [icalBuddy CLI] --> [System Preferences]
```

### 3.2 Technical Context
```
[icalBuddy] --> [EventKit.framework] --> [Calendar.app Database]
[icalBuddy] --> [Foundation.framework]
[icalBuddy] --> [AppKit.framework] (for system integration)
```

## 4. Solution Strategy

### 4.1 Migration Strategy
1. **Phase 1**: Build system modernization
2. **Phase 2**: Memory management (ARC conversion)
3. **Phase 3**: API migration (CalendarStore → EventKit)
4. **Phase 4**: Testing and validation

### 4.2 Technology Decisions
- **Language**: Keep Objective-C, consider Swift for new components
- **Memory Management**: Convert to ARC
- **Calendar API**: Migrate to EventKit
- **Build System**: Update Makefile, consider Xcode project

## 5. Building Block View

### 5.1 Level 1 - System Overview
```
┌─────────────────────────────────────────┐
│              icalBuddy                  │
├─────────────────────────────────────────┤
│ CLI Interface │ Core Logic │ Formatters │
│ Args Parser   │ Calendar   │ Pretty     │
│ Config Mgmt   │ Access     │ Print      │
└─────────────────────────────────────────┘
```

### 5.2 Level 2 - Component Breakdown
```
┌─────────────────┐  ┌─────────────────┐  ┌─────────────────┐
│   CLI Layer     │  │   Core Layer    │  │  Output Layer   │
│                 │  │                 │  │                 │
│ • Args Parser   │  │ • Event Store   │  │ • Formatters    │
│ • Config Reader │  │ • Query Engine  │  │ • ANSI Colors   │
│ • L10N Manager  │  │ • Date Utils    │  │ • Pretty Print  │
└─────────────────┘  └─────────────────┘  └─────────────────┘
         │                     │                     │
         └─────────────────────┼─────────────────────┘
                               │
                    ┌─────────────────┐
                    │   EventKit      │
                    │   Framework     │
                    └─────────────────┘
```

## 6. Runtime View

### 6.1 Event Query Scenario
```
User → CLI Args → Config Load → EventKit Auth → Query Events → Format → Output
```

### 6.2 Task Query Scenario
```
User → CLI Args → Config Load → EventKit Auth → Query Tasks → Sort → Format → Output
```

## 7. Deployment View

### 7.1 Target Environments
- macOS 10.15+ (Intel x86_64)
- macOS 11.0+ (Apple Silicon arm64)
- Universal binary support

### 7.2 Installation
```
/usr/local/bin/icalBuddy (executable)
/usr/local/share/man/man1/icalBuddy.1 (manual)
~/Library/Preferences/icalBuddyConfig.plist (config)
```

## 8. Cross-cutting Concepts

### 8.1 Security
- EventKit requires explicit calendar access permissions
- Handle authorization gracefully with user prompts

### 8.2 Error Handling
- Maintain existing error codes and messages
- Add new error handling for EventKit authorization

### 8.3 Logging/Debugging
- Preserve existing debug output functionality
- Add EventKit-specific debugging information

## 9. Architecture Decisions

### 9.1 ADR-001: EventKit Migration
**Status**: Decided
**Context**: CalendarStore is deprecated and removed
**Decision**: Migrate to EventKit framework
**Consequences**: Requires permission handling, API changes

### 9.2 ADR-002: ARC Adoption
**Status**: Decided
**Context**: Manual memory management is error-prone
**Decision**: Convert to Automatic Reference Counting
**Consequences**: Simplifies memory management, requires code changes

### 9.3 ADR-003: Backward Compatibility
**Status**: Decided
**Context**: Large existing user base
**Decision**: Maintain CLI interface compatibility
**Consequences**: Internal refactoring without breaking changes

## 10. Quality Requirements

### 10.1 Performance
- Startup time: < 100ms (same as current)
- Query response: < 500ms for typical calendars
- Memory usage: < 50MB peak

### 10.2 Reliability
- Handle EventKit authorization failures gracefully
- Maintain data accuracy with new APIs
- Zero crashes on supported macOS versions

### 10.3 Usability
- Identical command-line interface
- Same output formats and options
- Clear error messages for new permission requirements

## 11. Risks and Technical Debts

### 11.1 High Risk Items
| Risk | Impact | Mitigation |
|------|--------|------------|
| EventKit API differences | High | Thorough testing, feature mapping |
| Permission model changes | Medium | User documentation, graceful handling |
| Build system complexity | Low | Incremental updates, testing |

### 11.2 Technical Debt
- Legacy string formatting code
- Hardcoded constants scattered throughout
- Limited unit test coverage for core functionality

## 12. Glossary

- **ARC**: Automatic Reference Counting - modern Objective-C memory management
- **CalendarStore**: Deprecated macOS calendar framework (10.5-10.8)
- **EventKit**: Modern macOS calendar framework (10.8+)
- **GeekTool**: Popular macOS desktop customization application
- **Universal Binary**: macOS executable supporting multiple architectures
