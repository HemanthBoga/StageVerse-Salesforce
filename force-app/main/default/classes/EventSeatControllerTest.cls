@IsTest
private class EventSeatControllerTest {
    @IsTest
    static void testGetUpcomingEventsAndReserveSeats() {
        Event__c evt = new Event__c(
            Name = 'StageVerse Tech Summit',
            Event_Date__c = Date.today().addDays(10),
            Venue__c = 'Main Auditorium',
            Total_Seats__c = 100,
            Available_Seats__c = 100
        );
        insert evt;

        Test.startTest();
        List<Event__c> events = EventSeatController.getUpcomingEvents();
        String result = EventSeatController.reserveSeats(evt.Id, 2, 'attendee@example.com');
        Test.stopTest();

        System.assertEquals(1, events.size(), 'Should return 1 upcoming event');
        System.assert(result.contains('Reserved 2 seat(s)'), 'Should confirm reservation');
        Event__c updated = [SELECT Available_Seats__c FROM Event__c WHERE Id = :evt.Id];
        System.assertEquals(98, updated.Available_Seats__c, 'Available seats should decrement by 2');
    }
}
