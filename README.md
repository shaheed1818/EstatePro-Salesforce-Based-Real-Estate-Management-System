# EstatePro - Salesforce Based Real Estate Management System

EstatePro is a Salesforce application that helps a real estate agency manage properties, owners, buyer enquiries, property visits and sales from one place. The application combines Salesforce declarative automation, Apex business logic, Lightning Web Components, security configurations, reports and dashboards to streamline real estate operations.

## Problem Statement

Real estate agencies often keep listings, enquiries, visits and sales in separate spreadsheets. This makes it difficult to maintain accurate data, follow up with buyers, schedule property visits and measure sales performance.

EstatePro brings all of this into one Salesforce org with validation rules, automated workflows, guided user interfaces, role hierarchy, field history tracking and reports.

## Objectives

- Manage property listings with owner, assigned agent, status and price.
- Track buyer enquiries, property visits and completed sales.
- Automate follow-up tasks for new enquiries.
- Simplify property visit scheduling through a guided Screen Flow.
- Enforce business rules on property sales.
- Track changes to important property fields.
- Configure role hierarchy and permission-based application access.
- Provide reports and dashboards for monitoring real estate operations.
- Demonstrate configuration-driven Apex development using Custom Metadata Types.
- Verify bulk processing capabilities using 200-record Apex test scenarios.
- Validate application reliability through positive, negative, bulk and regression testing.
- Maintain high Apex code coverage and verify Governor Limit compliance.

## Technologies Used

- Salesforce Developer Edition
- Salesforce Lightning Experience
- Salesforce DX
- Visual Studio Code
- Salesforce CLI
- Apex
- Apex Triggers
- Apex Unit Testing
- Apex Bulk Testing
- Salesforce Governor Limits
- SOQL
- Lightning Web Components (LWC)
- Record-Triggered Flow
- Screen Flow
- Lightning App Builder
- Validation Rules
- Formula Fields
- Custom Metadata Types
- Field History Tracking
- Role Hierarchy
- Permission Sets
- Reports and Dashboards
- Git and GitHub

## Features

### 1. Property Management

- Create, edit and view property listings.
- Search properties by name or city.
- Filter properties by type, listing status and price.
- Maintain property details such as address, area, bedrooms, owner and assigned agent.
- Track property availability using Available, Under Offer and Sold statuses.

### 2. Property Dashboard

The EstatePro home page provides live counts of:

- Total properties
- Available properties
- Properties under offer
- Sold properties
- Buyer enquiries
- Completed transactions

The dashboard is developed using Lightning Web Components and Apex.

### 3. Buyer Enquiry Management

- Link buyer enquiries to properties and buyer Contacts.
- Track enquiry status throughout the sales process.
- Maintain enquiry dates and additional notes.
- Automatically create follow-up tasks for assigned property agents.

### 4. Property Visit Management

- Link property visits to properties, buyers and agents.
- Maintain visit date and time.
- Track visit status as Scheduled, Completed or Cancelled.
- Prevent newly created Scheduled visits from having a date and time in the past.
- Schedule visits through a guided Screen Flow.

### 5. Transaction and Commission Management

- Record property sales and transaction details.
- Maintain sale price, commission rate and transaction expenses.
- Automatically calculate commission using formula fields.

Commission Amount = Sale Price x Commission Rate

Net Commission = Commission Amount - Transaction Expenses

These calculations represent the agency commission, not the property profit.

### 6. Business Rule Enforcement

- A property can be updated to Sold only if it has a Completed transaction.
- Completing a transaction automatically marks the related property as Sold.
- Only one Completed sale is allowed per property.
- Property price and sale price must be positive.
- Commission rate must be within the permitted range.
- Newly created Scheduled property visits cannot have a date and time in the past.

These rules are implemented using Apex triggers, service classes and Salesforce validation rules.

### 7. Automated Enquiry Follow-Up

A Record-Triggered Flow automatically creates a follow-up Task whenever a new property enquiry is created.

- The Flow retrieves the related property.
- It checks whether an agent is assigned to the property.
- If an agent is assigned, a follow-up Task is created for that agent.
- The Task is linked to the property enquiry.
- The Task due date is set to two days after creation.
- If no agent is assigned, no Task is created.

