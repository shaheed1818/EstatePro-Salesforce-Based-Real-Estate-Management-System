
@IsTest
private class PropertyBulkTest {

    private static final Integer BATCH_SIZE = 200;

    // Prepare isolated test data
    @TestSetup
    static void setupTestData() {

        Contact owner = new Contact(
            LastName = 'BulkTestOwner'
        );

        Contact buyer = new Contact(
            LastName = 'BulkTestBuyer'
        );

        insert new List<Contact>{owner, buyer};

        List<Property__c> properties = new List<Property__c>();

        for (Integer i = 0; i < BATCH_SIZE; i++) {
            properties.add(new Property__c(
                Name = 'Bulk Test Property ' + i,
                Property_Type__c = 'Residential',
                Listing_Status__c = 'Available',
                Price__c = 1000000,
                City__c = 'Hyderabad',
                Owner__c = owner.Id
            ));
        }

        insert properties;
    }

    // Helper: Retrieve test properties
    private static List<Property__c> getProperties() {
        return [
            SELECT Id, Name, Listing_Status__c
            FROM Property__c
            WHERE Name LIKE 'Bulk Test Property %'
        ];
    }

    // Helper: Create transaction records
    private static List<Property_Transaction__c> createTransactions(
        List<Property__c> properties,
        String transactionStatus
    ) {
        Contact buyer = [
            SELECT Id
            FROM Contact
            WHERE LastName = 'BulkTestBuyer'
            LIMIT 1
        ];

        List<Property_Transaction__c> transactions =
            new List<Property_Transaction__c>();

        for (Property__c property : properties) {
            transactions.add(new Property_Transaction__c(
                Property__c = property.Id,
                Buyer__c = buyer.Id,
                Sale_Price__c = 900000,
                Commission_Rate__c = 2,
                Transaction_Expenses__c = 0,
                Transaction_Date__c = Date.today(),
                Transaction_Status__c = transactionStatus
            ));
        }

        return transactions;
    }

    // Helper: Record Governor Limits
    private static void verifyGovernorLimits(String testName) {

        System.debug('===== ' + testName + ' =====');

        System.debug(
            'SOQL Queries: ' + Limits.getQueries() +
            ' / ' + Limits.getLimitQueries()
        );

        System.debug(
            'DML Statements: ' + Limits.getDmlStatements() +
            ' / ' + Limits.getLimitDmlStatements()
        );

        System.debug(
            'DML Rows: ' + Limits.getDmlRows() +
            ' / ' + Limits.getLimitDmlRows()
        );

        System.debug(
            'CPU Time: ' + Limits.getCpuTime() +
            ' / ' + Limits.getLimitCpuTime() + ' ms'
        );

        System.assert(
            Limits.getQueries() < Limits.getLimitQueries(),
            'SOQL query usage should remain below the limit.'
        );

        System.assert(
            Limits.getDmlStatements() < Limits.getLimitDmlStatements(),
            'DML statement usage should remain below the limit.'
        );
    }

    // BT01: Insert 200 properties
    @IsTest
    static void bulkInsertProperties() {

        Contact owner = [
            SELECT Id
            FROM Contact
            WHERE LastName = 'BulkTestOwner'
            LIMIT 1
        ];

        List<Property__c> properties = new List<Property__c>();

        for (Integer i = 0; i < BATCH_SIZE; i++) {
            properties.add(new Property__c(
                Name = 'Bulk Insert Property ' + i,
                Property_Type__c = 'Residential',
                Listing_Status__c = 'Available',
                Price__c = 1000000,
                City__c = 'Hyderabad',
                Owner__c = owner.Id
            ));
        }

        Test.startTest();

        insert properties;

        verifyGovernorLimits('BT01 - Bulk Property Insert');

        Test.stopTest();

        System.assertEquals(
            BATCH_SIZE,
            [
                SELECT COUNT()
                FROM Property__c
                WHERE Name LIKE 'Bulk Insert Property %'
            ],
            'All 200 properties should be created.'
        );
    }

    // BT02: Update 200 properties to Under Offer
    @IsTest
    static void bulkUpdateProperties() {

        List<Property__c> properties = getProperties();

        System.assertEquals(BATCH_SIZE, properties.size());

        for (Property__c property : properties) {
            property.Listing_Status__c = 'Under Offer';
        }

        Test.startTest();

        update properties;

        verifyGovernorLimits('BT02 - Bulk Property Update');

        Test.stopTest();

        System.assertEquals(
            BATCH_SIZE,
            [
                SELECT COUNT()
                FROM Property__c
                WHERE Name LIKE 'Bulk Test Property %'
                AND Listing_Status__c = 'Under Offer'
            ],
            'All 200 properties should be Under Offer.'
        );
    }

