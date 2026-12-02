import { LightningElement, wire } from 'lwc';
import getDashboardStats from '@salesforce/apex/PropertyController.getDashboardStats';

export default class PropertyDashboard extends LightningElement {
    stats;
    error;
    isLoading = true;

    @wire(getDashboardStats)
    wiredStats({ data, error }) {
        if (data) {
            this.stats = data;
            this.error = undefined;
        } else if (error) {
            this.error = error.body ? error.body.message : 'Could not load dashboard';
            this.stats = undefined;
        }
        this.isLoading = false;
    }

    get cards() {
        const s = this.stats || {};
        return [
            { label: 'Total Properties', value: s.total ?? 0 },
            { label: 'Available', value: s.available ?? 0 },
            { label: 'Under Offer', value: s.underOffer ?? 0 },
            { label: 'Sold', value: s.sold ?? 0 },
            { label: 'Total Enquiries', value: s.enquiries ?? 0 },
            { label: 'Completed Transactions', value: s.completedTransactions ?? 0 }
        ];
    }
}