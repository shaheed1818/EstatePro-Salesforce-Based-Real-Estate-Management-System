@IsTest
private class PropertyControllerTest {

    @TestSetup
    static void setup() {
        insert new List<Property__c>{
            new Property__c(Name = 'Villa One', Property_Type__c = 'Residential',
                Listing_Status__c = 'Available', Price__c = 5000000, City__c = 'Hyderabad'),
            new Property__c(Name = 'Office Two', Property_Type__c = 'Commercial',
                Listing_Status__c = 'Available', Price__c = 9000000, City__c = 'Pune'),
            new Property__c(Name = 'Plot Three', Property_Type__c = 'Land',
                Listing_Status__c = 'Under Offer', Price__c = 2000000, City__c = 'Hyderabad')
        };
    }

    @IsTest
    static void noFiltersReturnsAll() {
        System.assertEquals(3, PropertyController.getProperties(null, null, null, null, null).size());
    }

    @IsTest
    static void searchByCity() {
        System.assertEquals(2, PropertyController.getProperties('hyder', null, null, null, null).size());
    }

    @IsTest
    static void filterByTypeStatusAndPrice() {
        System.assertEquals(1, PropertyController.getProperties(null, 'Commercial', null, null, null).size());
        System.assertEquals(1, PropertyController.getProperties(null, null, 'Under Offer', null, null).size());
        System.assertEquals(2, PropertyController.getProperties(null, null, null, 4000000, 10000000).size());
    }

    @IsTest
    static void dashboardStats() {
        Map<String, Integer> s = PropertyController.getDashboardStats();
        System.assertEquals(3, s.get('total'));
        System.assertEquals(2, s.get('available'));
        System.assertEquals(1, s.get('underOffer'));
        System.assertEquals(0, s.get('sold'));
    }

    @IsTest
    static void updateStatusToSoldWithoutTransactionFails() {
        Property__c p = [SELECT Id FROM Property__c LIMIT 1];
        try {
            PropertyController.updateListingStatus(p.Id, 'Sold');
            System.assert(false, 'Expected an exception');
        } catch (AuraHandledException e) {
            System.assert(true);
        }
    }

    @IsTest
    static void updateStatusValid() {
        Property__c p = [SELECT Id FROM Property__c WHERE Name = 'Villa One'];
        PropertyController.updateListingStatus(p.Id, 'Under Offer');
        System.assertEquals('Under Offer',
            [SELECT Listing_Status__c FROM Property__c WHERE Id = :p.Id].Listing_Status__c);
    }
}