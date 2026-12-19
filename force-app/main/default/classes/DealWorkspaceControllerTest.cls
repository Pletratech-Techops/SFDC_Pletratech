@isTest
private class DealWorkspaceControllerTest {

    @TestSetup
    static void setup() {
        Account acc = new Account(Name = 'Test Account');
        insert acc;

        Opportunity opp = new Opportunity(
            Name = 'Test Deal',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30)
        );
        insert opp;

        Opportunity emptyOpp = new Opportunity(
            Name = 'Empty Deal',
            AccountId = acc.Id,
            StageName = 'Prospecting',
            CloseDate = Date.today().addDays(30)
        );
        insert emptyOpp;

        Product2 prod = new Product2(Name = 'Test Product', IsActive = true);
        insert prod;

        PricebookEntry pbe = new PricebookEntry(
            Pricebook2Id = Test.getStandardPricebookId(),
            Product2Id = prod.Id,
            UnitPrice = 100,
            IsActive = true
        );
        insert pbe;

        insert new OpportunityLineItem(
            OpportunityId = opp.Id,
            PricebookEntryId = pbe.Id,
            Quantity = 2,
            UnitPrice = 100
        );
    }

    @isTest
    static void getProducts_returnsLineItems() {
        Opportunity opp = [SELECT Id FROM Opportunity WHERE Name = 'Test Deal' LIMIT 1];

        Test.startTest();
        List<OpportunityLineItem> result = DealWorkspaceController.getProducts(opp.Id);
        Test.stopTest();

        Assert.areEqual(1, result.size(), 'Expected one product line');
        Assert.areEqual(2, result[0].Quantity, 'Quantity should match');
    }

    @isTest
    static void getProducts_returnsEmptyWhenNoProducts() {
        Opportunity opp = [SELECT Id FROM Opportunity WHERE Name = 'Empty Deal' LIMIT 1];

        List<OpportunityLineItem> result = DealWorkspaceController.getProducts(opp.Id);

        Assert.areEqual(0, result.size(), 'Expected no product lines');
    }

    @isTest
    static void getQuotes_returnsQuotesForOpportunity() {
        Opportunity opp = [SELECT Id FROM Opportunity WHERE Name = 'Test Deal' LIMIT 1];
        insert new Quote(Name = 'Test Quote', OpportunityId = opp.Id);

        List<Quote> result = DealWorkspaceController.getQuotes(opp.Id);

        Assert.areEqual(1, result.size(), 'Expected one quote');
        Assert.areEqual('Test Quote', result[0].Name, 'Quote name should match');
    }

    @isTest
    static void getQuotes_returnsEmptyWhenNone() {
        Opportunity opp = [SELECT Id FROM Opportunity WHERE Name = 'Empty Deal' LIMIT 1];

        Assert.areEqual(0, DealWorkspaceController.getQuotes(opp.Id).size(), 'Expected no quotes');
    }

}