@IsTest
private class PropertyTriggerHandlerTest {

    @TestSetup
    static void setup() {
        Contact owner = new Contact(LastName = 'TestOwner');
        Contact buyer = new Contact(LastName = 'TestBuyer');
        insert new List<Contact>{ owner, buyer };

        List<Property__c> props = new List<Property__c>();
        for (Integer i = 0; i < 3; i++) {
            props.add(new Property__c(
                Name = 'Test Property ' + i, Property_Type__c = 'Residential',
                Listing_Status__c = 'Available', Price__c = 1000000, City__c = 'Hyderabad',
                Owner__c = owner.Id
            ));
        }
        insert props;
    }

    // Negative: Sold without a Completed transaction is blocked
    @IsTest
    static void soldWithoutTransactionIsBlocked() {
        Property__c p = [SELECT Id FROM Property__c LIMIT 1];
        p.Listing_Status__c = 'Sold';
        Test.startTest();
        Database.SaveResult result = Database.update(p, false);
        Test.stopTest();
        System.assert(!result.isSuccess(), 'Update should fail');
        System.assert(result.getErrors()[0].getMessage().contains('Completed transaction'));
    }

    // Positive: Completed transaction marks property Sold
    @IsTest
    static void completedTransactionMarksSold() {
        Property__c p = [SELECT Id FROM Property__c LIMIT 1];
        Contact buyer = [SELECT Id FROM Contact WHERE LastName = 'TestBuyer' LIMIT 1];
        Test.startTest();
        insert new Property_Transaction__c(
            Property__c = p.Id, Buyer__c = buyer.Id, Sale_Price__c = 900000,
            Commission_Rate__c = 2, Transaction_Expenses__c = 0,
            Transaction_Date__c = Date.today(), Transaction_Status__c = 'Completed'
        );
        Test.stopTest();
        System.assertEquals('Sold',
            [SELECT Listing_Status__c FROM Property__c WHERE Id = :p.Id].Listing_Status__c);
    }

    // Bulk: 3 properties completed at once
    @IsTest
    static void bulkCompletedTransactions() {
        List<Property__c> props = [SELECT Id FROM Property__c];
        Contact buyer = [SELECT Id FROM Contact WHERE LastName = 'TestBuyer' LIMIT 1];
        List<Property_Transaction__c> txns = new List<Property_Transaction__c>();
        for (Property__c p : props) {
            txns.add(new Property_Transaction__c(
                Property__c = p.Id, Buyer__c = buyer.Id, Sale_Price__c = 900000,
                Commission_Rate__c = 2, Transaction_Expenses__c = 0,
                Transaction_Date__c = Date.today(), Transaction_Status__c = 'Completed'
            ));
        }
        Test.startTest();
        insert txns;
        Test.stopTest();
        System.assertEquals(3, [SELECT COUNT() FROM Property__c WHERE Listing_Status__c = 'Sold']);
    }
        @IsTest
    static void secondCompletedSaleIsBlocked() {
        Property__c p = [SELECT Id FROM Property__c LIMIT 1];
        Contact buyer = [SELECT Id FROM Contact WHERE LastName = 'TestBuyer' LIMIT 1];
        insert new Property_Transaction__c(
            Property__c = p.Id, Buyer__c = buyer.Id, Sale_Price__c = 900000,
            Commission_Rate__c = 2, Transaction_Expenses__c = 0,
            Transaction_Date__c = Date.today(), Transaction_Status__c = 'Completed');
        Test.startTest();
        Database.SaveResult r = Database.insert(new Property_Transaction__c(
            Property__c = p.Id, Buyer__c = buyer.Id, Sale_Price__c = 950000,
            Commission_Rate__c = 2, Transaction_Expenses__c = 0,
            Transaction_Date__c = Date.today(), Transaction_Status__c = 'Completed'), false);
        Test.stopTest();
        System.assert(!r.isSuccess(), 'Second completed sale should fail');
        System.assert(r.getErrors()[0].getMessage().contains('already has a Completed sale'));
    }

    @IsTest
    static void pendingTransactionsAreAllowed() {
        Property__c p = [SELECT Id FROM Property__c LIMIT 1];
        Contact buyer = [SELECT Id FROM Contact WHERE LastName = 'TestBuyer' LIMIT 1];
        List<Property_Transaction__c> txns = new List<Property_Transaction__c>();
        for (Integer i = 0; i < 2; i++) {
            txns.add(new Property_Transaction__c(
                Property__c = p.Id, Buyer__c = buyer.Id, Sale_Price__c = 900000,
                Commission_Rate__c = 2, Transaction_Expenses__c = 0,
                Transaction_Date__c = Date.today(), Transaction_Status__c = 'Pending'));
        }
        insert txns;
        System.assertEquals(2, [SELECT COUNT() FROM Property_Transaction__c WHERE Property__c = :p.Id]);
    }
}