@IsTest
public class LeaseAgreementTriggerHandlerTest {

    @IsTest
    static void testAfterInsert_PropertyUpdate_And_AdminTask() {

        // Property
        Property__c prop = new Property__c(
            Address__c = 'No 10, Test Street',
            City__c = 'Chennai',
            State__c = 'Tamil Nadu',
            Postal_Code__c = '600001',
            Country__c = 'India',
            Type__c = 'Residential',
            Rent__c = 25000,
            Description__c = 'Test Property',
            Status__c = 'Available'
        );
        insert prop;

        // Tenant (Name is Auto Number → DO NOT SET)
        Tenant__c tenant = new Tenant__c();
        insert tenant;

        // Admin User
        User adminUser = [
            SELECT Id FROM User
            WHERE Profile.Name = 'System Administrator'
            AND IsActive = true
            LIMIT 1
        ];

        // Dates (> 1 year)
        Date startDate = Date.today();
        Date endDate   = startDate.addMonths(13);

        Test.startTest();

        // Lease Agreement
        Lease_Agreement__c lease = new Lease_Agreement__c(
            Property__c = prop.Id,
            Tenant__c = tenant.Id,
            Status__c = 'Active',
            Start_Date__c = startDate,
            End_Date__c = endDate
        );
        insert lease;

        Test.stopTest();

        // Assert Property
        Property__c updatedProp = [
            SELECT Status__c FROM Property__c WHERE Id = :prop.Id
        ];
        System.assertEquals('Occupied', updatedProp.Status__c);

        // Assert Task
        List<Task> tasks = [
            SELECT Subject, OwnerId FROM Task WHERE WhatId = :lease.Id
        ];
        System.assertEquals(1, tasks.size());
        System.assertEquals('Verify Lease Agreement', tasks[0].Subject);
        System.assertEquals(adminUser.Id, tasks[0].OwnerId);
    }
}