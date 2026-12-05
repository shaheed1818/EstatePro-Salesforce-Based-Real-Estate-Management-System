# EstatePro - Salesforce Based Real Estate Management System

EstatePro is a Salesforce application that helps a real estate agency manage properties, owners, buyer enquiries, property visits, property expenses and sales from one place. The application combines Salesforce declarative automation, Apex business logic, Lightning Web Components, security configurations, reports and dashboards to streamline real estate operations.

## Problem Statement

Real estate agencies often keep listings, enquiries, visits, expenses and sales in separate spreadsheets. This makes it difficult to maintain accurate data, follow up with buyers, schedule property visits, track operational expenses and measure sales performance.

EstatePro brings all of this into one Salesforce org with validation rules, automated workflows, guided user interfaces, role hierarchy, field history tracking, automatic expense calculations and reports.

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
- Manage operational expenses associated with individual properties.
- Implement Master-Detail relationships for dependent records.
- Automatically calculate total property expenses using Roll-Up Summary fields.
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
- Lookup Relationships
- Master-Detail Relationships
- Roll-Up Summary Fields
- Custom Metadata Types
- Field History Tracking
- Role Hierarchy
- Permission Sets
- Page Layouts
- Reports and Dashboards
- Git and GitHub

## Features

### 1. Property Management

- Create, edit and view property listings.
- Search properties by name or city.
- Filter properties by type, listing status and price.
- Maintain property details such as address, area, bedrooms, owner and assigned agent.
- Track property availability using Available, Under Offer and Sold statuses.
- View associated property expense records.
- Monitor total property expenses and expense record counts.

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

Property operational expenses are maintained separately through the Property Expense object and are not automatically deducted from the existing commission calculations.

### 6. Business Rule Enforcement

- A property can be updated to Sold only if it has a Completed transaction.
- Completing a transaction automatically marks the related property as Sold.
- Only one Completed sale is allowed per property.
- Property price and sale price must be positive.
- Commission rate must be within the permitted range.
- Newly created Scheduled property visits cannot have a date and time in the past.
- Property expense amounts must be greater than zero.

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
- Read, Create and Edit permissions for Property Expense records.
- Read-only access to Property Roll-Up Summary fields.
- Visibility of the Property Expenses navigation tab.

Application access and Screen Flow execution have been tested using a Property Agent user.

Property Expense permissions have been configured and verified through metadata inspection. Expense-specific access using a Property Agent user has not been separately tested.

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

The Property Expense object is enabled for reporting, allowing expense-specific reports to be developed in the future.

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
       +-------------------------------+
       |                               |
       v                               v
Record Persistence             Applicable Apex Triggers
                                       |
                                       v
                               Trigger Handler Classes
                                       |
                                       v
                                  PropertyService
       |                               |
       +-------------------------------+
                       |
                       v
          Record and Business Rule Verification
                       |
                       v
          Assertions and Governor Limit Checks
                       |
                       v
                   Test Results
