trigger PropertyTransactionTrigger on Property_Transaction__c (after insert, after update) {
    PropertyTransactionTriggerHandler.afterInsertOrUpdate(Trigger.new, Trigger.oldMap);
}