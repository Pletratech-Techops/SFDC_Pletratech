import { LightningElement, api, wire } from 'lwc';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';
import NAME_FIELD from '@salesforce/schema/Opportunity.Name';
import STAGE_FIELD from '@salesforce/schema/Opportunity.StageName';
import AMOUNT_FIELD from '@salesforce/schema/Opportunity.Amount';
import CLOSE_DATE_FIELD from '@salesforce/schema/Opportunity.CloseDate';

const FIELDS = [NAME_FIELD, STAGE_FIELD, AMOUNT_FIELD, CLOSE_DATE_FIELD];

export default class DealWorkspace extends LightningElement {
    @api recordId;

    activeTab = 'products';

    @wire(getRecord, { recordId: '$recordId', fields: FIELDS })
    opportunity;

    get name()      { return getFieldValue(this.opportunity.data, NAME_FIELD); }
    get stage()     { return getFieldValue(this.opportunity.data, STAGE_FIELD); }
    get amount()    { return getFieldValue(this.opportunity.data, AMOUNT_FIELD); }
    get closeDate() { return getFieldValue(this.opportunity.data, CLOSE_DATE_FIELD); }

    handleTabActive(event) {
        this.activeTab = event.target.value;
    }

    get isProductsTab() { return this.activeTab === 'products'; }
    get isQuoteTab()    { return this.activeTab === 'quote'; }
    get isSyncTab()     { return this.activeTab === 'sync'; }

    get isLoading() {
        return !this.opportunity.data && !this.opportunity.error;
    }

    get hasError() {
        return !!this.opportunity.error;
    }

    get errorMessage() {
        return this.opportunity.error?.body?.message ?? 'Something went wrong. Please refresh the page.';
    }

    handleNoteChange(event) {
        this.quoteNote = event.target.value;
    }
}