```

Applicable triggers execute according to their configured trigger events. Property insertion does not invoke the existing before-update Property trigger.

**Design Note:** The bulk testing implementation introduces only a new Apex test class and its associated metadata file. Existing production Apex classes, triggers, Flows and Lightning Web Components were not modified.

All records created during Apex test execution are isolated test data and are rolled back after testing.

### 15. Property Expense Management

EstatePro includes a dedicated Property Expense custom object to manage operational expenses associated with individual real estate properties.

The implementation allows users to maintain expense records independently of property sales and transaction commission calculations.

Object API Name: `Property_Expense__c`

#### Property Expense Object Configuration

| Configuration | Value |
| --- | --- |
| Object Label | Property Expense |
| Plural Label | Property Expenses |
| API Name | Property_Expense__c |
| Record Name | Expense Name |
| Record Name Data Type | Auto Number |
| Auto Number Format | EXP-{0000} |
| Deployment Status | Deployed |
| Sharing Model | Controlled by Parent |
| External Sharing Model | Controlled by Parent |
| Reports | Enabled |
| Field History Tracking | Enabled at object level |
| Search | Enabled |
| Bulk API | Enabled |

#### Property Expense Fields

| Field Label | API Name | Data Type | Purpose |
| --- | --- | --- | --- |
| Expense Name | Name | Auto Number | Automatically generates a unique expense identifier |
| Property | Property__c | Master-Detail | Associates an expense with its parent property |
| Expense Type | Expense_Type__c | Picklist | Categorizes the property expense |
| Expense Amount | Expense_Amount__c | Currency | Stores the expense amount |
| Expense Date | Expense_Date__c | Date | Stores the date of the expense |
| Description | Description__c | Long Text Area | Stores additional expense information |

#### Expense Categories

The Property Expense object supports the following expense categories:

- Maintenance
- Repairs
- Marketing
- Legal Fees
- Property Tax
- Insurance
- Utilities
- Cleaning
- Renovation
- Other

#### Property Expense Features

- Create and maintain individual property expense records.
- Automatically generate expense identifiers.
- Associate multiple expenses with a single property.
- Categorize expenses based on their purpose.
- Record expense amounts and dates.
- Maintain additional expense descriptions.
- View expense records through the Property Expenses related list.
- Access expense records through the Property Expenses navigation tab.
- Automatically calculate total property expenses.
- Automatically count the number of expense records.
- Prevent zero and negative expense amounts through a validation rule.

#### Expense Amount Validation Rule

Validation Rule API Name:

`Expense_Amount_Must_Be_Positive`

Formula:

```text
Expense_Amount__c <= 0
```

Error Message:

```text
Expense amount must be greater than zero.
```

The validation rule is active and displays its error message on the Expense Amount field.

The rule configuration has been verified through metadata inspection. Separate runtime tests for zero and negative expense amounts were not performed.

### 16. Master-Detail Relationship and Roll-Up Summary Fields

EstatePro implements a Master-Detail relationship between the existing Property object and the newly created Property Expense object.

This demonstrates Salesforce relational data modelling, dependent record management, inherited sharing and declarative aggregation.

#### Master-Detail Relationship Configuration

| Configuration | Value |
| --- | --- |
| Master Object | Property__c |
| Detail Object | Property_Expense__c |
| Relationship Field | Property__c |
| Relationship Type | Master-Detail |
| Child Relationship Name | Property_Expenses |
| Related List Label | Property Expenses |
| Allow Reparenting | Disabled |
| Child Record Sharing | Controlled by Parent |

Each Property Expense record must be associated with a parent Property record.

A single property can have multiple expense records, establishing a one-to-many relationship.

#### Relationship Architecture

```text
+-----------------------------------------+
|              Property__c                |
|              Master Object              |
+-----------------------------------------+
| Name                                    |
| Property_Type__c                        |
| Listing_Status__c                       |
| Price__c                                |
| Total_Property_Expenses__c (SUM)         |
| Total_Expense_Records__c (COUNT)         |
+-----------------------------------------+
                    |
                    | 1
                    |
                    | Master-Detail
                    |
                    | Many
                    v
