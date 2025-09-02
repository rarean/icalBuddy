# CalendarStore to EventKit Migration Guide

## Overview
This document maps the deprecated CalendarStore APIs to their EventKit equivalents for the icalBuddy modernization.

## Core Framework Changes

### Framework Import
```objc
// OLD (CalendarStore)
#import <CalendarStore/CalendarStore.h>

// NEW (EventKit)
#import <EventKit/EventKit.h>
```

### Store Access
```objc
// OLD
CalCalendarStore *store = [CalCalendarStore defaultCalendarStore];

// NEW
EKEventStore *store = [[EKEventStore alloc] init];
```

## Permission Handling (NEW REQUIREMENT)

### Authorization Check
```objc
// NEW - Required for EventKit
EKAuthorizationStatus status = [EKEventStore authorizationStatusForEntityType:EKEntityTypeEvent];
switch (status) {
    case EKAuthorizationStatusAuthorized:
        // Proceed with calendar access
        break;
    case EKAuthorizationStatusDenied:
    case EKAuthorizationStatusRestricted:
        // Handle denied access
        break;
    case EKAuthorizationStatusNotDetermined:
        // Request permission
        [store requestAccessToEntityType:EKEntityTypeEvent completion:^(BOOL granted, NSError *error) {
            // Handle response
        }];
        break;
}
```

## Calendar Access

### Getting Calendars
```objc
// OLD
NSArray *calendars = [[CalCalendarStore defaultCalendarStore] calendars];

// NEW
NSArray *calendars = [store calendarsForEntityType:EKEntityTypeEvent];
```

### Calendar Properties
```objc
// OLD (CalCalendar)
NSString *title = calendar.title;
NSColor *color = calendar.color;
NSString *uid = calendar.uid;

// NEW (EKCalendar)
NSString *title = calendar.title;
CGColorRef color = calendar.CGColor; // Note: CGColor instead of NSColor
NSString *uid = calendar.calendarIdentifier;
```

## Event Queries

### Event Predicates
```objc
// OLD
NSPredicate *predicate = [CalCalendarStore eventPredicateWithStartDate:startDate 
                                                               endDate:endDate 
                                                             calendars:calendars];
NSArray *events = [store eventsWithPredicate:predicate];

// NEW
NSPredicate *predicate = [store predicateForEventsWithStartDate:startDate 
                                                        endDate:endDate 
                                                      calendars:calendars];
NSArray *events = [store eventsMatchingPredicate:predicate];
```

### Event Properties
```objc
// OLD (CalEvent)
NSString *title = event.title;
NSString *location = event.location;
NSDate *startDate = event.startDate;
NSDate *endDate = event.endDate;
NSString *notes = event.notes;
BOOL isAllDay = event.isAllDay;

// NEW (EKEvent)
NSString *title = event.title;
NSString *location = event.location;
NSDate *startDate = event.startDate;
NSDate *endDate = event.endDate;
NSString *notes = event.notes;
BOOL isAllDay = event.allDay;
```

## Task/Reminder Queries

### Task Predicates
```objc
// OLD
NSPredicate *predicate = [CalCalendarStore taskPredicateWithUncompletedTasks:calendars];
NSArray *tasks = [store tasksWithPredicate:predicate];

// NEW
NSPredicate *predicate = [store predicateForRemindersInCalendars:calendars];
[store fetchRemindersMatchingPredicate:predicate completion:^(NSArray *reminders) {
    // Handle async result
}];
```

### Task Properties
```objc
// OLD (CalTask)
NSString *title = task.title;
NSDate *dueDate = task.dueDate;
BOOL isCompleted = task.isCompleted;
CalPriority priority = task.priority;

// NEW (EKReminder)
NSString *title = reminder.title;
NSDate *dueDate = reminder.dueDateComponents.date; // Note: NSDateComponents conversion
BOOL isCompleted = reminder.completed;
NSUInteger priority = reminder.priority;
```

## Key Differences & Challenges

### 1. Asynchronous Operations
EventKit uses async callbacks for some operations:
```objc
// OLD - Synchronous
NSArray *tasks = [store tasksWithPredicate:predicate];

// NEW - Asynchronous
[store fetchRemindersMatchingPredicate:predicate completion:^(NSArray *reminders) {
    // Process reminders in callback
}];
```

### 2. Date Components vs Dates
EventKit uses NSDateComponents for some date properties:
```objc
// OLD
NSDate *dueDate = task.dueDate;

// NEW
NSDateComponents *dueDateComponents = reminder.dueDateComponents;
NSDate *dueDate = [[NSCalendar currentCalendar] dateFromComponents:dueDateComponents];
```

### 3. Color Handling
```objc
// OLD
NSColor *color = calendar.color;

// NEW
CGColorRef cgColor = calendar.CGColor;
NSColor *color = [NSColor colorWithCGColor:cgColor];
```

### 4. Entity Types
EventKit requires specifying entity types:
```objc
// Events
EKEntityTypeEvent

// Reminders/Tasks
EKEntityTypeReminder
```

## Implementation Strategy

### 1. Create Wrapper Functions
```objc
// Wrapper to handle async reminder fetching synchronously
NSArray *fetchRemindersSync(EKEventStore *store, NSPredicate *predicate) {
    __block NSArray *result = nil;
    __block BOOL finished = NO;
    
    [store fetchRemindersMatchingPredicate:predicate completion:^(NSArray *reminders) {
        result = reminders;
        finished = YES;
    }];
    
    // Wait for completion (with timeout)
    while (!finished) {
        [[NSRunLoop currentRunLoop] runMode:NSDefaultRunLoopMode beforeDate:[NSDate dateWithTimeIntervalSinceNow:0.1]];
    }
    
    return result;
}
```

### 2. Permission Helper
```objc
BOOL requestCalendarPermission(EKEventStore *store, EKEntityType entityType) {
    EKAuthorizationStatus status = [EKEventStore authorizationStatusForEntityType:entityType];
    
    if (status == EKAuthorizationStatusAuthorized) {
        return YES;
    }
    
    if (status == EKAuthorizationStatusNotDetermined) {
        __block BOOL granted = NO;
        __block BOOL finished = NO;
        
        [store requestAccessToEntityType:entityType completion:^(BOOL success, NSError *error) {
            granted = success;
            finished = YES;
        }];
        
        while (!finished) {
            [[NSRunLoop currentRunLoop] runMode:NSDefaultRunLoopMode beforeDate:[NSDate dateWithTimeIntervalSinceNow:0.1]];
        }
        
        return granted;
    }
    
    return NO; // Denied or restricted
}
```

### 3. Compatibility Layer
Create a compatibility layer that maintains the same interface:
```objc
// icalBuddyEventKit.h
@interface IcalBuddyEventKit : NSObject
+ (NSArray *)getEventsFromDate:(NSDate *)startDate toDate:(NSDate *)endDate calendars:(NSArray *)calendars;
+ (NSArray *)getTasksWithPredicate:(NSPredicate *)predicate calendars:(NSArray *)calendars;
+ (NSArray *)getCalendars;
@end
```

## Testing Strategy

### 1. Unit Tests
- Test each API mapping individually
- Verify data consistency between old and new APIs
- Test permission handling scenarios

### 2. Integration Tests
- Test complete workflows (eventsToday, tasksDueBefore, etc.)
- Compare output with original CalendarStore implementation
- Test with various calendar configurations

### 3. Performance Tests
- Benchmark EventKit vs CalendarStore performance
- Identify and optimize bottlenecks
- Test with large calendar datasets
