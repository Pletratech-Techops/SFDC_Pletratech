import { LightningElement, api, wire } from 'lwc';
import getQuotes from '@salesforce/apex/DealWorkspaceController.getQuotes';

const COLUMNS = [
    { label: 'Quote #', fieldName: 'QuoteNumber' },
    { label: 'Name', fieldName: 'Name' },
    { label: 'Status', fieldName: 'Status' },
    { label: 'Total', fieldName: 'GrandTotal', type: 'currency' },
    { label: 'Expires', fieldName: 'ExpirationDate', type: 'date-local' }
];

export default class DealQuotes extends LightningElement {
    @api opportunityId;
    columns = COLUMNS;

    @wire(getQuotes, { opportunityId: '$opportunityId' })
    quotes;

    get isLoading() { return !this.quotes.data && !this.quotes.error; }
    get hasError()  { return !!this.quotes.error; }
    get isEmpty()   { return this.quotes.data && this.quotes.data.length === 0; }

    get errorMessage() {
        return this.quotes.error?.body?.message ?? 'Could not load quotes.';
    }
}