+-----------------------------------------+
|          Property_Expense__c            |
|              Detail Object              |
+-----------------------------------------+
| Name (Auto Number)                      |
| Property__c (Master-Detail)             |
| Expense_Type__c                         |
| Expense_Amount__c                       |
| Expense_Date__c                         |
| Description__c                          |
+-----------------------------------------+
```

#### Roll-Up Summary Fields

Two Roll-Up Summary fields are configured on the Property object.

| Field Label | API Name | Operation | Summarized Object |
| --- | --- | --- | --- |
| Total Property Expenses | Total_Property_Expenses__c | SUM | Property Expense |
| Total Expense Records | Total_Expense_Records__c | COUNT | Property Expense |

##### Total Property Expenses

- Field Type: Roll-Up Summary
- Summary Operation: SUM
- Summarized Object: Property Expense
- Summarized Field: Expense Amount
- Filter Criteria: All related records
- Access: Read-only calculated field

This field automatically calculates the total expense amount associated with a property.

##### Total Expense Records

- Field Type: Roll-Up Summary
- Summary Operation: COUNT
- Summarized Object: Property Expense
- Filter Criteria: All related records
- Access: Read-only calculated field

This field automatically calculates the number of expense records associated with a property.

#### Roll-Up Summary Working Example

The following expense records were created during functional testing:

| Expense Type | Expense Amount |
| --- | ---: |
| Maintenance | 5,000.00 |
| Marketing | 3,000.00 |
| Repairs | 2,000.00 |
| **Total** | **10,000.00** |

The parent Property record displayed:

| Roll-Up Summary Field | Result |
| --- | ---: |
| Total Property Expenses | 10,000.00 |
| Total Expense Records | 3 |

The Repairs expense was subsequently updated from 2,000.00 to 4,000.00.

The updated results were:

| Roll-Up Summary Field | Before Update | After Update |
| --- | ---: | ---: |
| Total Property Expenses | 10,000.00 | 12,000.00 |
| Total Expense Records | 3 | 3 |

This demonstrates automatic recalculation of the parent record when a related expense amount is modified.

The calculations are performed using native Salesforce Roll-Up Summary fields without requiring a dedicated Apex trigger or Flow for expense aggregation.

#### Page Layout Configuration

The Property page layout includes a dedicated Expense Summary section containing:

- Total Property Expenses.
- Total Expense Records.

The Property Expenses related list displays:

- Expense Name.
- Expense Type.
- Expense Amount.
- Expense Date.

The related list provides access to associated expense records and supports expense record creation.

A separate Property Expense page layout is configured for viewing and maintaining expense details.

#### Master-Detail Relationship Considerations

- Detail records depend on their parent Property record.
- Record-level sharing is inherited from the parent.
- Object permissions and field-level security still apply.
- Reparenting is disabled.
- Deleting a parent Property record can cascade deletion to its associated Property Expense records.
- Roll-Up Summary recalculation can invoke parent record automation.
- Concurrent updates to expenses belonging to the same property may introduce parent record locking considerations.

**Design Note:** This enhancement introduces a new child object and two declarative Roll-Up Summary fields on the existing Property object. Existing Lookup relationships were not converted to Master-Detail relationships.

No existing production Apex classes, triggers, Flows or Lightning Web Components were modified.

Core expense creation and update scenarios were verified through functional testing. Existing Apex functionality was subsequently checked through full regression testing.

Expense deletion, cascade deletion, expense-specific agent access and invalid expense runtime tests were not separately executed.

## Data Model

EstatePro uses five operational custom objects along with standard Salesforce objects.

| Object | Purpose | Related To |
| --- | --- | --- |
| Property__c | Property listings | Contact (Owner), User (Agent) |
| Property_Enquiry__c | Buyer enquiries | Property, Contact (Buyer) |
| Property_Visit__c | Property visits | Property, Contact (Buyer), User (Agent) |
| Property_Transaction__c | Sales and commission | Property, Contact (Buyer) |
| Property_Expense__c | Property operational expenses | Property (Master-Detail) |

Owners and buyers are stored as standard Contacts, and agents are stored as standard Users.

Standard Accounts can be used to associate buyer Contacts with an organization and support Contact visibility based on Salesforce sharing settings.

### Relationship Types

| Child Object | Parent Object | Relationship Type |
| --- | --- | --- |
| Property | Contact (Owner) | Lookup |
| Property | User (Assigned Agent) | Lookup |
| Property Enquiry | Property | Lookup |
| Property Enquiry | Contact (Buyer) | Lookup |
| Property Visit | Property | Lookup |
| Property Visit | Contact (Buyer) | Lookup |
| Property Visit | User (Agent) | Lookup |
| Property Transaction | Property | Lookup |
| Property Transaction | Contact (Buyer) | Lookup |
| Property Expense | Property | Master-Detail |

The original Lookup relationships remain unchanged.

The Property Expense object uses a Master-Detail relationship to support dependent expense records, inherited sharing and native Roll-Up Summary calculations.

### Data Model Architecture

```text
                       User
                        |
                        | Assigned Agent
                        |
                        v
Contact ----------> Property__c
 (Owner)                |
                        |
         +--------------+--------------+--------------+
         |              |              |              |
         v              v              v              v
     Property       Property       Property       Property
     Enquiry         Visit        Transaction      Expense
         |              |              |              |
         |              |              |              |
       Lookup         Lookup         Lookup      Master-Detail
         |              |              |
         +--------------+--------------+
                        |
                        v
                   Contact
                    (Buyer)
