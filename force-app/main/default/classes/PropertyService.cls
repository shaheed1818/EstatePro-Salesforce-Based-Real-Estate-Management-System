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
}