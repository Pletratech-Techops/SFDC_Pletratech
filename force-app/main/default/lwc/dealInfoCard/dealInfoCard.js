import { LightningElement, api } from 'lwc';

export default class DealInfoCard extends LightningElement {
    @api dealName;
    @api stage;

    connectedCallback() {
        console.log('dealInfoCard was created');
    }
}