```

The Property Visit object also maintains its agent relationship.

The Property Expense relationship is independent of the existing enquiry, visit and transaction relationships.

### Configuration Metadata

The configuration-only `EstatePro_Setting__mdt` Custom Metadata Type is separate from the five operational custom objects.

It stores configurable business settings rather than operational property records.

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
| Property Expense Sharing | Controlled by Parent |
| Roll-Up Summary Access | Read-only field access |

### Organization-Wide Defaults

The existing Organization-Wide Defaults are retained for the original custom objects.

| Object | Internal Access | External Access |
| --- | --- | --- |
| Property | Public Read/Write | Private |
| Property Enquiry | Public Read/Write | Private |
| Property Visit | Public Read/Write | Private |
| Property Transaction | Public Read/Write | Private |
| Property Expense | Controlled by Parent | Controlled by Parent |

Grant Access Using Hierarchies is enabled for the original custom objects.

The Property Expense object inherits record-level access from its parent Property record.

The role hierarchy does not restrict access to records that are already accessible through Public Read/Write sharing. Additional private record-sharing restrictions are not implemented in the current version.

### Property Expense Object Permissions

The EstatePro User permission set includes the following Property Expense permissions:

| Permission | Configured Value |
| --- | --- |
| Read | Enabled |
| Create | Enabled |
| Edit | Enabled |
| Delete | Not granted |
| View All Records | Not granted |
| Modify All Records | Not granted |
| View All Fields | Not granted |
| Property Expenses Tab | Visible |

### Property Expense Field-Level Security

| Field | Permission Configuration |
| --- | --- |
| Description | Read and Edit |
| Total Property Expenses | Read-only |
| Total Expense Records | Read-only |

Universally required fields and the automatically generated record name follow their Salesforce field configuration.

The retrieved permission set metadata confirms the new object permissions, Description field permissions, Roll-Up Summary field permissions and tab visibility.

These permissions are additive. Effective user access also depends on profiles, other assigned permission sets, parent record access and Salesforce sharing settings.

The existing Property sharing model permits broad internal record access. Therefore, Property Expense financial information should not be considered private between agents solely because a Master-Detail relationship is used.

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
- Property Expenses

## Application Architecture

```text
                     EstatePro Application
                              |
       +----------------------+----------------------+
       |                      |                      |
       v                      v                      v
 Lightning Web          Salesforce Flows      Standard Lightning
  Components                                    Record Pages
       |                      |                      |
       v                      |                      |
 PropertyController           |                      |
       |                      |                      |
       v                      |                      |
 PropertyService              |                      |
       |                      |                      |
       +----------------------+----------------------+
                              |
                              v
                   Salesforce Data Model
                              |
       +----------------------+----------------------+
       |                      |                      |
       v                      v                      v
 Apex Triggers and      Master-Detail           Validation Rules
 Trigger Handlers       Relationship            and Formula Fields
                              |
                              v
                     Roll-Up Summary Fields
                              |
                              v
                  Reports and Dashboards
