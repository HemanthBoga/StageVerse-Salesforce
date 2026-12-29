# StageVerse Setup Guide

Follow these steps to deploy and verify the Salesforce DX source code in this repository.

## Prerequisites
- Salesforce CLI (`sf`) installed and authenticated to your org
- API version `61.0` (configured in `sfdx-project.json`)
- Custom object `Event__c` with fields:
  - `Event_Date__c` (Date)
  - `Venue__c` (Text)
  - `Total_Seats__c` (Number)
  - `Available_Seats__c` (Number)

## Deploy Source
1. Clone the repository from GitHub (`StageVerse-Salesforce`) and open the project folder.
2. Authorize your target org:
   ```bash
   sf org login web --alias stageverse-dev
   ```
3. Deploy the Apex classes and Lightning Web Component:
   ```bash
   sf project deploy start --source-dir force-app --target-org stageverse-dev
   ```
4. Run the Apex unit test:
   ```bash
   sf apex run test --tests EventSeatControllerTest --target-org stageverse-dev --result-format human
   ```

## Lightning Page Placement
1. Open **Lightning App Builder** on an App, Home, or Record page.
2. Drag **`seatAllocationConsole`** onto the canvas, save, and activate the page.
