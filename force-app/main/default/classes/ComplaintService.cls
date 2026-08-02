public with sharing class ComplaintService {

    @AuraEnabled(cacheable=true)
    public static List<Complaint__c> getComplaints() {
        return [
            SELECT Name, Subject__c, Status__c, Priority__c
            FROM Complaint__c
            ORDER BY CreatedDate DESC
        ];
    }
}