Flow API Name: `Property_Enquiry_Follow_Up`

### 8. Property Visit Scheduling Screen Flow

A guided Screen Flow allows users to schedule property visits directly from the EstatePro application without manually opening the standard record creation form.

The Flow collects the following required inputs:

- Property
- Buyer
- Visit Date and Time

After submission, the Flow creates a Property Visit record and automatically sets its status to Scheduled.

The Flow includes:

- Property and Buyer lookup components.
- Required input validation.
- Automatic record creation.
- Success confirmation screen.
- Fault connector for error handling.
- User-friendly error messages.
- Integration with existing property visit validation rules.

The Screen Flow is embedded in a Lightning App Page and is accessible through the Schedule Property Visit navigation tab in EstatePro.

Flow API Name: `Schedule_Property_Visit`

#### Screen Flow Architecture

```text
Start
  |
  v
Enter Property Visit Details
  |
  v
Create Property Visit
  |
  +---------------------------+
  |                           |
  v                           v
Success Path              Fault Path
  |                           |
  v                           v
Visit Scheduled           Visit Scheduling
Successfully              Failed
  |                           |
  v                           v
 End                         End
```

### 9. Field History Tracking

Field History Tracking is enabled on the Property object to monitor changes to important business fields.

| Field | API Name |
| --- | --- |
| Price | Price__c |
| Listing Status | Listing_Status__c |
| Assigned Agent | Assigned_Agent__c |

The Property History related list allows users with appropriate access to review:

- Previous field values.
- Updated field values.
- User who made the change.
- Date and time of the change.

This improves accountability and provides an audit trail for important property updates.

### 10. Role Hierarchy and User Management

A role hierarchy is configured to represent the organizational structure of a real estate agency.

```text
Real Estate Director
        |
        v
Real Estate Manager
        |
        v
Property Agent
```

| Role | Responsibility |
| --- | --- |
| Real Estate Director | Oversees real estate operations and organizational performance. |
| Real Estate Manager | Manages property agents and monitors operational activities. |
| Property Agent | Manages property listings, buyer enquiries and property visits. |

Separate Salesforce users are configured for manager and property agent roles.

The manager and agent users are configured with Salesforce Platform licenses and the Standard Platform User profile.

The role hierarchy provides an organizational foundation for record access management. The existing Organization-Wide Defaults are retained to avoid affecting the application's current functionality.

### 11. Permission Set and Application Access

The EstatePro User permission set provides the permissions required to access and use the application.

Permission Set API Name: `EstatePro_User`

The permission set includes:

- Access to EstatePro custom objects.
- Read, Create and Edit object permissions.
- Required field-level permissions.
- Access to relevant Apex classes.
- Access to application tabs.
- Access to the EstatePro application.
- Run Flows permission for executing the property visit scheduling Screen Flow.

Application access has been tested using a Property Agent user.

### 12. Reports and Dashboards

EstatePro includes seven reports and a dashboard containing six widgets for monitoring real estate operations.

Reports and dashboards provide insights into:

- Property availability.
- Property listing status.
- Buyer enquiries.
- Property visits.
- Completed transactions.
- Sales and commission performance.

The reports and dashboard are organized within the EstatePro Reports folders.

Folder sharing is configured to provide Viewer access to:

- Real Estate Manager
- Property Agent

Folder access is configured separately from underlying object and record permissions.

### 13. Custom Metadata Types

EstatePro includes a public Custom Metadata Type (`EstatePro_Setting__mdt`) to demonstrate configuration-driven Apex development without modifying existing business automation.

The `Default_Settings` record stores the following configuration values:

| Configuration Field | API Name | Data Type | Default Value |
| --- | --- | --- | --- |
| Enquiry Follow-Up Days | Enquiry_Follow_Up_Days__c | Number (2,0) | 2 days |
| Default Commission Rate | Default_Commission_Rate__c | Percent (5,2) | 5% |

Both fields are required and subscriber-controlled. The metadata record is unprotected.

#### Apex Configuration Retrieval

The following anonymous Apex example retrieves the configuration using the `getInstance()` method:

