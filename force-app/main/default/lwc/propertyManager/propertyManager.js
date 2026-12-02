import { LightningElement, wire } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import { refreshApex } from '@salesforce/apex';
import getProperties from '@salesforce/apex/PropertyController.getProperties';

const DEBOUNCE_MS = 300;

export default class PropertyManager extends NavigationMixin(LightningElement) {
    searchKey = '';
    propertyType = '';
    listingStatus = '';
    minPrice = null;
    maxPrice = null;

    rows = [];
    error;
    isLoading = true;
    wiredResult;
    timer;

    showForm = false;
    selectedId;

    typeOptions = [
        { label: 'All', value: '' }, { label: 'Residential', value: 'Residential' },
        { label: 'Commercial', value: 'Commercial' }, { label: 'Land', value: 'Land' }
    ];
    statusOptions = [
        { label: 'All', value: '' }, { label: 'Available', value: 'Available' },
        { label: 'Under Offer', value: 'Under Offer' }, { label: 'Sold', value: 'Sold' }
    ];

    @wire(getProperties, {
        searchKey: '$searchKey', propertyType: '$propertyType', listingStatus: '$listingStatus',
        minPrice: '$minPrice', maxPrice: '$maxPrice'
    })
    wiredProperties(result) {
        this.wiredResult = result;
        const { data, error } = result;
        if (data) {
            this.rows = data;
            this.error = undefined;
        } else if (error) {
            this.error = error.body ? error.body.message : 'Could not load properties';
            this.rows = [];
        }
        this.isLoading = false;
    }

    get properties() {
        return this.rows.map((p) => ({ ...p, ownerName: p.Owner__r ? p.Owner__r.Name : 'Not assigned' }));
    }
    get isEmpty() {
        return !this.isLoading && !this.error && this.rows.length === 0;
    }

    handleSearch(e) {
        const value = e.target.value;
        window.clearTimeout(this.timer);
        this.timer = window.setTimeout(() => { this.searchKey = value; }, DEBOUNCE_MS);
    }
    handleType(e) { this.propertyType = e.detail.value; }
    handleStatus(e) { this.listingStatus = e.detail.value; }
    handleMin(e) { this.minPrice = e.target.value ? Number(e.target.value) : null; }
    handleMax(e) { this.maxPrice = e.target.value ? Number(e.target.value) : null; }

    handleNew() { this.selectedId = undefined; this.showForm = true; }
    handleEdit(e) { this.selectedId = e.target.dataset.id; this.showForm = true; }
    handleClose() { this.showForm = false; }
    handleSaved() {
        this.showForm = false;
        this.isLoading = true;
        refreshApex(this.wiredResult).finally(() => { this.isLoading = false; });
    }

    handleView(e) {
        this[NavigationMixin.Navigate]({
            type: 'standard__recordPage',
            attributes: { recordId: e.target.dataset.id, objectApiName: 'Property__c', actionName: 'view' }
        });
    }
}