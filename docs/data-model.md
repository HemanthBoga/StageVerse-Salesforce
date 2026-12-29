# StageVerse Data Model

This document describes the Salesforce custom objects and fields used by the `EventSeatController` Apex class and `seatAllocationConsole` Lightning Web Component.

## Custom Objects

### `Event__c`
Represents a scheduled event and tracks its seat inventory.

| Field API Name | Type | Notes |
| --- | --- | --- |
| `Name` | Text | Event title (e.g., `StageVerse Tech Summit`) |
| `Event_Date__c` | Date | Date of the event; filtered with `>= :Date.today()` in `getUpcomingEvents()` |
| `Venue__c` | Text | Venue name or location label (e.g., `Main Auditorium`) |
| `Total_Seats__c` | Number | Total seating capacity for the event |
| `Available_Seats__c` | Number | Remaining reservable seats; locked with `FOR UPDATE` and decremented in `reserveSeats()` |

## Apex & LWC References
- **Apex Controller:** `EventSeatController` (`getUpcomingEvents()`, `reserveSeats()`)
- **Apex Test Class:** `EventSeatControllerTest`
- **Lightning Web Component:** `seatAllocationConsole`
