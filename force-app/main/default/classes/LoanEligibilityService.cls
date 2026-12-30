public class LoanEligibilityService {

    // Method 1: Check eligibility using income and loan amount
    public static Boolean checkEligibility(
        Decimal monthlyIncome,
        Decimal loanAmount
    ) {
        if (monthlyIncome == null || loanAmount == null) {
            return false;
        }

        if (monthlyIncome < 25000) {
            return false;
        }

        if (loanAmount <= 0) {
            return false;
        }

        if (loanAmount > monthlyIncome * 20) {
            return false;
        }

        return true;
    }

    // Method 2: Check eligibility using Loan Application ID
    public static Boolean checkLoanApplicationEligibility(
        Id loanApplicationId
    ) {
        if (loanApplicationId == null) {
            return false;
        }

        List<Loan_Application__c> applications = [
            SELECT Id,
                   Loan_Amount__c,
                   Customer__r.Monthly_Income__c
            FROM Loan_Application__c
            WHERE Id = :loanApplicationId
            LIMIT 1
        ];

        if (applications.isEmpty()) {
            return false;
        }

        Loan_Application__c loan = applications[0];

        if (loan.Customer__r == null) {
            return false;
        }

        return checkEligibility(
            loan.Customer__r.Monthly_Income__c,
            loan.Loan_Amount__c
        );
    }
}