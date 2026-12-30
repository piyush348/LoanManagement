import { LightningElement } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class LoanApplicationForm extends LightningElement {

    recordId;

    handleSuccess(event) {
        const recordId = event.detail.id;
        this.recordId = recordId;

        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Success',
                message: 'Loan Application created successfully!',
                variant: 'success'
            })
        );

        console.log('Created Loan Application Id: ', recordId);
    }

    handleError(event) {
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Error',
                message: 'Unable to create Loan Application.',
                variant: 'error'
            })
        );

        console.error('LoanApplication Error:', event.detail);
    }
}