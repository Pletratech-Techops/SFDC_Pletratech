public with sharing class DealWorkspaceController {

    @AuraEnabled(cacheable=true)
    public static List<OpportunityLineItem> getProducts(Id opportunityId) {
        return [
            SELECT Id, Name, Quantity, UnitPrice, TotalPrice
            FROM OpportunityLineItem
            WHERE OpportunityId = :opportunityId
            WITH USER_MODE
            ORDER BY Name
            LIMIT 100
        ];
    }

        @AuraEnabled(cacheable=true)
        public static List<Quote> getQuotes(Id opportunityId) {
            return [
                SELECT Id, Name, QuoteNumber, Status, GrandTotal, ExpirationDate
                FROM Quote
                WHERE OpportunityId = :opportunityId
                WITH USER_MODE
                ORDER BY CreatedDate DESC
                LIMIT 50
            ];
        }
}