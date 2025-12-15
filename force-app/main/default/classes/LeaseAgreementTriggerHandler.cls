public class LeaseAgreementTriggerHandler {

    public static void afterInsert(List<Lease_Agreement__c> leaseList) {

        Set<Id> propertyIds = new Set<Id>();

        
        for (Lease_Agreement__c lease : leaseList) {
            if (lease.Property__c != null) {
                propertyIds.add(lease.Property__c);
            }
        }

        
        List<Property__c> propertiesToUpdate = [
            SELECT Id, Status__c
            FROM Property__c
            WHERE Id IN :propertyIds
        ];

        
        for (Property__c prop : propertiesToUpdate) {
            prop.Status__c = 'Occupied';
        }

        
        if (!propertiesToUpdate.isEmpty()) {
            update propertiesToUpdate;
        }
    }

public static void createTaskForAdmin(List<Lease_Agreement__c> leaseList) {

        
        User adminUser = [
            SELECT Id 
            FROM User 
            WHERE Profile.Name = 'System Administrator'
            AND IsActive = true
            LIMIT 1
        ];

        List<Task> taskList = new List<Task>();

        
        for (Lease_Agreement__c lease : leaseList) {

            Task t = new Task();
            t.Subject = 'Verify Lease Agreement';
            t.OwnerId = adminUser.Id;   
            t.WhatId = lease.Id;        
            t.Status = 'Not Started';
            t.Priority = 'High';

            taskList.add(t);
        }

        
        if (!taskList.isEmpty()) {
            insert taskList;
        }
    }
}