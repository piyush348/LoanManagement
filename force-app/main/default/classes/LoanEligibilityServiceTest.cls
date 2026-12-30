@IsTest
private class LoanEligibilityServiceTest {

    @IsTest
    static void testEligibleCustomer() {
        Boolean result = LoanEligibilityService.checkEligibility(
            30000, 200000
        );
        System.assertEquals(true, result);
    }

    @IsTest
    static void testLowIncome() {
        Boolean result = LoanEligibilityService.checkEligibility(
            20000, 200000
        );
        System.assertEquals(false, result);
    }

    @IsTest
    static void testHighLoanAmount() {
        Boolean result = LoanEligibilityService.checkEligibility(
            30000, 700000
        );
        System.assertEquals(false, result);
    }

    @IsTest
    static void testLoanApplicationEligibility() {

        Customer__c customer = new Customer__c(
         Name = 'Test Customer',
         Monthly_Income__c = 30000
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

        Boolean result =
            LoanEligibilityService.checkLoanApplicationEligibility(
                loan.Id
            );

        System.assertEquals(
            true,
            result,
            'Customer should be eligible for this loan'
        );
    }
}