```apex
EstatePro_Setting__mdt settings =
    EstatePro_Setting__mdt.getInstance('Default_Settings');

if (settings != null) {
    System.debug('EstatePro Configuration Loaded Successfully');
    System.debug('Enquiry Follow-Up Days: ' +
        settings.Enquiry_Follow_Up_Days__c);
    System.debug('Default Commission Rate: ' +
        settings.Default_Commission_Rate__c + '%');
} else {
    System.debug('EstatePro configuration not found.');
}
```

The same Apex code successfully retrieved updated configuration values without code changes or deployment. Retrieval consumed zero SOQL queries and zero DML statements. Original values were restored after testing.

**Design Note:** This is a standalone demonstration. The metadata settings are not currently connected to the existing enquiry follow-up Flow, commission formulas, triggers or Lightning Web Components. The anonymous Apex example is documented here; no permanent Apex class or script file was added to the repository.

### 14. Apex Bulk Testing

EstatePro includes a dedicated Apex test class to verify that existing business logic can handle bulk record operations without exceeding Salesforce Governor Limits.

Test Class: `PropertyBulkTest`

Batch Size: `200 records`

The bulk testing implementation validates property management, transaction processing, business rule enforcement and trigger execution under bulk data operations.

#### Bulk Testing Features

- Bulk insertion of 200 property records.
- Bulk updating of 200 property records.
- Bulk insertion of 200 completed transactions.
- Automatic status updates for 200 related properties.
- Prevention of 200 invalid Sold status updates.
- Prevention of 200 duplicate completed sales.
- Bulk conversion of 200 Pending transactions to Completed.
- Verification of SOQL and DML statement Governor Limits.
- Validation of successful and unsuccessful record operations.
- Regression testing of existing Apex functionality.

#### Bulk Testing Design

The test class uses the following Apex testing concepts:

- `@IsTest` annotation.
- `@TestSetup` annotation for reusable test data.
- Collections including Lists.
- Helper methods for test data generation.
- Bulk DML operations.
- `Test.startTest()` and `Test.stopTest()`.
- `System.assert()` and `System.assertEquals()`.
- `Database.insert()` and `Database.update()` with partial success handling.
- `Database.SaveResult` for individual record result verification.
- Salesforce `Limits` class for Governor Limit monitoring.

#### Bulk Test Scenarios

| Test ID | Test Method | Records | Expected Result | Status |
| --- | --- | --- | --- | --- |
| BT01 | bulkInsertProperties | 200 | All properties inserted successfully | Passed |
| BT02 | bulkUpdateProperties | 200 | All properties updated to Under Offer | Passed |
| BT03 | bulkCompletedTransactions | 200 | Transactions completed and related properties marked Sold | Passed |
| BT04 | bulkInvalidSoldUpdates | 200 | Invalid Sold updates rejected | Passed |
| BT05 | bulkDuplicateCompletedSales | 200 | Additional completed sales rejected for properties with existing completed sales | Passed |
| BT06 | bulkPendingToCompleted | 200 | Pending transactions completed and related properties marked Sold | Passed |

#### Governor Limit Verification

The test class monitors the following Salesforce execution metrics:

- SOQL query consumption.
- DML statement consumption.
- DML row consumption.
- Apex CPU time.

Assertions verify that SOQL query and DML statement consumption remain below their respective transaction limits.

All six bulk test methods executed successfully without Governor Limit exceptions.

Exact numerical consumption figures were not captured because debug logs were unavailable during the test executions.

#### Bulk Testing Architecture

```text
PropertyBulkTest
       |
       v
Test Data Generation
       |
       v
200-Record Bulk Operations
       |
       v
Existing Apex Triggers
       |
       v
Trigger Handler Classes
       |
       v
PropertyService
       |
       v
Business Rule Verification
       |
       v
Assertions and Governor Limit Checks
       |
       v
Test Results
```

**Design Note:** The bulk testing implementation introduces only a new Apex test class and its associated metadata file. Existing production Apex classes, triggers, Flows and Lightning Web Components were not modified.

All records created during Apex test execution are isolated test data and are rolled back after testing.

## Data Model

