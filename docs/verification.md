# Playground checks

| Scenario | Expected result | Observation |
|---|---|---|
| Count open cases with Issue Type populated | Eight records | Passed. Four New, three Working and one Escalated. |
| Inspect the three open Payment Failed cases | All show High | Passed in the list view. This checks the saved results, not a fresh priority transition. |
| Edit TXN-1001 from $412.50 to $0 | Inline validation error | Passed. Discarded the edit and checked $412.50 remained. |
| Open TXN-1001 in PayResolve | Payment Details and Path appear | Passed on desktop. Verified New guidance and key fields. |
| Close TXN-1001 with blank notes | Status remains New and the user sees the notes requirement | First attempt failed. Corrected the rule, reopened the case, and verified the second attempt was rejected. |
| Check field security and record access configuration | Agent can read and edit notes, Case default is Private | Verified both settings. Tests with separate non-admin users are pending. |

## Why the close test mattered

The first formula checked IsClosed. Salesforce accepted the formula, but Path allowed the change from New to Closed and blocked the change back. Checking the requested picklist value with ISPICKVAL(Status, "Closed") fixed both transitions. The test record was restored to New. The feed can still show the test history.

The rule checks a new case or a change to Status, Issue Type or Resolution Notes. It leaves unrelated edits to older closed cases alone. If the support process adds another closed status, update the formula and repeat the transition tests.

## Regression checks still to run

- Compare a $0.01 incorrect payment, a negative amount and a blank amount. Only $0.01 should pass.
- Submit an Account Issue without an amount and check that Low priority stays Low.
- Close with whitespace only, then close with a meaningful summary. Only the second attempt should pass. Verify an unrelated case without Issue Type is unaffected.
- With two non-admin users, compare a peer-owned private record, an accessible queue case and a direct report’s case. Check profile permissions, sharing exceptions and queue memberships before interpreting the result.
