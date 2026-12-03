# EstatePro - Salesforce Based Real Estate Management System

EstatePro is a Salesforce application that helps a real estate agency manage properties, owners, buyer enquiries, property visits and sales from one place.

## Problem Statement

Real estate agencies often keep listings, enquiries, visits and sales in separate spreadsheets. This makes it hard to keep data accurate, follow up with buyers and measure sales performance. EstatePro brings all of this into one Salesforce org with validation rules, automation and reports.

## Objectives

- Manage property listings with owner, status and price
- Track buyer enquiries, visits and completed sales
- Automate follow-ups for new enquiries
- Enforce business rules on property sales
- Report on availability, enquiries and sales

## Technologies Used

Salesforce Developer Edition, Lightning Experience, Salesforce DX, Visual Studio Code, Salesforce CLI, Apex, SOQL, Lightning Web Components, Record-Triggered Flow, Reports and Dashboards, Git and GitHub.

## Features

- Create, edit and view properties, search by name or city, and filter by type, status and price
- Home page dashboard with live counts of total, available, under offer and sold properties, enquiries and completed transactions
- Enquiries linked to a property and a buyer Contact, with status tracking
- Visits linked to a property, buyer and agent, with status tracking
- Transactions with commission calculated by formula: Commission Amount = Sale Price x Commission Rate, and Net Commission = Commission Amount - Transaction Expenses. This is the agency commission, not the property profit.
- A property can be marked Sold only if it has a Completed transaction
- Completing a transaction marks the property as Sold automatically
- Only one Completed sale is allowed per property
- Validation rules for price, sale price, commission rate and visit date (a Scheduled visit cannot be in the past)
- A Flow that creates a follow-up Task for the property's assigned agent when an enquiry is created. If the property has no agent, no Task is created.
- 7 reports and a dashboard with 6 widgets
- An EstatePro User permission set

## Data Model

|          Object         |          Purpose         |            Related to               |
|                         |                          |                                     |
| Property__c             | Property listings        | Contact (owner), User (agent)       |
| Property_Enquiry__c     | Buyer enquiries          | Property, Contact (buyer)           |
| Property_Visit__c       | Property visits          | Property, Contact(buyer),Use(agent) |
| Property_Transaction__c | Sales and commission     | Property, Contact (buyer)           |

Owners and buyers are stored as standard Contacts and agents are standard Users. All relationships are Lookups, so enquiries, visits and transactions are not deleted along with a property.

## Code Structure

- PropertyService contains the business rules.
- PropertyTrigger and PropertyTransactionTrigger are kept short and call handler classes, which call PropertyService.
- PropertyController provides data to the components (search, filters, dashboard counts and status update).
- Lightning Web Components: propertyDashboard, propertyManager and propertyForm.
- Flow: Property_Enquiry_Follow_Up.
- Permission set: EstatePro_User.

## Tests

There are 13 Apex tests covering normal, blocked and bulk cases. All of them pass, with 92 percent org-wide code coverage.

## Setup

You need Salesforce CLI, Git, Visual Studio Code and a Developer Edition org.

git clone https://github.com/shaheed1818/EstatePro-Salesforce-Based-Real-Estate-Management-System.git
cd EstatePro-Salesforce-Based-Real-Estate-Management-System
sf org login web --alias estatepro --set-default
sf project deploy start --source-dir force-app/main/default
sf apex run test --code-coverage --result-format human --wait 10


After deploying, assign the EstatePro User permission set to your user and open the EstatePro app from the App Launcher. Sample data is not included in the repository, so create a few Contacts and Properties manually.

## Screenshots

1.Home page

[Home page](screenshots/01-home-page.png)

2.New property form

[New property form](screenshots/02-new-property-form.png)

3.Sold rule error

[Sold rule error](screenshots/03-sold-rule-error.png)

4.Data model

[Data model](screenshots/04-data-model.png)

5.Follow-up task created by the Flow

[Enquiry task](screenshots/05-enquiry-task.png)

6.Flow

[Flow](screenshots/06-flow.png)

7.Dashboard

[Dashboard](screenshots/07-reports-dashboard.png)

8.Apex tests

[Apex tests](screenshots/08-apex-tests.png)

9.One completed sale per property

[Duplicate sale error](screenshots/09-duplicate-sale-error.png)

## Future Enhancements

- An enquiry management component
- A Screen Flow for scheduling visits
- Email notifications for new enquiries

## Author

md Shaheed