EstatePro uses four custom objects along with standard Salesforce objects.

| Object | Purpose | Related To |
| --- | --- | --- |
| Property__c | Property listings | Contact (Owner), User (Agent) |
| Property_Enquiry__c | Buyer enquiries | Property, Contact (Buyer) |
| Property_Visit__c | Property visits | Property, Contact (Buyer), User (Agent) |
| Property_Transaction__c | Sales and commission | Property, Contact (Buyer) |

Owners and buyers are stored as standard Contacts, and agents are stored as standard Users.

Standard Accounts can be used to associate buyer Contacts with an organization and support Contact visibility based on Salesforce sharing settings.

All custom object relationships are Lookup relationships rather than Master-Detail relationships. Therefore, the related records do not use the automatic cascade deletion behavior of Master-Detail relationships.

The configuration-only `EstatePro_Setting__mdt` Custom Metadata Type is separate from the four operational custom objects.

## Security and Access Management

EstatePro uses Salesforce security features to manage application access and support organizational responsibilities.

| Security Feature | Implementation |
| --- | --- |
| User Management | Separate administrator, manager and agent users |
| User Profiles | Standard Platform User profile for manager and agent users |
| User Licenses | Salesforce Platform licenses for manager and agent users |
| Role Hierarchy | Director, Manager and Property Agent |
| Permission Set | EstatePro User |
| Object Permissions | Read, Create and Edit permissions |
| Field-Level Security | Required field access through the permission set |
| Apex Class Access | Configured through the permission set |
| Flow Access | Run Flows permission |
| Field History Tracking | Price, Listing Status and Assigned Agent |
| Report Folder Sharing | Viewer access for manager and agent roles |
| Dashboard Folder Sharing | Viewer access for manager and agent roles |

### Organization-Wide Defaults

The existing Organization-Wide Defaults are retained for the custom objects.

| Object | Internal Access | External Access |
| --- | --- | --- |
| Property | Public Read/Write | Private |
| Property Enquiry | Public Read/Write | Private |
| Property Visit | Public Read/Write | Private |
| Property Transaction | Public Read/Write | Private |

Grant Access Using Hierarchies is enabled for the custom objects.

The role hierarchy does not restrict access to records that are already accessible through Public Read/Write sharing. Additional private record-sharing restrictions are not implemented in the current version.

## Application Navigation

The EstatePro Lightning application provides access to the following navigation items:

- Home
- Properties
- Contacts
- Property Enquiries
- Property Visits
- Property Transactions
- Schedule Property Visit
- Reports
- Dashboards

## Application Architecture

```text
                 EstatePro Application
                          |
          +---------------+---------------+
          |                               |
          v                               v
 Lightning Web Components          Salesforce Flows
          |                               |
          v                               |
  PropertyController                      |
          |                               |
          v                               |
    PropertyService                       |
          |                               |
          +---------------+---------------+
                          |
                          v
              Salesforce Data Model
                          |
                          v
             Reports and Dashboards
```

The application separates presentation logic, business logic, data management and declarative automation to improve maintainability.

Apex unit tests and bulk tests independently validate the existing business logic and trigger execution.

## Code Structure

### Apex Classes

| Apex Class | Responsibility |
| --- | --- |
| PropertyService | Contains core business rules for property and transaction management |
| PropertyController | Provides data and operations to Lightning Web Components |
| PropertyTriggerHandler | Handles Property trigger execution |
| PropertyTransactionTriggerHandler | Handles Property Transaction trigger execution |
| PropertyControllerTest | Tests property search, filtering, dashboard statistics and status updates |
| PropertyTriggerHandlerTest | Tests property and transaction business rules |
| PropertyBulkTest | Tests 200-record bulk operations and Governor Limit compliance |

### Apex Triggers

- `PropertyTrigger` validates property listing status updates.
- `PropertyTransactionTrigger` validates completed sales and updates related property statuses.

The triggers are kept short and delegate processing to handler classes and the service layer.

### Lightning Web Components

- `propertyDashboard` - Displays property and transaction statistics.
- `propertyManager` - Provides property listing, searching and filtering functionality.
- `propertyForm` - Provides a user interface for property creation and editing.