    // BT03: Insert 200 completed transactions
    @IsTest
    static void bulkCompletedTransactions() {

        List<Property__c> properties = getProperties();

        List<Property_Transaction__c> transactions =
            createTransactions(properties, 'Completed');

        System.assertEquals(BATCH_SIZE, transactions.size());

        Test.startTest();

        insert transactions;

        verifyGovernorLimits('BT03 - Bulk Completed Transactions');

        Test.stopTest();

        System.assertEquals(
            BATCH_SIZE,
            [
                SELECT COUNT()
                FROM Property_Transaction__c
                WHERE Transaction_Status__c = 'Completed'
            ],
            'All 200 transactions should be completed.'
        );

        System.assertEquals(
            BATCH_SIZE,
            [
                SELECT COUNT()
                FROM Property__c
                WHERE Name LIKE 'Bulk Test Property %'
                AND Listing_Status__c = 'Sold'
            ],
            'All 200 properties should be marked Sold.'
        );
    }

    // BT04: Block 200 invalid Sold status updates
    @IsTest
    static void bulkInvalidSoldUpdates() {

        List<Property__c> properties = getProperties();

        System.assertEquals(BATCH_SIZE, properties.size());

        for (Property__c property : properties) {
            property.Listing_Status__c = 'Sold';
        }

        Test.startTest();

        List<Database.SaveResult> results =
            Database.update(properties, false);

        verifyGovernorLimits('BT04 - Invalid Sold Updates');

        Test.stopTest();

        Integer failedCount = 0;

        for (Database.SaveResult result : results) {

            System.assert(
                !result.isSuccess(),
                'Invalid Sold update should be blocked.'
            );

            System.assert(
                result.getErrors()[0].getMessage()
                    .contains('Completed transaction'),
                'Expected Sold status validation error.'
            );

            failedCount++;
        }

        System.assertEquals(
            BATCH_SIZE,
            failedCount,
            'All 200 invalid updates should fail.'
        );

        System.assertEquals(
            BATCH_SIZE,
            [
                SELECT COUNT()
                FROM Property__c
                WHERE Name LIKE 'Bulk Test Property %'
                AND Listing_Status__c = 'Available'
            ],
            'All properties should remain Available.'
        );
    }

    // BT05: Block 200 duplicate completed sales
    @IsTest
    static void bulkDuplicateCompletedSales() {

        List<Property__c> properties = getProperties();

        List<Property_Transaction__c> originalTransactions =
            createTransactions(properties, 'Completed');

        insert originalTransactions;

        List<Property_Transaction__c> duplicateTransactions =
            createTransactions(properties, 'Completed');

        System.assertEquals(BATCH_SIZE, duplicateTransactions.size());

        Test.startTest();

        List<Database.SaveResult> results =
            Database.insert(duplicateTransactions, false);

        verifyGovernorLimits('BT05 - Duplicate Completed Sales');

        Test.stopTest();

        Integer failedCount = 0;

        for (Database.SaveResult result : results) {

            System.assert(
                !result.isSuccess(),
                'Duplicate completed sale should be blocked.'
            );

            System.assert(
                result.getErrors()[0].getMessage()
                    .contains('already has a Completed sale'),
                'Expected duplicate sale validation error.'
            );

            failedCount++;
        }

        System.assertEquals(
            BATCH_SIZE,
            failedCount,
            'All 200 duplicate sales should fail.'
        );

        System.assertEquals(
            BATCH_SIZE,
            [
                SELECT COUNT()
                FROM Property_Transaction__c
                WHERE Transaction_Status__c = 'Completed'
            ],
            'Only the original 200 sales should exist.'
        );
    }

    // BT06: Update 200 Pending transactions to Completed
    @IsTest
    static void bulkPendingToCompleted() {

        List<Property__c> properties = getProperties();

        List<Property_Transaction__c> transactions =
            createTransactions(properties, 'Pending');

        System.assertEquals(BATCH_SIZE, transactions.size());

        insert transactions;

        System.assertEquals(
            BATCH_SIZE,
            [
                SELECT COUNT()
                FROM Property__c
                WHERE Name LIKE 'Bulk Test Property %'
                AND Listing_Status__c = 'Available'
            ],
            'Pending transactions should not mark properties Sold.'
        );

for (Property_Transaction__c txn : transactions) {
    txn.Transaction_Status__c = 'Completed';
}
        Test.startTest();

        update transactions;

        verifyGovernorLimits('BT06 - Pending to Completed');

        Test.stopTest();

        System.assertEquals(
            BATCH_SIZE,
            [
                SELECT COUNT()
                FROM Property_Transaction__c
                WHERE Transaction_Status__c = 'Completed'
            ],
            'All 200 transactions should be completed.'
        );

        System.assertEquals(
            BATCH_SIZE,
            [
                SELECT COUNT()
                FROM Property__c
                WHERE Name LIKE 'Bulk Test Property %'
                AND Listing_Status__c = 'Sold'
            ],
            'All 200 properties should be marked Sold.'
        );
    }
}
