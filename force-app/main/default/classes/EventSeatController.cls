public with sharing class EventSeatController {
    @AuraEnabled(cacheable=true)
    public static List<Event__c> getUpcomingEvents() {
        return [
            SELECT Id, Name, Event_Date__c, Venue__c, Total_Seats__c, Available_Seats__c
            FROM Event__c
            WHERE Event_Date__c >= :Date.today()
            ORDER BY Event_Date__c ASC
            LIMIT 50
        ];
    }

    @AuraEnabled
    public static String reserveSeats(Id eventId, Integer seatCount, String attendeeEmail) {
        if (eventId == null || seatCount == null || seatCount <= 0) {
            throw new AuraHandledException('Please provide a valid event and seat count.');
        }

        Event__c evt = [
            SELECT Id, Name, Available_Seats__c
            FROM Event__c
            WHERE Id = :eventId
            FOR UPDATE
        ];

        if (evt.Available_Seats__c < seatCount) {
            throw new AuraHandledException('Not enough seats available for this event.');
        }

        evt.Available_Seats__c = evt.Available_Seats__c - seatCount;
        update evt;

        return 'Reserved ' + seatCount + ' seat(s) for ' + evt.Name + ' (' + attendeeEmail + ').';
    }
}