### Salesforce Flows

| Flow | Type | Purpose |
| --- | --- | --- |
| Property_Enquiry_Follow_Up | Record-Triggered Flow | Automatically creates enquiry follow-up tasks |
| Schedule_Property_Visit | Screen Flow | Provides guided property visit scheduling |

### Custom Metadata

- `EstatePro_Setting__mdt` - Configuration type with two required fields.
- `EstatePro_Setting.Default_Settings` - Default configuration record.

### Lightning App Pages

- EstatePro Home Page
- Schedule Property Visit

### Permission Set

- `EstatePro_User`

### Custom Application

- `EstatePro`

## Project Structure

```text
EstatePro-Salesforce-Based-Real-Estate-Management-System/
|
|-- force-app/
|   |-- main/
|       |-- default/
|           |-- applications/
|           |-- classes/
|           |   |-- PropertyService.cls
|           |   |-- PropertyController.cls
|           |   |-- PropertyTriggerHandler.cls
|           |   |-- PropertyTransactionTriggerHandler.cls
|           |   |-- PropertyControllerTest.cls
|           |   |-- PropertyTriggerHandlerTest.cls
|           |   |-- PropertyBulkTest.cls
|           |-- customMetadata/
|           |-- dashboards/
|           |-- flexipages/
|           |-- flows/
|           |-- layouts/
|           |-- lwc/
|           |-- objects/
|           |-- permissionsets/
|           |-- reports/
|           |-- roles/
|           |-- tabs/
|           |-- triggers/
|
|-- screenshots/
|-- README.md
|-- sfdx-project.json
```

The Salesforce metadata is maintained using Salesforce DX and version-controlled through Git and GitHub.

Associated metadata XML files are maintained alongside the Salesforce source files.

## Testing

EstatePro uses functional testing, Apex unit testing, negative testing, bulk testing, configuration testing and regression testing to validate application functionality and reliability.

### Apex Testing

The application contains three Apex test classes with a total of 17 executable test methods.

| Test Class | Test Methods | Passed | Failed |
| --- | --- | --- | --- |
| PropertyControllerTest | 6 | 6 | 0 |
| PropertyTriggerHandlerTest | 5 | 5 | 0 |
| PropertyBulkTest | 6 | 6 | 0 |
| **Total** | **17** | **17** | **0** |

### PropertyControllerTest

The following test methods validate the functionality exposed to Lightning Web Components:

| Test Method | Purpose | Status |
| --- | --- | --- |
| dashboardStats | Verify dashboard statistics | Passed |
| filterByTypeStatusAndPrice | Verify property filtering | Passed |
| noFiltersReturnsAll | Verify property retrieval without filters | Passed |
| searchByCity | Verify property search by city | Passed |
| updateStatusToSoldWithoutTransactionFails | Verify invalid Sold status update is rejected | Passed |
| updateStatusValid | Verify valid listing status update | Passed |

### PropertyTriggerHandlerTest

The following test methods validate property and transaction business rules:

| Test Method | Purpose | Status |
| --- | --- | --- |
| bulkCompletedTransactions | Verify bulk completed transaction processing | Passed |
| completedTransactionMarksSold | Verify automatic Sold status update | Passed |
| pendingTransactionsAreAllowed | Verify Pending transactions are allowed | Passed |
| secondCompletedSaleIsBlocked | Verify duplicate completed sale prevention | Passed |
| soldWithoutTransactionIsBlocked | Verify invalid Sold status prevention | Passed |

### PropertyBulkTest

The dedicated bulk test class verifies the application using 200-record batch operations.

| Test Method | Batch Size | Status |
| --- | --- | --- |
| bulkInsertProperties | 200 | Passed |
| bulkUpdateProperties | 200 | Passed |
| bulkCompletedTransactions | 200 | Passed |
| bulkInvalidSoldUpdates | 200 | Passed |
| bulkDuplicateCompletedSales | 200 | Passed |
| bulkPendingToCompleted | 200 | Passed |

All six bulk test methods passed successfully.

### Full Regression Testing

After implementing the new bulk test class, all local Apex tests were executed to ensure that existing application functionality remained unaffected.

