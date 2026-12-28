# StageVerse Setup Guide

This is a starter guide. Complete deployment steps depend on the final Salesforce metadata and source files committed to this repository.

## Prerequisites

- Access to the Salesforce Developer Org used for StageVerse.
- Appropriate Salesforce permissions to view objects, fields, Apex classes, and Lightning Web Components.
- The final project source and metadata exported from the org or maintained in a Salesforce DX project.

## Confirm the org configuration

1. Open Salesforce Setup.
2. In Object Manager, verify the Event, Seat, and Event Seat objects.
3. Confirm the API names and field types listed in [data-model.md](data-model.md).
4. Confirm the Event-to-Event Seat master-detail relationship and the Event Seat-to-Seat lookup.
5. Verify the Event status picklist values and the seat-status values in the org.

## Application components

The seat-map work has used an Apex controller named `SeatMapController` and a Lightning Web Component named `seatMap`. Confirm the latest versions in the Salesforce org before adding source files to this repository.

The intended user flow is:

1. Retrieve published events.
2. Select an event.
3. Retrieve the Event Seat records for that event, including their related Seat information.
4. Display seats and their current event-specific status.
5. Test the behavior using sample records in a non-production org.

## Source control and deployment

When the verified source is available:

1. Place Apex classes under `force-app/main/default/classes/`.
2. Place each LWC bundle under `force-app/main/default/lwc/<componentName>/`.
3. Place custom object and field metadata under `force-app/main/default/objects/`.
4. Place Flow metadata under `force-app/main/default/flows/`.
5. Add the Salesforce DX project configuration and required deployment files.
6. Deploy to a development or test org first.
7. Run Apex tests and manually verify the event selector and seat map.

## Important

Do not deploy this starter repository as a complete application yet. The actual Apex, LWC, object metadata, Flow definitions, and final booking/ticket schema must be added and verified first. Never commit Salesforce passwords, access tokens, session IDs, or other secrets.
