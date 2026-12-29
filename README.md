# StageVerse — Live Event Ticketing & Smart Seat Allocation Console

StageVerse is a Salesforce DX project for managing upcoming live events and real-time seat reservations using a custom Salesforce object, Apex, and a Lightning Web Component (LWC).

## Implemented Capabilities

- Query upcoming events (`Event_Date__c >= TODAY`) ordered by event date.
- Display event details including event name, date, venue, total seats, and available seats.
- Reserve seats atomically in Apex using `FOR UPDATE` row locking and decrement `Available_Seats__c` with input validation.
- Provide an interactive Lightning Web Component (`seatAllocationConsole`) for browsing events and reserving seats.

## Technology Stack

- Salesforce Platform (API version `61.0`, configured in `sfdx-project.json`)
- Apex (`EventSeatController`, `EventSeatControllerTest`)
- Lightning Web Components (`seatAllocationConsole`)
- SOQL

## Data Model

The current implementation uses the `Event__c` custom object:

| Field API Name | Type | Purpose |
| :--- | :--- | :--- |
| `Name` | Text | Event display name |
| `Event_Date__c` | Date | Scheduled date of the event (queried for `>= TODAY`) |
| `Venue__c` | Text | Event venue or location |
| `Total_Seats__c` | Number | Total seat capacity for the event |
| `Available_Seats__c` | Number | Remaining available seats (locked and decremented on reservation) |

See [`docs/data-model.md`](docs/data-model.md) for full schema and Apex/LWC integration details.

## Repository Structure

```text
StageVerse-Salesforce/
├── README.md
├── sfdx-project.json
├── docs/
│   ├── data-model.md
│   └── setup-guide.md
└── force-app/
    └── main/
        └── default/
            ├── classes/
            │   ├── EventSeatController.cls
            │   ├── EventSeatController.cls-meta.xml
            │   └── EventSeatControllerTest.cls
            └── lwc/
                └── seatAllocationConsole/
                    ├── seatAllocationConsole.html
                    ├── seatAllocationConsole.js
                    └── seatAllocationConsole.js-meta.xml
```

## Setup & Deployment

1. Ensure the `Event__c` custom object and fields (`Event_Date__c`, `Venue__c`, `Total_Seats__c`, `Available_Seats__c`) exist in your target org.
2. Authenticate and deploy the Salesforce DX source (`force-app` package directory, API version `61.0` in `sfdx-project.json`):
   ```bash
   sf org login web --alias stageverse-dev
   sf project deploy start --source-dir force-app --target-org stageverse-dev
   ```
3. Run the Apex unit tests:
   ```bash
   sf apex run test --tests EventSeatControllerTest --target-org stageverse-dev --result-format human
   ```
4. Add the `seatAllocationConsole` LWC to a Lightning App, Home, or Record page in Lightning App Builder.

See [`docs/setup-guide.md`](docs/setup-guide.md) for detailed setup instructions.

## Project Team

- **Hemanth** — Architecture, Apex, LWC, and Salesforce DX implementation
