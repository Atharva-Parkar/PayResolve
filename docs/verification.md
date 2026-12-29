# Playground checks

| Scenario | Expected result | Observation |
|---|---|---|
| Count open cases with Issue Type populated | Eight records | Passed. Four New, three Working and one Escalated. |
| Inspect the three open Payment Failed cases | All show High | Passed in the list view. This checks the saved results, not a fresh priority transition. |
| Edit TXN-1001 from $412.50 to $0 | Inline validation error | Passed. Discarded the edit and checked $412.50 remained. |
| Open TXN-1001 in PayResolve | Payment Details and Path appear | Passed on desktop. Verified New guidance and key fields. |
| Close TXN-1001 with blank notes | Status remains New and the user sees the notes requirement | First attempt failed. Corrected the rule, reopened the case, and verified the second attempt was rejected. |
| Check field security and record access configuration | Agent can read and edit notes, Case default is Private | Verified both settings. Tests with separate non-admin users are pending. |

## End-to-end test on Home

1. Submitted a temporary Payment Failed case with a zero amount. The form displayed a correction screen. Previous retained the entered subject, issue type and reference.
2. Entered $24.75. The Case appeared once, owned by Payment Support, with New status and High priority. The worklist rose from eight to nine.
3. In Setup → Time-Based Automations, the same case had one scheduled path, exactly 48 hours after creation.
4. Entered a resolution on the case and changed the status to Closed through Path. The status update succeeded and a fresh time-based search showed no remaining scheduled action.
5. Moved only the temporary case to the Recycle Bin. The list returned to eight open cases. No changes were made to the user assignments.

## Why the close test mattered

The first formula checked IsClosed. Salesforce accepted the formula, but Path allowed the change from New to Closed and blocked the change back. Checking the requested picklist value with ISPICKVAL(Status, "Closed") fixed both transitions. The test record was restored to New. The feed can still show the test history.

The rule checks a new case or a change to Status, Issue Type or Resolution Notes. It leaves unrelated edits to older closed cases alone. If the support process adds another closed status, update the formula and repeat the transition tests.

## Regression checks still to run

- Leave an eligible test case open for the full two days. Check for a single linked task with a due date of that day, Not Started status and Normal priority. Verify the task owner with a user-owned case and a queue-owned case. Older sample cases created before activation are outside this trigger.
- Verify the phone layout and the agent experience with a non-admin user. The desktop test ran as administrator.

- Compare a $0.01 incorrect payment, a negative amount and a blank amount. Only $0.01 should pass.
- Submit an Account Issue without an amount and check that Low priority stays Low.
- Test a whitespace-only resolution and confirm it is rejected. Verify an unrelated case without Issue Type is unaffected.
- With two non-admin users, compare a peer-owned private record, an accessible queue case and a direct report’s case. Check profile permissions, sharing exceptions and queue memberships before interpreting the result.
