trigger PropertyTrigger on Property__c (before update) {
    PropertyTriggerHandler.beforeUpdate(Trigger.new, Trigger.oldMap);
}