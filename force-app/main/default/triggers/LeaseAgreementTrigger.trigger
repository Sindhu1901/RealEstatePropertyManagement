trigger LeaseAgreementTrigger on Lease_Agreement__c (after insert) {
    if (Trigger.isAfter && Trigger.isInsert) {
        LeaseAgreementTriggerHandler.afterInsert(Trigger.new);
		LeaseAgreementTriggerHandler.createTaskForAdmin(Trigger.new);
    }
}