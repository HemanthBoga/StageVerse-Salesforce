import { LightningElement, wire } from 'lwc';
import getUpcomingEvents from '@salesforce/apex/EventSeatController.getUpcomingEvents';
import reserveSeats from '@salesforce/apex/EventSeatController.reserveSeats';

export default class SeatAllocationConsole extends LightningElement {
    events = [];
    selectedEventId = '';
    seatCount = 1;
    attendeeEmail = '';
    message = '';

    @wire(getUpcomingEvents)
    wiredEvents({ data, error }) {
        if (data) {
            this.events = data;
        } else if (error) {
            this.message = 'Error loading events.';
        }
    }

    get eventOptions() {
        return this.events.map((evt) => ({
            label: `${evt.Name} (${evt.Available_Seats__c} seats left)`,
            value: evt.Id
        }));
    }

    handleEventChange(event) {
        this.selectedEventId = event.detail.value;
    }

    handleSeatCountChange(event) {
        this.seatCount = parseInt(event.detail.value, 10);
    }

    handleEmailChange(event) {
        this.attendeeEmail = event.detail.value;
    }

    async handleReserve() {
        try {
            const result = await reserveSeats({
                eventId: this.selectedEventId,
                seatCount: this.seatCount,
                attendeeEmail: this.attendeeEmail
            });
            this.message = result;
        } catch (err) {
            this.message = err?.body?.message || 'Reservation failed.';
        }
    }
}
