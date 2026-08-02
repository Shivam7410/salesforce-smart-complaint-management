trigger ComplaintTrigger on Complaint__c (before insert) {
    for (Complaint__c complaint : Trigger.new) {
        if (complaint.Status__c == null) {
            complaint.Status__c = 'New';
        }
    }
}