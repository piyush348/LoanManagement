trigger LoanApplicationTrigger on Loan_Application__c (before insert) {

    Set<Id> customerIds = new Set<Id>();

    // Collect Customer IDs
    for (Loan_Application__c loan : Trigger.new) {
        if (loan.Customer__c != null) {
            customerIds.add(loan.Customer__c);
        }
    }

    // Retrieve customer income
    Map<Id, Customer__c> customerMap = new Map<Id, Customer__c>();

    if (!customerIds.isEmpty()) {
        customerMap = new Map<Id, Customer__c>([
            SELECT Id, Monthly_Income__c
            FROM Customer__c
            WHERE Id IN :customerIds
        ]);
    }

    // Check eligibility for each loan
    for (Loan_Application__c loan : Trigger.new) {

        loan.Eligibility_Status__c = 'Not Eligible';

        if (loan.Customer__c == null ||
            !customerMap.containsKey(loan.Customer__c)) {
            continue;
        }

        Customer__c customer = customerMap.get(loan.Customer__c);

        Boolean eligible = LoanEligibilityService.checkEligibility(
            customer.Monthly_Income__c,
            loan.Loan_Amount__c
        );

        if (eligible) {
            loan.Eligibility_Status__c = 'Eligible';
        }
    }
}