```

The application separates presentation logic, business logic, data management and declarative automation to improve maintainability.

The Property Expense feature uses standard Salesforce record pages, Master-Detail relationships, validation rules and Roll-Up Summary fields.

Apex unit tests and bulk tests independently validate the existing business logic and trigger execution.

The Custom Metadata Type provides a separate demonstration of configuration-driven Apex development.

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

### Master-Detail Relationship

- `Property_Expense__c.Property__c` - Associates expense records with their parent Property record.

### Roll-Up Summary Fields

- `Property__c.Total_Property_Expenses__c` - Calculates the total amount of related property expenses.
- `Property__c.Total_Expense_Records__c` - Calculates the number of related property expense records.

### Property Expense Validation Rule

- `Expense_Amount_Must_Be_Positive` - Prevents expense amounts that are zero or negative.

### Page Layouts

- Property Layout
- Property Expense Layout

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
|           |   |-- EstatePro.app-meta.xml
|           |
|           |-- classes/
|           |   |-- PropertyService.cls
|           |   |-- PropertyController.cls
|           |   |-- PropertyTriggerHandler.cls
|           |   |-- PropertyTransactionTriggerHandler.cls
|           |   |-- PropertyControllerTest.cls
|           |   |-- PropertyTriggerHandlerTest.cls
|           |   |-- PropertyBulkTest.cls
|           |
|           |-- customMetadata/
|           |   |-- EstatePro_Setting.Default_Settings.md-meta.xml
|           |
|           |-- dashboards/
|           |
|           |-- flexipages/
|           |
|           |-- flows/
|           |   |-- Property_Enquiry_Follow_Up.flow-meta.xml
|           |   |-- Schedule_Property_Visit.flow-meta.xml
|           |
|           |-- layouts/
|           |   |-- Property__c-Property Layout.layout-meta.xml
|           |   |-- Property_Expense__c-Property Expense Layout.layout-meta.xml
|           |
|           |-- lwc/
|           |   |-- propertyDashboard/
|           |   |-- propertyManager/
|           |   |-- propertyForm/
|           |
|           |-- objects/
|           |   |-- Property__c/
|           |   |   |-- fields/
|           |   |   |   |-- Total_Property_Expenses__c.field-meta.xml
|           |   |   |   |-- Total_Expense_Records__c.field-meta.xml
|           |   |
|           |   |-- Property_Enquiry__c/
|           |   |-- Property_Visit__c/
|           |   |-- Property_Transaction__c/
|           |   |
|           |   |-- Property_Expense__c/
|           |   |   |-- Property_Expense__c.object-meta.xml
|           |   |   |-- fields/
|           |   |   |   |-- Property__c.field-meta.xml
|           |   |   |   |-- Expense_Type__c.field-meta.xml
|           |   |   |   |-- Expense_Amount__c.field-meta.xml
|           |   |   |   |-- Expense_Date__c.field-meta.xml
|           |   |   |   |-- Description__c.field-meta.xml
|           |   |   |
|           |   |   |-- listViews/
|           |   |   |   |-- All.listView-meta.xml
|           |   |   |
|           |   |   |-- validationRules/
|           |   |       |-- Expense_Amount_Must_Be_Positive.validationRule-meta.xml
|           |   |
|           |   |-- EstatePro_Setting__mdt/
|           |
|           |-- permissionsets/
|           |   |-- EstatePro_User.permissionset-meta.xml
|           |
|           |-- reports/
|           |
|           |-- roles/
|           |
|           |-- tabs/
|           |   |-- Property_Expense__c.tab-meta.xml
|           |
|           |-- triggers/
|               |-- PropertyTrigger.trigger
|               |-- PropertyTransactionTrigger.trigger
|
|-- screenshots/
|-- README.md
|-- sfdx-project.json
```

The structure above highlights the main project components and the metadata introduced through the latest enhancements.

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

Full regression testing was performed after introducing the Apex bulk test class and again after implementing the Property Expense object, Master-Detail relationship and Roll-Up Summary fields.

The objective was to verify that the existing tested Apex functionality continued to operate successfully after the enhancements.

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
| Test Setup Time | 961 ms |
| Test Execution Time | 8,052 ms |
| Total Test Time | 9,013 ms |
| Org-Wide Code Coverage | 94% |

The Salesforce CLI summary reports 20 tests, while the detailed results list 17 executable test methods and three test setup methods.

Execution times represent the recorded regression test run and may vary between executions.

#### Regression Test Comparison

| Testing Metric | After Bulk Testing | After Property Expense Enhancement |
| --- | --- | --- |
| Executable Test Methods | 17 | 17 |
| Passed Test Methods | 17 | 17 |
| CLI Reported Tests Ran | 20 | 20 |
| Failed Tests | 0 | 0 |
| Pass Rate | 100% | 100% |
| Org-Wide Code Coverage | 94% | 94% |
| Test Setup Time | 995 ms | 961 ms |
| Test Execution Time | 11,915 ms | 8,052 ms |
| Total Test Time | 12,910 ms | 9,013 ms |

All existing Apex test methods continued to pass after implementing the Property Expense enhancement.

No reduction in Apex code coverage was observed.

