import { LightningElement, api, wire } from 'lwc';
import getProducts from '@salesforce/apex/DealWorkspaceController.getProducts';

const COLUMNS = [
    { label: 'Product', fieldName: 'Name' },
    { label: 'Qty', fieldName: 'Quantity', type: 'number' },
    { label: 'Unit Price', fieldName: 'UnitPrice', type: 'currency' },
    { label: 'Total', fieldName: 'TotalPrice', type: 'currency' }
];

export default class DealProducts extends LightningElement {
    @api opportunityId;
    columns = COLUMNS;

    @wire(getProducts, { opportunityId: '$opportunityId' })
    products;

    get isLoading() {
        return !this.products.data && !this.products.error;
    }

    get hasError() {
        return !!this.products.error;
    }

    get errorMessage() {
        return this.products.error?.body?.message ?? 'Could not load products.';
    }

    get isEmpty() {
        return this.products.data && this.products.data.length === 0;
    }
}