Regression testing was performed using Salesforce CLI:

```bash
sf apex run test --test-level RunLocalTests --target-org estatepro --result-format human --code-coverage --wait 10
```

#### Latest Regression Test Results

| Testing Metric | Result |
| --- | --- |
| Overall Test Outcome | Passed |
| Apex Test Classes | 3 |
| Executable Test Methods | 17 |
| Passed Test Methods | 17 |
| Failed Tests | 0 |
| Skipped Tests | 0 |
| CLI Reported Tests Ran | 20 |
| Test Setup Methods | 3 |
| Pass Rate | 100% |
| Fail Rate | 0% |
| Test Setup Time | 995 ms |
| Test Execution Time | 11,915 ms |
| Total Test Time | 12,910 ms |
| Org-Wide Code Coverage | 94% |

The Salesforce CLI summary reports 20 tests, while the detailed results list 17 executable test methods and three test setup methods.

Execution times represent the recorded regression test run and may vary between executions.

### Apex Code Coverage

| Apex Component | Code Coverage |
| --- | --- |
| PropertyService | 100% |
| PropertyTriggerHandler | 100% |
| PropertyTransactionTriggerHandler | 100% |
| PropertyTrigger | 100% |
| PropertyTransactionTrigger | 100% |
| PropertyController | 87% |
| **Org-Wide Coverage** | **94%** |

The application exceeds the project testing targets of 85% overall Apex code coverage and 75% individual production component coverage.

### Code Coverage Improvement

| Testing Stage | Org-Wide Coverage |
| --- | --- |
| Original recorded Apex testing | 92% |
| After bulk testing implementation | 94% |
| Improvement | 2 percentage points |

The original application contained 11 executable test methods across two test classes. The previously recorded CLI summary reported 13 tests.

The additional six bulk test methods increased the total executable test methods to 17.

### Governor Limit Testing

The bulk test class uses Salesforce's `Limits` methods to monitor resource consumption during bulk operations.

The following metrics are monitored:

| Governor Limit Metric | Verification |
| --- | --- |
| SOQL Queries | Assertion passed |
| DML Statements | Assertion passed |
| DML Rows | Monitoring implemented |
| Apex CPU Time | Monitoring implemented |
| Governor Limit Exceptions | None encountered |

All bulk test scenarios executed successfully without exceeding transaction Governor Limits.

Exact numerical resource consumption figures are not reported because debug logs were unavailable during the recorded executions.

### Functional Testing

| Test Scenario | Expected Result | Status |
| --- | --- | --- |
| Create a property with valid details | Property created successfully | Passed |
| Mark a property Sold without a Completed transaction | Operation blocked | Passed |
| Complete a property transaction | Related property marked Sold | Passed |
| Create a second Completed sale for the same property | Operation blocked | Passed |
| Create an enquiry for a property with an assigned agent | Follow-up Task created | Passed |
| Schedule a property visit with valid details | Property Visit created successfully | Passed |
| Schedule a property visit in the past | Error handled by the Screen Flow | Passed |
| Open EstatePro as a Property Agent | Application accessible | Passed |
| Access Screen Flow as a Property Agent | Flow displayed successfully | Passed |
| Schedule a visit as a Property Agent | Property Visit created with Scheduled status | Passed |

### Custom Metadata Testing

Anonymous Apex was executed in the original Developer Edition org using Salesforce CLI.

| Test Scenario | Follow-Up Days | Commission Rate | SOQL Queries | DML Statements | Status |
| --- | --- | --- | --- | --- | --- |
| Initial configuration retrieval | 2 | 5.00% | 0 | 0 | Passed |
| Dynamic configuration update | 3 | 7.00% | 0 | 0 | Passed |
| Original configuration restored | 2 | 5.00% | 0 | 0 | Passed |

All three executions compiled and executed successfully using the same Apex code.

These anonymous Apex executions are separate from the Apex unit tests and bulk test results.

### Security and Configuration Verification

The following configurations have also been verified:

- Property Field History Tracking.
- Role hierarchy configuration.
- User and role assignments.
- EstatePro User permission set assignments.
- Report and dashboard folder sharing.
- Screen Flow access for Property Agent users.
- Custom Metadata Type, fields and default configuration record.
- Salesforce metadata retrieval and GitHub synchronization.
- Apex bulk test class deployment.
- Full Apex regression testing.

## Setup

### Prerequisites

- Salesforce Developer Edition org
- Salesforce CLI
- Visual Studio Code
- Salesforce Extension Pack for VS Code
- Git

### Step 1: Clone the Repository

```bash
git clone https://github.com/shaheed1818/EstatePro-Salesforce-Based-Real-Estate-Management-System.git
```

### Step 2: Navigate to the Project Directory

```bash
cd EstatePro-Salesforce-Based-Real-Estate-Management-System
```

### Step 3: Authenticate the Salesforce Org

```bash
sf org login web --alias estatepro --set-default
```

### Step 4: Deploy the Salesforce Metadata

```bash
sf project deploy start --source-dir force-app/main/default --target-org estatepro
```

The target Salesforce org must support the metadata API versions used in the project.

Some report and dashboard folder sharing configurations may reference users from the original development org. Update any org-specific references if required before deploying to another Salesforce org.

### Step 5: Assign the Permission Set

```bash
sf org assign permset --name EstatePro_User --target-org estatepro
```

Alternatively, assign the EstatePro User permission set manually from Salesforce Setup.

### Step 6: Run Apex Tests

To execute all local Apex tests with code coverage:

```bash
sf apex run test --test-level RunLocalTests --target-org estatepro --result-format human --code-coverage --wait 10
```

To execute only the dedicated bulk test class:

```bash
sf apex run test --class-names PropertyBulkTest --target-org estatepro --result-format human --code-coverage --wait 10
```

To execute the PropertyController test class:

```bash
sf apex run test --class-names PropertyControllerTest --target-org estatepro --result-format human --code-coverage --wait 10
```

To execute the trigger handler test class:

```bash
sf apex run test --class-names PropertyTriggerHandlerTest --target-org estatepro --result-format human --code-coverage --wait 10
```

The Apex test classes generate their own test data. Existing operational records are not required for these test executions.

### Step 7: Configure Users and Roles

From Salesforce Setup:

1. Verify the Real Estate Director, Real Estate Manager and Property Agent roles.
2. Create manager and agent users based on available Salesforce licenses.
3. Assign the appropriate roles to the users.
4. Assign the EstatePro User permission set.
5. Verify report and dashboard folder access.

User records, license assignments, role assignments and permission set assignments are org-specific configurations and must be configured in the target org.

### Step 8: Create Sample Data

Sample data is not included in the repository.

Create sample records for:

- Accounts
- Contacts
- Properties
- Property Enquiries
- Property Visits
- Property Transactions

Associate buyer Contacts with Accounts where appropriate to support Contact visibility for non-administrator users.

Assign agents to properties to test automated enquiry follow-up tasks.

### Step 9: Verify Custom Metadata Configuration

In Salesforce Setup, navigate to Custom Metadata Types, locate EstatePro Setting, and select Manage Records. Verify that Default Settings contains 2 follow-up days and a 5% commission rate.

The anonymous Apex example in the Custom Metadata Types feature section can be executed to verify retrieval. These settings do not control the existing live automation.

### Step 10: Open EstatePro

1. Open Salesforce Lightning Experience.
2. Navigate to the App Launcher.
3. Search for EstatePro.
4. Open the EstatePro application.
5. Navigate to Schedule Property Visit to test the Screen Flow.
6. Verify the Flow, Lightning App Page and navigation tab are available.

The application has been implemented and tested in the original Salesforce Developer Edition org. Deployment to a separate Salesforce org has not yet been independently verified.

## Screenshots

### 1. Home Page

![Home page](screenshots/01-home-page.png)

### 2. New Property Form

![New property form](screenshots/02-new-property-form.png)

### 3. Sold Rule Error

![Sold rule error](screenshots/03-sold-rule-error.png)

### 4. Data Model

![Data model](screenshots/04-data-model.png)

### 5. Follow-Up Task Created by the Flow

![Enquiry task](screenshots/05-enquiry-task.png)

