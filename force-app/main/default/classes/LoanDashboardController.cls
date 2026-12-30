public with sharing class LoanDashboardController {

    @AuraEnabled(cacheable=true)
    public static List<Loan_Application__c> getLoanApplications() {
        return [
            SELECT Id,
                   Name, Customer__r.Name, Loan_Amount__c, MONTHLY_EMI__c, Eligibility_Status__c, Loan_Status__c
                   FROM Loan_Application__c
                   ORDER BY CreatedDate DESC
                   LIMIT 100
        ];
    }
}