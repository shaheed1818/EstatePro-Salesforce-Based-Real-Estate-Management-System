public with sharing class PropertyTriggerHandler {

    public static void beforeUpdate(List<Property__c> newProps, Map<Id, Property__c> oldMap) {
        PropertyService.validateSoldStatus(newProps, oldMap);
    }
}