### 6. Record-Triggered Flow

![Flow](screenshots/06-flow.png)

### 7. Reports and Dashboard

![Dashboard](screenshots/07-reports-dashboard.png)

### 8. Apex Test Results

![Apex tests](screenshots/08-apex-tests.png)

The screenshot above represents the original recorded Apex testing results. The latest regression testing results are documented in the Testing section.

### 9. One Completed Sale Per Property

![Duplicate sale error](screenshots/09-duplicate-sale-error.png)

## Implementation Status

| Salesforce Concept | Status |
| --- | --- |
| Custom Objects and Fields | Implemented |
| Lookup Relationships | Implemented |
| Formula Fields | Implemented |
| Custom Metadata Types | Implemented and tested (standalone demonstration) |
| Validation Rules | Implemented |
| Apex Classes | Implemented |
| Apex Triggers | Implemented |
| Trigger Handler Pattern | Implemented |
| SOQL | Implemented |
| Lightning Web Components | Implemented |
| Record-Triggered Flow | Implemented |
| Screen Flow | Implemented |
| Flow Fault Handling | Implemented |
| Lightning App Builder | Implemented |
| Custom Lightning Application | Implemented |
| Permission Sets | Implemented |
| Field-Level Security | Configured |
| Field History Tracking | Implemented |
| Role Hierarchy | Implemented |
| User Management | Configured |
| Report and Dashboard Folder Sharing | Configured |
| Reports and Dashboards | Implemented |
| Apex Unit Testing | Implemented |
| Positive Testing | Implemented |
| Negative Testing | Implemented |
| Apex Bulk Testing | Implemented and tested with 200 records |
| Test Data Generation | Implemented |
| Governor Limit Assertions | Implemented and passed |
| Regression Testing | Completed |
| Apex Code Coverage | 94% org-wide |
| Git and GitHub Version Control | Implemented |

## Advantages

- Centralized management of real estate operations.
- Reduced dependency on spreadsheets and manual processes.
- Improved data accuracy through validation rules.
- Automated enquiry follow-up tasks.
- Simplified property visit scheduling.
- Improved accountability through Field History Tracking.
- Configurable application access using Salesforce security features.
- Real-time business insights through reports and dashboards.
- Maintainable architecture using Apex service and handler classes.
- Configuration-driven Apex retrieval without consuming SOQL query limits.
- Verified bulk processing capabilities using 200-record operations.
- Improved application reliability through positive, negative and regression testing.
- Governor Limit verification for bulk Apex operations.
- High Apex code coverage of 94%.
- Isolated test data generation without affecting operational records.
- Version-controlled Salesforce metadata for future development.

## Future Enhancements

- Dedicated enquiry management Lightning Web Component.
- Scheduled-Triggered Flow for automated upcoming property visit reminders.
- Email notifications for new enquiries.
- Optional future integration of Custom Metadata settings with business automation.
- Asynchronous Apex for background processing.
- Master-Detail relationship and Roll-Up Summary demonstration (planned).
- User-context testing using System.runAs.
- Bulk property data import.
- Duplicate record detection and management.
- Enhanced transaction expense management.
- Additional reports and dashboard visualizations.
- More granular record-level sharing where required.

## Conclusion

EstatePro demonstrates how Salesforce can be used to develop a real estate management application by combining declarative configuration and programmatic development.

The application integrates custom objects, validation rules, formula fields, Apex, Lightning Web Components, Salesforce Flows, security configurations, reports and dashboards to support property management, buyer enquiries, visit scheduling and sales transactions.

The project also demonstrates configuration-driven development through Custom Metadata Types and dynamic Apex retrieval, without changing existing business automation.

A dedicated Apex bulk test class verifies the application's ability to process 200-record operations while enforcing business rules and respecting Salesforce Governor Limits.

The application successfully passed all 17 executable Apex test methods with a 100% pass rate and achieved 94% org-wide Apex code coverage. Full regression testing confirmed that the tested existing functionality remained unaffected after introducing the bulk testing implementation.

The project provides a foundation for further enhancements while maintaining a modular and maintainable Salesforce architecture.

## Author

md Shaheed