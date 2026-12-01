public with sharing class PropertyTransactionTriggerHandler {

    public static void afterInsertOrUpdate(List<Property_Transaction__c> newTxns,
                                           Map<Id, Property_Transaction__c> oldMap) {
        Set<Id> propertyIds = new Set<Id>();
        for (Property_Transaction__c t : newTxns) {
            Boolean becameCompleted = t.Transaction_Status__c == 'Completed'
                && t.Property__c != null
                && (oldMap == null || oldMap.get(t.Id) == null
                    || oldMap.get(t.Id).Transaction_Status__c != 'Completed');
            if (becameCompleted) {
                propertyIds.add(t.Property__c);
            }
        }
        if (!propertyIds.isEmpty()) {
            PropertyService.markPropertiesSold(propertyIds);
        }
    }
}