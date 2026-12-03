public with sharing class PropertyService {

    public class PropertyException extends Exception {}

    // Blocks Sold status unless a Completed transaction exists
    public static void validateSoldStatus(List<Property__c> newProps, Map<Id, Property__c> oldMap) {
        Set<Id> soldIds = new Set<Id>();
        for (Property__c p : newProps) {
            Boolean becameSold = p.Listing_Status__c == 'Sold'
                && (oldMap == null || oldMap.get(p.Id) == null
                    || oldMap.get(p.Id).Listing_Status__c != 'Sold');
            if (becameSold && p.Id != null) {
                soldIds.add(p.Id);
            }
        }

        Set<Id> propsWithSale = new Set<Id>();
        if (!soldIds.isEmpty()) {
            for (Property_Transaction__c t : [
                SELECT Property__c FROM Property_Transaction__c
                WHERE Property__c IN :soldIds AND Transaction_Status__c = 'Completed'
            ]) {
                propsWithSale.add(t.Property__c);
            }
        }

        for (Property__c p : newProps) {
            Boolean becameSold = p.Listing_Status__c == 'Sold'
                && (oldMap == null || oldMap.get(p.Id) == null
                    || oldMap.get(p.Id).Listing_Status__c != 'Sold');
            if (becameSold && !propsWithSale.contains(p.Id)) {
                p.addError('A property cannot be marked Sold without a Completed transaction.');
            }
        }
    }

    // Marks properties as Sold after a transaction is Completed
    public static void markPropertiesSold(Set<Id> propertyIds) {
        List<Property__c> toUpdate = new List<Property__c>();
        for (Property__c p : [
            SELECT Id, Listing_Status__c FROM Property__c
            WHERE Id IN :propertyIds AND Listing_Status__c != 'Sold'
        ]) {
            p.Listing_Status__c = 'Sold';
            toUpdate.add(p);
        }
        if (!toUpdate.isEmpty()) {
            update toUpdate;
        }
    }
        // Blocks a second Completed transaction for the same property
    public static void validateSingleCompletedSale(List<Property_Transaction__c> newTxns,
                                                   Map<Id, Property_Transaction__c> oldMap) {
        Set<Id> propertyIds = new Set<Id>();
        Map<Id, Integer> completedInBatch = new Map<Id, Integer>();

        for (Property_Transaction__c t : newTxns) {
            Boolean becomingCompleted = t.Transaction_Status__c == 'Completed'
                && t.Property__c != null
                && (oldMap == null || oldMap.get(t.Id) == null
                    || oldMap.get(t.Id).Transaction_Status__c != 'Completed');
            if (becomingCompleted) {
                propertyIds.add(t.Property__c);
                Integer count = completedInBatch.containsKey(t.Property__c)
                    ? completedInBatch.get(t.Property__c) : 0;
                completedInBatch.put(t.Property__c, count + 1);
            }
        }
        if (propertyIds.isEmpty()) { return; }

        Set<Id> alreadySold = new Set<Id>();
        for (Property_Transaction__c existing : [
            SELECT Property__c FROM Property_Transaction__c
            WHERE Property__c IN :propertyIds AND Transaction_Status__c = 'Completed'
        ]) {
            alreadySold.add(existing.Property__c);
        }

        for (Property_Transaction__c t : newTxns) {
            Boolean becomingCompleted = t.Transaction_Status__c == 'Completed'
                && t.Property__c != null
                && (oldMap == null || oldMap.get(t.Id) == null
                    || oldMap.get(t.Id).Transaction_Status__c != 'Completed');
            if (becomingCompleted
                && (alreadySold.contains(t.Property__c) || completedInBatch.get(t.Property__c) > 1)) {
                t.addError('This property already has a Completed sale.');
            }
        }
    }
}