public with sharing class PropertyController {

    // Search + filter. Blank values mean "no filter".
    @AuraEnabled(cacheable=true)
    public static List<Property__c> getProperties(
        String searchKey, String propertyType, String listingStatus,
        Decimal minPrice, Decimal maxPrice
    ) {
        try {
            List<String> conditions = new List<String>();
            Map<String, Object> binds = new Map<String, Object>();

            if (String.isNotBlank(searchKey)) {
                binds.put('searchKey', '%' + searchKey.trim() + '%');
                conditions.add('(Name LIKE :searchKey OR City__c LIKE :searchKey)');
            }
            if (String.isNotBlank(propertyType)) {
                binds.put('propertyType', propertyType);
                conditions.add('Property_Type__c = :propertyType');
            }
            if (String.isNotBlank(listingStatus)) {
                binds.put('listingStatus', listingStatus);
                conditions.add('Listing_Status__c = :listingStatus');
            }
            if (minPrice != null) {
                binds.put('minPrice', minPrice);
                conditions.add('Price__c >= :minPrice');
            }
            if (maxPrice != null) {
                binds.put('maxPrice', maxPrice);
                conditions.add('Price__c <= :maxPrice');
            }

            String query = 'SELECT Id, Name, Property_Type__c, Listing_Status__c, Price__c, City__c, '
                + 'Address__c, Area_Sq_Ft__c, Bedrooms__c, Owner__r.Name FROM Property__c';
            if (!conditions.isEmpty()) {
                query += ' WHERE ' + String.join(conditions, ' AND ');
            }
            query += ' ORDER BY CreatedDate DESC LIMIT 200';

            return Database.queryWithBinds(query, binds, AccessLevel.USER_MODE);
        } catch (Exception e) {
            throw new AuraHandledException('Could not load properties: ' + e.getMessage());
        }
    }
    // Dashboard counts
    @AuraEnabled(cacheable=true)
    public static Map<String, Integer> getDashboardStats() {
        try {
            Map<String, Integer> stats = new Map<String, Integer>{
                'total' => 0, 'available' => 0, 'underOffer' => 0, 'sold' => 0,
                'enquiries' => 0, 'completedTransactions' => 0
            };
            for (AggregateResult ar : [
                SELECT Listing_Status__c status, COUNT(Id) cnt
                FROM Property__c WITH USER_MODE GROUP BY Listing_Status__c
            ]) {
                Integer cnt = (Integer) ar.get('cnt');
                String status = (String) ar.get('status');
                stats.put('total', stats.get('total') + cnt);
                if (status == 'Available') { stats.put('available', cnt); }
                else if (status == 'Under Offer') { stats.put('underOffer', cnt); }
                else if (status == 'Sold') { stats.put('sold', cnt); }
            }
            stats.put('enquiries', [SELECT COUNT() FROM Property_Enquiry__c WITH USER_MODE]);
            stats.put('completedTransactions', [
                SELECT COUNT() FROM Property_Transaction__c
                WHERE Transaction_Status__c = 'Completed' WITH USER_MODE
            ]);
            return stats;
        } catch (Exception e) {
            throw new AuraHandledException('Could not load dashboard: ' + e.getMessage());
        }
    }

    // Change status (not cacheable: it writes data)
    @AuraEnabled
    public static void updateListingStatus(Id propertyId, String newStatus) {
        try {
            Property__c p = new Property__c(Id = propertyId, Listing_Status__c = newStatus);
            update as user p;
        } catch (DmlException e) {
            throw new AuraHandledException(e.getDmlMessage(0));
        } catch (Exception e) {
            throw new AuraHandledException('Could not update status: ' + e.getMessage());
        }
    }
}