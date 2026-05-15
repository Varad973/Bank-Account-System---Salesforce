public class BankAccountController {
    public Bank_Account__c acc {get; set;}
    public List<Bank_Account__c> accList {get; set;}

    public BankAccountController() {
        acc = new Bank_Account__c();
        refreshList();
    }

    public void refreshList() {
        accList = [SELECT Name, Customer_Name__c, Email__c, Account_Type__c, Balance__c, Date_of_Birth__c
                   FROM Bank_Account__c ORDER BY CreatedDate DESC];
    }

    public PageReference saveAccount() {
        try {
            insert acc;
            acc = new Bank_Account__c(); // Clear form
            refreshList();
        } catch (Exception e) {
            ApexPages.addMessages(e);
        }
        return null;
    }
}
