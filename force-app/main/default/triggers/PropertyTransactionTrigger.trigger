trigger PropertyTransactionTrigger on Property_Transaction__c (before insert, before update, after insert, after update) {
    if (Trigger.isBefore) {
        PropertyTransactionTriggerHandler.beforeInsertOrUpdate(Trigger.new, Trigger.oldMap);
    } else {
        PropertyTransactionTriggerHandler.afterInsertOrUpdate(Trigger.new, Trigger.oldMap);
    }
}