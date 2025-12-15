public with sharing class PropertyFilterController {

    @AuraEnabled
    public static List<Property__c> getFilteredProperties(
        Decimal minPrice,
        Decimal maxPrice,
        String status,
        String furnishing
    ) {
        String query =
        'SELECT Id, Name, Rent__c, Status__c, Furnishing_Status__c ' +
        'FROM Property__c WHERE Id != null';

  
        if(minPrice != null){
            query += ' AND Rent__c >= :minPrice';
        }
        if(maxPrice != null){
            query += ' AND Rent__c <= :maxPrice';
        }

        
        if(String.isNotBlank(status)){
            query += ' AND Status__c = :status';
        }

        
        if(String.isNotBlank(furnishing)){
            query += ' AND Furnishing_Status__c = :furnishing';
        }

        query += ' ORDER BY Rent__c ASC';

        return Database.query(query);
    }
}