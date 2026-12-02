import { LightningElement, api } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class PropertyForm extends LightningElement {
    @api recordId;
    @api isOpen = false;

    isSaving = false;
    errorMessage;

    get title() {
        return this.recordId ? 'Edit Property' : 'New Property';
    }

    handleLoad() {
        this.errorMessage = undefined;
    }

    handleSubmit() {
        this.isSaving = true;
        this.errorMessage = undefined;
    }

    handleSuccess(event) {
        this.isSaving = false;
        this.dispatchEvent(new ShowToastEvent({
            title: 'Success',
            message: this.recordId ? 'Property updated' : 'Property created',
            variant: 'success'
        }));
        this.dispatchEvent(new CustomEvent('saved', { detail: { id: event.detail.id } }));
    }

    handleError(event) {
        this.isSaving = false;
        const detail = event.detail;
        this.errorMessage = (detail && (detail.detail || detail.message)) || 'Could not save the property.';
    }

    handleCancel() {
        this.errorMessage = undefined;
        this.dispatchEvent(new CustomEvent('close'));
    }
}