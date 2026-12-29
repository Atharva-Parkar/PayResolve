# Customer Payment Case Management: Setup Guide

Use a free Trailhead Playground or Developer Edition org, not a work org.

## 1. Deploy the fields, Flow, permission set and queue
In a Salesforce CLI project, place the repository's `metadata/` folder in the project root. Authenticate to a dedicated training org and verify the target before deploying. Run a dry run first.

```sh
sf project deploy start --metadata-dir metadata --target-org PayResolve --dry-run
sf project deploy start --metadata-dir metadata --target-org PayResolve
```

Review component errors before retrying. Skip deployment and sample creation if this org already contains the project.

## 2. Give yourself access (do this before the next steps)
Setup > Permission Sets > **Payment Support Agent** > Manage Assignments > add your own user.
Check field access with a non-admin test user.

## 3. Add the fields to the Case page
Setup > Object Manager > Case > Page Layouts > open the layout you use. Drag Issue Type, Payment Amount, Transaction Reference and Resolution Notes onto it, then Save.
If your Case page uses Dynamic Forms, add them in Lightning App Builder instead.

## 4. Test the Flow
Create a Case with Issue Type = Payment Failed and Priority = Low and Payment Amount = 10. Save. Priority should change to High.
Create another with Issue Type = Account Issue and Priority = Low. It should stay Low.
Delete both test cases so your reports show only the 10 samples.

## 5. Load 10 fictional cases
Gear icon > Developer Console > Debug > Open Execute Anonymous Window. Paste all of `create_sample_cases.apex` and click Execute. Run it once only.

## 6. Build the reports
In the Reports tab: New Report > **Cases** > Start Report. For every report, set the filter **Show Me = All cases** and the Created Date range to **All Time**. Save each in a new folder called Payment Support.

| Report name | Group rows by | Filter | Chart |
|---|---|---|---|
| Open Cases by Status | Status | Closed equals False | Bar |
| Cases by Issue Type | Issue Type | none | Donut |
| High Priority Cases | Status | Priority equals High | Bar |
| Cases by Owner | Case Owner | none | Bar |

If the report already filters to open cases only, change that filter to show all cases for the last three reports.

## 7. Build the dashboard
Dashboards tab > New Dashboard > name it **PayResolve Overview**. Add one chart widget for each of the four reports, then Save and Done.
Your org's sample cases also appear in these reports. To show only yours, add the filter **Issue Type not equal to** (leave the value blank) to each report.

## 8. Check the permissions
- Object access: Case Read, Create, Edit. No Delete, View All or Modify All.
- Field access: Read and Edit on the four custom fields.
- The permission set does not control which records a user sees. That comes from sharing settings (Setup > Sharing Settings > Case).

## 9. Reproduce the PayResolve configuration

1. In the standard Case Layout, create a two-column **Payment Details** section visible on detail and edit. Place Issue Type and Payment Amount on the first row, Transaction Reference and Resolution Notes on the second. Add notes to Close Case Layout as well.
2. Enable Path Settings. Create **PayResolve Case Status** on Case, Master, Status. Use Issue Type, Payment Amount, Priority and Transaction Reference for New. Use Transaction Reference and Payment Amount for Working, Case Owner and Priority for Escalated, and Resolution Notes for Closed. Add the guidance described in the README and activate.
3. Add Path below Highlights Panel in Lightning App Builder. Assign **PayResolve Case** to the PayResolve app on desktop and phone.
4. Create **Open PayResolve Cases** with All Cases, Closed equals False, Issue Type not equal to blank and no rolling date filter. Use Case Number, Subject, Status, Priority, Issue Type, Payment Amount and Transaction Reference.
5. In a dedicated training org only, review the impact of making Case internal sharing Private. This affects all Cases. Create Payment Support Manager and its child Payment Support Agent. Leave both unassigned until you have test users. A role grants no object permission by itself.
6. In the app, add Home, Cases, Contacts, Accounts, Reports and Dashboards. Use PayResolve Overview on Home. Filter all four reports to records with a populated Issue Type. Use a metric for the high-priority count and bar charts for the three breakdowns.
