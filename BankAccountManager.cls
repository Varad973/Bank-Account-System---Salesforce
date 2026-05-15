public class BankAccountManager {

    // 1. Add Bank Account
    public static void addAccount(String customerName, String email, Date dob, String accountType, Decimal balance) {
        Bank_Account__c acc = new Bank_Account__c(
            Customer_Name__c = customerName,
            Email__c = email,
            Date_of_Birth__c = dob,
            Account_Type__c = accountType,
            Balance__c = balance
        );
        insert acc;
        System.debug('Bank Account created successfully! Account No: ' + acc.Name);
    }

    // 2. View All Accounts
    public static void viewAccounts() {
        List<Bank_Account__c> accList = [SELECT Name, Customer_Name__c, Email__c, Account_Type__c, Balance__c FROM Bank_Account__c];
        System.debug('--- Bank Account List ---');
        for (Bank_Account__c a : accList) {
            System.debug('Account No: ' + a.Name + ' | Name: ' + a.Customer_Name__c + ' | Type: ' + a.Account_Type__c + ' | Balance: ' + a.Balance__c);
        }
    }

    // 3. Update Balance
    public static void updateBalance(String accountNo, Decimal newBalance) {
        Bank_Account__c acc = [SELECT Id FROM Bank_Account__c WHERE Name = :accountNo LIMIT 1];
        acc.Balance__c = newBalance;
        update acc;
        System.debug('Balance updated for Account No: ' + accountNo);
    }

    // 4. Delete Account
    public static void deleteAccount(String accountNo) {
        Bank_Account__c acc = [SELECT Id FROM Bank_Account__c WHERE Name = :accountNo LIMIT 1];
        delete acc;
        System.debug('Bank Account deleted successfully.');
    }
}