The difference in execution time represents two individual test runs and is not treated as proof of a performance improvement.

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
| After Property Expense enhancement | 94% |
| Overall Improvement | 2 percentage points |

The original application contained 11 executable test methods across two test classes. The previously recorded CLI summary reported 13 tests.

The additional six bulk test methods increased the total executable test methods to 17.

The declarative Property Expense enhancement did not require changes to the existing Apex test classes or production Apex components.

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
| View Property Expense Summary section | Roll-Up Summary fields displayed | Passed |
| View Property Expenses related list | Associated expense records accessible | Passed |
| Create three property expense records | Expense records created successfully | Passed |
| Verify SUM Roll-Up Summary | Total expense amount calculated correctly | Passed |
| Verify COUNT Roll-Up Summary | Three related expense records counted | Passed |
| Update an existing expense amount | Total expense amount recalculated automatically | Passed |

### Property Expense Functional Testing

The following tests were performed to verify the Master-Detail relationship and Roll-Up Summary functionality.

| Test ID | Test Scenario | Expected Result | Status |
| --- | --- | --- | --- |
| PE01 | View Expense Summary section | Both Roll-Up Summary fields displayed | Passed |
| PE02 | View Property Expenses related list | Related list available on the parent record | Passed |
| PE03 | Create Maintenance, Marketing and Repairs expenses | Three expense records created | Passed |
| PE04 | Verify initial SUM calculation | Total Property Expenses equals 10,000.00 | Passed |
| PE05 | Verify initial COUNT calculation | Total Expense Records equals 3 | Passed |
| PE06 | Update Repairs expense from 2,000.00 to 4,000.00 | Total Property Expenses equals 12,000.00 | Passed |
| PE07 | Verify COUNT after expense update | Total Expense Records remains 3 | Passed |
| PE08 | Delete an expense record | SUM and COUNT recalculated | Not executed |
| PE09 | Enter a negative expense amount | Validation rule rejects the record | Not executed |
| PE10 | Enter a zero expense amount | Validation rule rejects the record | Not executed |
| PE11 | Access expense records as a Property Agent | Access follows configured permissions | Not executed |
| PE12 | Delete a parent Property record | Associated detail records are cascade deleted | Not executed |
| PE13 | Execute existing Apex regression tests | All existing test methods pass | Passed |

Core expense creation, aggregation and update functionality was verified successfully.

The expense validation rule, relationship configuration and permission set were also verified through metadata inspection.

Deletion scenarios, invalid expense runtime scenarios and expense-specific agent access tests were not separately executed.

The existing Apex regression tests do not provide dedicated automated test coverage for the new expense functionality.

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
- Salesforce metadata retrieval.
- Apex bulk test class deployment.
- Full Apex regression testing.
- Property Expense custom object configuration.
- Auto Number record naming configuration.
- Master-Detail relationship metadata.
- Controlled by Parent sharing configuration.
- SUM and COUNT Roll-Up Summary metadata.
- Property Expense validation rule metadata.
- Property Expense object permissions.
- Roll-Up Summary field-level permissions.
- Property Expenses application navigation configuration.

### Testing Limitations

- Exact numerical Governor Limit consumption values were not captured because debug logs were unavailable.
- Dedicated `System.runAs` Apex test scenarios are not implemented.
- Property Expense deletion and cascade deletion scenarios were not separately tested.
- Negative and zero expense validation rules were verified through metadata inspection but not runtime testing.
- Property Expense access using a non-administrator user has not been independently tested.
- Concurrent Property Expense operations and parent record locking have not been load tested.
- Deployment to a separate Salesforce org has not been independently verified.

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

Review the deployment output and resolve any target-org metadata dependencies before proceeding.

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
6. Review Property Expense object permissions and field-level access.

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
- Property Expenses

Associate buyer Contacts with Accounts where appropriate to support Contact visibility for non-administrator users.

Assign agents to properties to test automated enquiry follow-up tasks.

Create parent Property records before creating related Property Expense records.

### Step 9: Verify Custom Metadata Configuration

In Salesforce Setup, navigate to Custom Metadata Types, locate EstatePro Setting, and select Manage Records. Verify that Default Settings contains 2 follow-up days and a 5% commission rate.

