// =========================================
// BANK ACCOUNT SYSTEM — Execute Anonymous
// Change 'choice' to test different options
// =========================================

Integer choice = 1; // Change this number (1=Add, 2=View, 3=Update, 4=Delete)

// Input Data (change as needed)
String customerName   = 'Raj Sharma';
String email          = 'raj@example.com';
Date   dob            = Date.newInstance(1995, 8, 15);
String accountType    = 'Savings';
Decimal balance       = 15000.00;
String accountNoTarget = 'ACC-0001'; // Use actual auto-number from your org

switch on choice {
    when 1 {
        BankAccountManager.addAccount(customerName, email, dob, accountType, balance);
    }
    when 2 {
        BankAccountManager.viewAccounts();
    }
    when 3 {
        BankAccountManager.updateBalance(accountNoTarget, 25000.00);
    }
    when 4 {
        BankAccountManager.deleteAccount(accountNoTarget);
    }
    when else {
        System.debug('Invalid Choice! Please enter 1, 2, 3, or 4.');
    }
}
