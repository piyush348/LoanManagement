import { LightningElement, wire } from 'lwc';
import getLoanApplications from '@salesforce/apex/LoanDashboardController.getLoanApplications';

const COLUMNS = [
    { label: 'Loan Application', fieldName: 'Name' },
    { label: 'Customer', fieldName: 'CustomerName' },
    { label: 'Loan Amount', fieldName: 'Loan_Amount__c', type: 'currency' },
    { label: 'Monthly EMI', fieldName: 'MONTHLY_EMI__c', type: 'currency' },
    { label: 'Eligibility', fieldName: 'Eligibility_Status__c' },
    { label: 'Loan Status', fieldName: 'Loan_Status__c' }
];

export default class LoanDashboard extends LightningElement {

    columns = COLUMNS;
    loans;
    filteredLoans;
    error;

    @wire(getLoanApplications)
    wiredLoans({ error, data }) {
        if (data) {
            this.loans = data.map(loan => ({
                ...loan,
                CustomerName: loan.Customer__r ? loan.Customer__r.Name : ''
            }));
            this.filteredLoans = [...this.loans];
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.loans = undefined;
        }
    }
    handleSearch(event){
       const searchKey = event.target.value.toLowerCase();
       this.filteredLoans = this.loans.filter(
          loan =>
            (loan.Name && loan.Name.toLowerCase().includes(searchKey)) ||
            (loan.CustomerName && loan.CustomerName.toLowerCase().includes(searchKey))
        );
    }
}