The anonymous Apex example in the Custom Metadata Types feature section can be executed to verify retrieval.

These settings do not control the existing live automation.

### Step 10: Verify Property Expense Configuration

From Salesforce Setup:

1. Open Object Manager.
2. Locate the Property Expense object.
3. Verify the Master-Detail relationship with the Property object.
4. Verify the Expense Amount validation rule.
5. Open the Property object.
6. Verify the Total Property Expenses Roll-Up Summary field.
7. Verify the Total Expense Records Roll-Up Summary field.
8. Verify the Property and Property Expense page layouts.
9. Confirm that the appropriate page layouts are assigned to the required profiles.
10. Verify Property Expense permissions in the EstatePro User permission set.

### Step 11: Test Roll-Up Summary Functionality

1. Open the EstatePro application.
2. Navigate to Properties.
3. Create or select a dedicated test Property record.
4. Open the Related tab.
5. Locate the Property Expenses related list.
6. Create three expense records with amounts of 5,000, 3,000 and 2,000.
7. Open the Property Details tab.
8. Verify that Total Property Expenses equals 10,000.
9. Verify that Total Expense Records equals 3.
10. Update the third expense amount from 2,000 to 4,000.
11. Verify that Total Property Expenses changes to 12,000.
12. Verify that Total Expense Records remains 3.

The currency symbol depends on the target Salesforce org's currency configuration.

Use dedicated test records rather than operational records when performing additional deletion or validation tests.

### Step 12: Open EstatePro

1. Open Salesforce Lightning Experience.
2. Navigate to the App Launcher.
3. Search for EstatePro.
4. Open the EstatePro application.
5. Navigate to Schedule Property Visit to test the Screen Flow.
6. Verify the Flow, Lightning App Page and navigation tab are available.
7. Navigate to Property Expenses to access expense records.
8. Open a Property record to verify the Expense Summary section and related list.

The application has been implemented and tested in the original Salesforce Developer Edition org.

Deployment to a separate Salesforce org has not yet been independently verified.

## Screenshots

### 1. Home Page

![Home page](screenshots/01-home-page.png)

### 2. New Property Form

![New property form](screenshots/02-new-property-form.png)

### 3. Sold Rule Error

![Sold rule error](screenshots/03-sold-rule-error.png)

### 4. Data Model

![Data model](screenshots/04-data-model.png)

The screenshot above represents the original data model before the Property Expense enhancement. The updated five-object data model is documented in the Data Model section.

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

Additional screenshots covering Field History Tracking, Role Hierarchy, user access, Screen Flow, Custom Metadata Types, Apex Bulk Testing, Master-Detail relationships and Roll-Up Summary calculations are maintained separately in the project documentation.

## Implementation Status

| Salesforce Concept | Status |
| --- | --- |
| Custom Objects and Fields | Implemented |
| Lookup Relationships | Implemented |
| Master-Detail Relationships | Implemented |
| Roll-Up Summary Fields | Implemented and tested |
| SUM Aggregation | Implemented and tested |
| COUNT Aggregation | Implemented and tested |
| Formula Fields | Implemented |
| Custom Metadata Types | Implemented and tested (standalone demonstration) |
| Auto Number Fields | Implemented |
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
| Custom Tabs | Implemented |
| Page Layouts | Configured |
| Related Lists | Configured |
| Permission Sets | Implemented |
| Field-Level Security | Configured |
| Controlled by Parent Sharing | Implemented |
| Field History Tracking | Implemented |
| Role Hierarchy | Implemented |
| User Management | Configured |
| Report and Dashboard Folder Sharing | Configured |
| Reports and Dashboards | Implemented |
| Apex Unit Testing | Implemented |
| Positive Testing | Implemented |
| Negative Testing | Implemented for existing business rules |
| Apex Bulk Testing | Implemented and tested with 200 records |
| Test Data Generation | Implemented |
| Governor Limit Assertions | Implemented and passed |
| Property Expense Management | Implemented |
| Expense Amount Validation | Configured and metadata verified |
| Automatic Expense Aggregation | Implemented and tested |
| Regression Testing | Completed |
| Apex Code Coverage | 94% org-wide |
| Git and GitHub Version Control | Implemented |

