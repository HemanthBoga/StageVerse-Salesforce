# StageVerse — Live Event Ticketing & Smart Seat Allocation Console

StageVerse is a Salesforce project for managing live events, event-specific seat availability, and ticket-booking workflows. The project uses Salesforce custom objects, Apex, and Lightning Web Components (LWC).

## Objectives

- Manage event information and publication status.
- Maintain seat details such as row number and section.
- Associate seats with individual events and track their status.
- Provide a visual seat-selection experience.
- Organize booking and ticket workflows using Salesforce data relationships and automation.

## Technology stack

- Salesforce Platform
- Apex
- Lightning Web Components (LWC)
- SOQL
- Salesforce Flow and platform automation

## Data model

The project work has included these objects:

| Object | Purpose |
|---|---|
| Event | Stores event details such as date, start/end time, venue, ticket price, capacity, and status. |
| Seat | Stores seat information, including row number and section. |
| Event Seat | Associates a seat with an event and tracks its event-specific status. |

Booking and ticket object details should be added once their final schemas are confirmed.

## Planned application experience

The seat-map experience is intended to let a user select an event and view its seats, distinguishing available seats from booked seats. Apex methods and an LWC seat-map component have been part of the development work.

## Suggested repository structure

```text
StageVerse-Salesforce/
├── README.md
├── force-app/
│   └── main/
│       └── default/
│           ├── classes/
│           ├── lwc/
│           ├── objects/
│           └── flows/
└── docs/
    ├── data-model.md
    └── setup-guide.md
```

## Setup

1. Use a Salesforce Developer Org or another authorized Salesforce environment.
2. Add the confirmed Salesforce metadata and source files to the Salesforce DX project structure.
3. Deploy the metadata to your org using your chosen Salesforce development workflow.
4. Configure the required records and relationships.
5. Test event selection, seat availability, and booking behavior in the target org.

## Project team

Hemanth, Tejaswini, Pravalika, Bhavana, and Akshaya.

## Project status

This README is an initial project overview. Add the verified Salesforce metadata, Apex classes, LWC source, configuration, sample data, and screenshots as they are finalized. This repository does not yet claim to contain a complete or production-deployed implementation.
