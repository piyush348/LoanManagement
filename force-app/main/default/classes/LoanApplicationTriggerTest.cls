@IsTest
private class LoanApplicationTriggerTest {

    @IsTest
    static void testEligibleLoan() {

        Customer__c customer = new Customer__c(
            Name = 'Eligible Customer',
            Monthly_Income__c = 30000,
            Date_Of_Birth__c = Date.newInstance(1998, 5, 15)
        );
        insert customer;

        Loan_Application__c loan = new Loan_Application__c(
            Customer__c = customer.Id,
            Loan_Amount__c = 200000,
            Loan_Type__c = 'Personal Loan',
            Lone_Tenure__c = 24,
            Interest_Rate__c = 10,
            Loan_Status__c = 'Draft'
        );

        insert loan;

        Loan_Application__c savedLoan = [
            SELECT Eligibility_Status__c
            FROM Loan_Application__c
            WHERE Id = :loan.Id
        ];

        System.assertEquals(
           'Eligible',
           savedLoan.Eligibility_Status__c
        );
    }

    @IsTest
    static void testIneligibleLoan() {

        Customer__c customer = new Customer__c(
            Name = 'Ineligible Customer',
            Monthly_Income__c = 20000,
            Date_Of_Birth__c = Date.newInstance(1998, 5, 15)
        );
        insert customer;

        Loan_Application__c loan = new Loan_Application__c(
            Customer__c = customer.Id,
            Loan_Amount__c = 200000,
            Loan_Type__c = 'Personal Loan',
            Lone_Tenure__c = 24,
            Interest_Rate__c = 10,
            Loan_Status__c = 'Draft'
        );

        insert loan;

        Loan_Application__c savedLoan = [
            SELECT Eligibility_Status__c
            FROM Loan_Application__c
            WHERE Id = :loan.Id
        ];

       System.assertEquals(
         'Not Eligible',
          savedLoan.Eligibility_Status__c
        );
    }
}