### Enhancement Summary

The following six additional enhancements have been implemented in the original Salesforce Developer Edition org:

| Enhancement | Implementation Status |
| --- | --- |
| Field History Tracking | Completed |
| Role Hierarchy and User Management | Completed |
| Property Visit Scheduling Screen Flow | Completed |
| Custom Metadata Types | Completed |
| Apex Bulk Testing | Completed |
| Master-Detail Relationship and Roll-Up Summary Fields | Completed |

The enhancements were designed to preserve the existing production Apex and Lightning Web Component implementations.

The latest full Apex regression test run confirmed that all 17 existing executable test methods continued to pass.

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
- Centralized management of property operational expenses.
- Automatic calculation of total property expenses.
- Automatic counting of associated expense records.
- Reduced manual calculation through native Roll-Up Summary fields.
- Improved relational data modelling through Master-Detail relationships.
- Declarative expense aggregation without additional production Apex code.
- Improved application reliability through positive, negative and regression testing.
- Governor Limit verification for bulk Apex operations.
- High Apex code coverage of 94%.
- Isolated Apex test data generation without affecting operational records.
- Version-controlled Salesforce metadata for future development.

## Limitations

- The application is dependent on the Salesforce platform and available Salesforce licenses.
- The existing Public Read/Write sharing configuration provides broad internal record access.
- Custom Metadata settings are demonstrated independently and are not integrated into the existing live business automation.
- Property Expense records inherit record-level access from their parent Property records.
- Parent record deletion can cascade deletion to associated Property Expense records.
- Roll-Up Summary recalculation may introduce parent record locking during concurrent updates.
- Property operational expenses are not integrated with the existing transaction commission calculations.
- Dedicated Property Expense reports and dashboard widgets are not currently implemented.
- Some advanced Salesforce features remain outside the current project scope.
- Deployment and complete functional verification in a separate Salesforce org remain pending.

## Future Enhancements

- Dedicated enquiry management Lightning Web Component.
- Scheduled-Triggered Flow for automated upcoming property visit reminders.
- Email notifications for new enquiries.
- Optional future integration of Custom Metadata settings with business automation.
- Asynchronous Apex for background processing.
- User-context testing using System.runAs.
- Bulk property data import.
- Duplicate record detection and management.
- Approval processes for property transactions or expense authorization.
- Enhanced transaction expense management.
- Dedicated Property Expense reports and dashboard visualizations.
- Property expense category-wise financial analysis.
- Property expense budget tracking.
- Optional integration of property operational expenses with profitability calculations.
- Additional automated testing for Property Expense functionality.
- Additional reports and dashboard visualizations.
- More granular record-level sharing where required.
- Deployment verification in a separate Salesforce org.

## Conclusion

EstatePro demonstrates how Salesforce can be used to develop a real estate management application by combining declarative configuration and programmatic development.

The application integrates custom objects, validation rules, formula fields, Apex, Lightning Web Components, Salesforce Flows, security configurations, reports and dashboards to support property management, buyer enquiries, visit scheduling, property expenses and sales transactions.

The project also demonstrates configuration-driven development through Custom Metadata Types and dynamic Apex retrieval, without changing existing business automation.

A dedicated Apex bulk test class verifies the application's ability to process 200-record operations while enforcing business rules and respecting Salesforce Governor Limits.

The Property Expense enhancement demonstrates relational data modelling using a Master-Detail relationship, inherited record-level sharing and automatic expense aggregation using SUM and COUNT Roll-Up Summary fields.

Functional testing verified expense record creation, initial expense aggregation and automatic recalculation after updating an existing expense record.

The application successfully passed all 17 executable Apex test methods with a 100% pass rate and achieved 94% org-wide Apex code coverage.

Full regression testing confirmed that the tested existing Apex functionality continued to operate successfully after introducing the bulk testing implementation and Property Expense enhancement.

All six selected enhancements have been implemented while preserving the existing production Apex and Lightning Web Component code.

The project provides a foundation for further enhancements while maintaining a modular, scalable and maintainable Salesforce architecture.

## Author

md Shaheed