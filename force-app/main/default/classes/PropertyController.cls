public with sharing class PropertyController {

    @AuraEnabled(cacheable=true)
    public static List<Property__c> getProperties(Integer offsetSize) {

       

        return [
            SELECT Id, Name, Rent__c, Status__c, Furnishing_Status__c
            FROM Property__c
            LIMIT :25
            OFFSET :offsetSize
        ];
    }

    @AuraEnabled(cacheable=true)
    public static Integer getTotalPropertyCount() {
        return [SELECT COUNT() FROM Property__c];
    }
}