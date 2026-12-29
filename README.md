# PayResolve

A Salesforce support agent needs to distinguish a declined payment from a portal issue, see who owns the case and record what resolved it. PayResolve uses standard Cases, Flow, a queue and validation rules to support that process in a Trailhead Playground. All ten sample cases are fictional.

![A failed autopay case with High priority and guidance for New cases](screenshots/path.jpg)

## How a case moves through support

| Step | Agent experience | Salesforce configuration |
|---|---|---|
| New | Record the issue, amount and transaction reference. | Failed payments become High priority. Failed and incorrect payments need a positive amount. |
| Working | Check the transaction and document the next step. | Payment Details groups four fields. Account issues can omit the amount. |
| Escalated | Check the owner and priority, then agree on an update time. | The Case Status Path changes its key fields and guidance by stage. |
| Closed | Summarize the action and outcome. | Closing a classified case without Resolution Notes is blocked. |

The [test log](docs/verification.md) covers a defect found in the closing rule and the successful retest. The [setup guide](docs/setup_guide.md) separates Metadata API deployment from manual Lightning configuration.

## What the dashboard measures

The fictional sample has **10 cases**, including **8 open** and **5 high priority**. The high-priority report includes closed records. Four cases are failed payments, three are incorrect payments and three are account issues. Five cases belong to the Payment Support queue. These are demo counts, not production results.

## Access

The playground uses Private Case sharing with a Payment Support Manager role above Payment Support Agent. Neither new role was assigned to a user. The permission set grants Case read, create and edit and access to the four custom fields. Queue membership, object permissions and record visibility are separate controls.

## Repository

- [Metadata](metadata/) contains the Case fields, two rules, priority Flow, permission set and queue.
- [Sample loader](scripts/create_sample_cases.apex) checks for existing demo subjects before inserting records.
- [Screenshots](screenshots/) show the playground with identifying information removed.
- App pages, Path, roles, sharing defaults, reports, dashboard and list view are configured in Salesforce. Deploying this folder alone will not reproduce them.
