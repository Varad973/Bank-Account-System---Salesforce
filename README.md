# 🏦 Bank Account System — Salesforce

A **menu-driven Bank Account Management System** built on the Salesforce platform using the **Model-View-Controller (MVC)** architecture. This project covers full CRUD operations via an Apex backend, a Visualforce frontend, and a simulated menu-driven console using Execute Anonymous.

---

## 📋 Table of Contents
- [Overview](#overview)
- [Tech Stack](#tech-stack)
- [Architecture](#architecture)
- [Step 1 — Create the Custom Object](#step-1--create-the-custom-object)
- [Step 2 — Create the Apex Class (CRUD Logic)](#step-2--create-the-apex-class-crud-logic)
- [Step 3 — Implementing the Menu](#step-3--implementing-the-menu)
- [Step 4 — Testing & Logs](#step-4--testing--logs)
- [Step 5 — Apex Controller for Visualforce](#step-5--apex-controller-for-visualforce)
- [Step 6 — The Visualforce Page](#step-6--the-visualforce-page)

---

## Overview

This project simulates a menu-driven Bank Account System inside Salesforce. Using a numbered `choice` variable in the Execute Anonymous window, users can run ADD, VIEW, UPDATE, and DELETE operations — mimicking the behavior of a traditional console menu.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Platform | Salesforce (Developer Org) |
| Backend | Apex Classes |
| Frontend | Visualforce Page |
| Database | Salesforce Custom Object (`Bank_Account__c`) |
| Testing | Execute Anonymous (Developer Console) |

---

## Architecture

```
┌────────────────────────────────────────────┐
│             Visualforce Page               │  ← View (UI)
│        (BankAccountManagement.page)        │
└───────────────────┬────────────────────────┘
                    │
                    ▼
┌────────────────────────────────────────────┐
│           Apex Controller                  │  ← Controller (Logic)
│  (BankAccountManager / BankAccountController) │
└───────────────────┬────────────────────────┘
                    │
                    ▼
┌────────────────────────────────────────────┐
│         Salesforce Custom Object           │  ← Model (Data)
│            (Bank_Account__c)               │
└────────────────────────────────────────────┘
```

---

## Step 1 — Create the Custom Object

### 1.1 Create the Custom Object
1. Go to **Setup** → **Object Manager** → **Create** → **Custom Object**
2. **Label:** `Bank Account`
3. **Plural Label:** `Bank Accounts`
4. **Record Name:** `Account No` → Data Type: `Auto Number` → Format: `ACC-{0000}`
5. Click **Save**

### 1.2 Add Custom Fields
Navigate to **Fields & Relationships** on `Bank_Account__c` and create:

| Field Label | API Name | Data Type |
|---|---|---|
| Customer Name | `Customer_Name__c` | Text(100) |
| Email | `Email__c` | Email |
| Date of Birth | `Date_of_Birth__c` | Date |
| Account Type | `Account_Type__c` | Picklist (`Savings`, `Current`, `Fixed Deposit`) |
| Balance | `Balance__c` | Currency |

---

## Step 2 — Create the Apex Class (CRUD Logic)

1. Open the **Developer Console** (Gear icon → Developer Console)
2. Go to **File** → **New** → **Apex Class**
3. Name it: `BankAccountManager`
4. Paste the code from `BankAccountManager.cls`
5. Click **Save** (`Cmd + S`)

---

## Step 3 — Implementing the Menu

1. Open the **Developer Console**
2. Press `Cmd + E` to open **Execute Anonymous** window
3. Paste the code from `BankAccountMenu_ExecuteAnonymous.cls`
4. **Change the `choice` number** to test different operations:

| Choice | Operation | Description |
|---|---|---|
| `1` | Add Account | Inserts a new `Bank_Account__c` record |
| `2` | View All | Queries and prints all bank account records |
| `3` | Update Balance | Updates the balance for a given Account No |
| `4` | Delete Account | Deletes the record matching the given Account No |

---

## Step 4 — Testing & Logs

1. Click **Execute** in the Execute Anonymous window
2. Check **Open Log** before executing
3. In the log viewer, check **Debug Only** to filter output
4. You will see output like:
```
USER_DEBUG | Bank Account created successfully! Account No: ACC-0001
USER_DEBUG | --- Bank Account List ---
USER_DEBUG | Account No: ACC-0001 | Name: Raj Sharma | Type: Savings | Balance: 15000
```

---

## Step 5 — Apex Controller for Visualforce

1. In the **Developer Console**, go to **File** → **New** → **Apex Class**
2. Name it: `BankAccountController`
3. Paste the code from `BankAccountController.cls`
4. Click **Save**

---

## Step 6 — The Visualforce Page

1. Go to **Setup** → search **Visualforce Pages** → click **New**
2. **Name:** `BankAccountManagement`
3. Paste the markup from `BankAccountManagement.page`
4. Click **Save**

### Access the Page
```
https://<your-org-domain>.salesforce.com/apex/BankAccountManagement
```

---

## Project Structure

```
salesforce-bank-account-system/
│
├── BankAccountManager.cls               # Static CRUD methods (Execute Anonymous)
├── BankAccountMenu_ExecuteAnonymous.cls # Menu script to run in Execute Anonymous
├── BankAccountController.cls            # Controller for Visualforce page
├── BankAccountManagement.page           # Visualforce UI — form + records table
└── README.md
```

---

> Built for educational purposes on the Salesforce Platform using Apex MVC.
