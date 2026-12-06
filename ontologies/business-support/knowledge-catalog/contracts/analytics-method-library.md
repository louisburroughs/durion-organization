---
id: bss:catalog/contract/analytics-method-library
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/analytics-method-library
graph_nodes: [bss:capability/analytics-method-library]
sources: [bss:catalog/capability/analytics-method-library, bss:catalog/specification/analytics-method-library, bss:catalog/policy/marketing-and-analytics-methods-and-training-only, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md]
---

# Analytics method library: capability contract

Promises Product Teams and the Management Team that the shared analytics methods are published once, each approved before it is published, and free to use for their own analysis. It sits in Business analytics methods & training. Business Support produces no team's analysis.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Method need | That a team lacks an analytics method, or that one in use no longer fits | Business analytics (Product Team); Strategy (Management Team), placement open. Through Service request intake: Open, no context-map row carries it to this subdomain (entry, open question 4) | no | when a method is drafted or revised on a team's need |
| Changed data-governance or privacy requirement | Which published requirement changed | Data Management & Security (domain coupling: open host service, published language) | no | when a requirement that touches a method changes |
| Feedback on how usable the methods are | What training sessions showed about a method; nothing about an individual | Business analytics methods & training (candidate role `bss:role/marketing-analytics-trainer`, same subdomain) | no | when there is any |
| A team's own practice | A practice a team offers for the library | Open (entry, open question 5) | no | when a team shares one |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Published analytics method | A shared analytics method, each release approved by the candidate role `bss:role/analytics-methods-steward` | Business analytics (Product Team); Strategy (Management Team), placement open (entry, open question 1) | no |
| Proposed release awaiting approval | A drafted new or revised method | Analytics methods steward | no |

## Preconditions

1. One of the entry's starting events has occurred (entry, "Starts when"). Picking up a published method needs no request and no approval (scenario "An approved analytics method is published for every team"; Business Support context map, design principles 1 and 2).
2. For publication: the Analytics methods steward has approved the drafted method (scenario "An approved analytics method is published for every team"; graph mode, candidate).

## Guarantees

1. A published analytics method is available to Product Teams and the Management Team, and no team needs an approval to use it (scenario "An approved analytics method is published for every team").
2. A draft that is not approved is never among the published methods; what was last approved stays published (scenario "A method that is not approved is not published").
3. Business Support produces no team's analysis; the analysis stays the team's own work (scenario "The team produces its own analysis, Business Support does not").
4. In the strategy cycle the Management Team gathers its own market intelligence with the published methods; Business Support gathers and interprets none (scenario "The Management Team gathers its own market intelligence with the methods").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A drafted method is to be relied on and the Analytics methods steward has not approved it | `bss.not-ready.analytics-method-not-approved` | Only approved methods are published | Takes the draft to approval, or uses a published method |
| The Analytics methods steward declines a drafted method | `bss.declined.analytics-method-draft-not-accepted` | The draft does not stand; what was published stays | Changes the draft and proposes it again |
| Business Support is asked to produce a team's marketing, research or analysis | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the methods | Produces its own work with the methods; may ask for training or for help applying a method |
| A method is looked for and the library holds none for the need | `bss.not-found.no-analytics-method-published` | Nothing is presented as a shared method | Raises the method need |
| A published method is to be revised or retired | `bss.undecided.method-revision-or-retirement` | The published method stays as last approved | Stops and raises the open question (entry, open question 2) |
| A method is to be published and no rule says whether it must first pass the data-governance and privacy check | `bss.undecided.method-check-before-publication` | Nothing is published on a guess | Stops and raises the open question (entry, open question 3) |
| A team's practice that is product-specific or competitively sensitive is offered for the library | `bss.undecided.team-practice-sharing` | The practice is not published | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantees 3 and 4, error `bss.declined.marketing-and-analysis-stay-with-team`.
- `bss:catalog/policy/privacy-requirements-published-once-for-every-team`: the input "Changed data-governance or privacy requirement"; how it binds publication is open (error `bss.undecided.method-check-before-publication`).
- Guarantee 1 (no approval to use) rests on the Business Support context map, design principles 1 and 2; no policy entry states them yet.

## Related capabilities

Edges within `mgmt:journey/corporate-strategy-cycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/analytics-method-library` | precedes | `mgmt:capability/market-intelligence-gathering` | The methods are selected before the Management Team uses them (`bss:journey/management-team-method-support`, stage 2 before stage 4). Not `requires`: no source makes a published method a condition of gathering market intelligence |
| `bss:capability/analytics-method-library` | parallel_with | `bss:capability/market-and-competitor-research-methods` | Both at stage 1; no source orders them |

## Links

- Capability entry: [`../capabilities/analytics-method-library.md`](../capabilities/analytics-method-library.md)
- Specification: [`../specifications/analytics-method-library.feature`](../specifications/analytics-method-library.feature)
- Rules: [`../policies/marketing-and-analytics-methods-and-training-only.md`](../policies/marketing-and-analytics-methods-and-training-only.md); [`../policies/privacy-requirements-published-once-for-every-team.md`](../policies/privacy-requirements-published-once-for-every-team.md)
- Decisions: Business Support domain map, Scope decisions, "Marketing and business analytics".
- Cross-domain contracts it relies on: [`business-analytics-methods-training-to-strategy-analytics-methods-training.md`](business-analytics-methods-training-to-strategy-analytics-methods-training.md) (Management Team). The row "analytics methods, training", Out to the team, for Product Teams has no cross-domain contract yet.

## Open questions

1. Which Management subdomain uses the methods (entry, open question 1).
2. Revision and retirement of a method (entry, open question 2).
3. Whether the data-governance and privacy check is a condition of publication (entry, open question 3).
4. The method need from Service request intake and the listing in the service catalog have no context-map row (entry, open question 4).
5. Sharing of a team's practice (entry, open question 5).
6. Whether the goal and measure-setting method and the reporting standards are published through this library (entry, open question 8).
7. Help with applying a method has no input, output or guarantee here: its boundary is not defined (entry, open question 7).
