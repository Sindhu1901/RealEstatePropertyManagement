import { LightningElement } from 'lwc';
import getFilteredProperties from '@salesforce/apex/PropertyFilterController.getFilteredProperties';

export default class PropertyFilter extends LightningElement {

    // Filters
    minPrice;
    maxPrice;
    status;
    furnishing;

    properties = [];

    // ✅ Availability Status options
    statusOptions = [
        { label: 'Available', value: 'Available' },
        { label: 'Occupied', value: 'Occupied' }
    ];

    // ✅ Furnishing Status options
    furnishingOptions = [
        { label: 'Furnished', value: 'Furnished' },
        { label: 'Semi-Furnished', value: 'Semi-Furnished' },
        { label: 'Unfurnished', value: 'Unfurnished' }
    ];

    // Datatable columns
    columns = [
        { label: 'Property Name', fieldName: 'Name' },
        { label: 'Rent', fieldName: 'Rent__c', type: 'currency' },
        { label: 'Availability', fieldName: 'Status__c' },
        { label: 'Furnishing', fieldName: 'Furnishing_Status__c' }
    ];

    // Handlers
    handleMinPrice(event) {
        this.minPrice = event.target.value;
    }

    handleMaxPrice(event) {
        this.maxPrice = event.target.value;
    }

    handleStatus(event) {
        this.status = event.target.value;
    }

    handleFurnishing(event) {
        this.furnishing = event.target.value;
    }

    // Apply filters
    applyFilters() {
        getFilteredProperties({
            minPrice: this.minPrice,
            maxPrice: this.maxPrice,
            status: this.status,
            furnishing: this.furnishing
        })
        .then(result => {
            this.properties = result;
        })
        .catch(error => {
            console.error('Error:', error);
        });
    }
}