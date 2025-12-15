import { LightningElement, wire, track,api } from 'lwc';
import getProperties from '@salesforce/apex/PropertyController.getProperties';
import getTotalPropertyCount from '@salesforce/apex/PropertyController.getTotalPropertyCount';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { refreshApex } from '@salesforce/apex';

const actions = [
    { label: 'View', name: 'view' }
];

const COLUMNS = [
    { label: 'Property Name', fieldName: 'Name' },
    { label: 'Rent', fieldName: 'Rent__c', type: 'currency' },
    { label: 'Status', fieldName: 'Status__c' },
    {
        type: 'action',
        typeAttributes: { rowActions: actions }
    }
];


export default class PropertyListView extends LightningElement {
    columns = COLUMNS;
   
    @track properties;
   @api recordId;
 @api wiredPropertyResult;
     totalPages=0;
    pageNumber = 1;
    OffSet = 0;

    // 🔹 Wire property records
    @wire(getProperties, { offsetSize:'$OffSet' })

    wiredProperties(result) {
         this.wiredPropertyResult = result;
        if (result.data) {
            this.properties = result.data;
        } else if (result.error) {
            console.error(result.error);
        }
    }

    // 🔹 Wire total record count
    @wire(getTotalPropertyCount)
    wiredCount({ data, error }) {
        if (data) {
           
            this.totalPages = Math.ceil(data / 25);
        }
    }

    // 🔹 Pagination Handlers
    handleNext() {
        if (this.pageNumber < this.totalPages) {
            this.pageNumber++;
            this.OffSet = this.OffSet + 25;
        }
    }

    handlePrevious() {
        if (this.pageNumber > 1) {
            this.pageNumber--;
             this.OffSet = this.OffSet - 25;
        }
    }
     handleRowAction(event) {
    const actionName = event.detail.action.name;
    const row = event.detail.row.Id;
       

    if (actionName === 'view') {
     
     this.recordId=row;
    }
}

  // Property record Id comes from parent / datatable

    handleSuccess(event) {
           refreshApex(this.wiredPropertyResult);
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Success',
                message: 'Property updated successfully',
                variant: 'success'
            })
        );
    }

    handleError(event) {
        this.dispatchEvent(
            new ShowToastEvent({
                title: 'Error',
                message: 'Error while updating property',
                variant: 'error'
            })
        );
    }


}