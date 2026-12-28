# StageVerse Data Model

This document records the Salesforce schema details confirmed during project development. Fields not yet verified are intentionally left out rather than guessed.

## Event (`Event__c`)

| Field | Type / relationship | Purpose |
|---|---|---|
| `Name` | Text (80) | Event name |
| `Description__c` | Long Text Area | Event description |
| `Event_Date__c` | Date | Event date |
| `Start_Time__c` | Time | Event start time |
| `End_Time__c` | Time | Event end time |
| `Event_Status__c` | Picklist | Draft, Published, Sold Out, Completed, Cancelled |
| `Ticket_Price__c` | Currency | Ticket price |
| `Total_Capacity__c` | Number | Total event capacity |
| `Venue__c` | Lookup (Venue) | Associated venue |

## Seat (`Seat__c`)

Confirmed fields used by the seat-map work:

- `Name` — seat name/identifier
- `Row_Number__c` — row number
- `Section__c` — seat section

Verify the final field types and picklist values against the Salesforce org before deployment.

## Event Seat (`Event_Seat__c`)

| Field | Type / relationship | Purpose |
|---|---|---|
| `Name` | Auto Number | Event seat record number |
| `Event__c` | Master-Detail (Event) | Event associated with the seat |
| `Event_Seat_Key__c` | Text (100), External ID | External/integration key |
| `Customer_Contact__c` | Lookup (Customer Contact) | Associated customer contact |
| `Seat__c` | Lookup (Seat) | Associated seat |
| `Seat_Status__c` | Picklist | Event-specific seat status |

## Relationship overview

- One Event can have multiple Event Seat records.
- Each Event Seat record is linked to one Event through the master-detail relationship.
- Each Event Seat references a Seat record.
- The event-specific status belongs on Event Seat so the same physical seat can be represented separately for different events.

## Verification checklist

Before publishing or deploying, compare this document with Object Manager in the target Salesforce org. Confirm exact API names, field types, required settings, picklist values, and relationship delete behavior. Update this document whenever the org schema changes.
