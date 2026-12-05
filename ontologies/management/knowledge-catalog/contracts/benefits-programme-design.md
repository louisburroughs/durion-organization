---
id: mgmt:catalog/contract/benefits-programme-design
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/benefits-programme-design
graph_nodes: [mgmt:capability/benefits-programme-design]
sources:
  - mgmt:catalog/capability/benefits-programme-design
  - mgmt:catalog/specification/benefits-programme-design
  - mgmt:catalog/policy/benefits-notices-to-a-new-employee
  - mgmt:catalog/contract/benefits-administration
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
---

# Benefits programme design: capability contract

Promises Payroll & benefits, and through it every employee, that a plan is on offer only as part of a benefits programme a Durion role holder has chosen and approved from the options a benefits adviser prepared, and that designing a programme enrols nobody. It states no law beyond pointing to the one external constraint in the catalog.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| What the programme is to achieve | The design brief. Open: what it holds; no source says | Well-being and safety coordinator (Organizational well-being) | no | always |
| The agreed people strategy | The strategy as the Management Team agreed it | People strategy (Talent acquisition) | no | when the design follows a people strategy. Open: what it can change (entry, open question 9) |
| The current plans, their take-up and engagement signals | Facts in aggregate about the plans on offer and how they are used | Benefits administration (Payroll & benefits); Engagement measurement (Organizational well-being) | no. Open: whether anything other than aggregates is used (entry, open question 3) | when a programme already exists (`mgmt:journey/benefits-programme-renewal`, stage 1) |
| The benefits obligations that apply | Which benefits must be provided or offered, for each place people work | Compliance. Open: no context-map row carries benefits obligations to Organizational well-being | no | Open |
| The options the benefits adviser prepared | Plan options, with the adviser's market and plan expertise | Benefits & wellness providers (external party). Open: whether an adviser is that party (entry, open question 2) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The design brief, as needed to prepare options | What the programme is to achieve. Open: which facts about the workforce may go with it (entry, open question 3) | Benefits & wellness providers (external party) | no. Open, as in the cell to the left |
| The approved benefits programme: the benefit plans on offer | Benefit plans on offer (Management glossary) | Benefits administration (Payroll & benefits) | no |
| That a proposed programme was declined at approval | A fact about the proposal | Well-being and safety coordinator; nothing passes to Payroll & benefits | no |

## Preconditions

1. A benefits adviser has prepared options ("A benefits programme is chosen from the options the benefits adviser prepares"; rests on the capability's candidate provider). Open: that an adviser is engaged; the purchase sits in Procurement and no context-map row carries it.
2. For a plan to be on offer: a person holding the accountable role has approved the programme it belongs to ("Nothing is on offer until a programme is approved"; rests on the capability's candidate mode).

## Guarantees

1. The benefits programme offered to employees is one a Durion role holder chose among the adviser's options and approved; the choice is Durion's, not the adviser's ("A benefits programme is chosen from the options the benefits adviser prepares").
2. No plan is a benefit plan on offer until the programme it belongs to is approved ("Nothing is on offer until a programme is approved").
3. The plans of an approved programme are the benefit plans on offer that Payroll & benefits administers, and employees are enrolled only in those ("The plans of an approved programme are the plans administered"; benefits administration contract, precondition 2 and guarantee 2).
4. Designing a programme enrols nobody; enrolment remains benefits administration ("Designing a programme enrols nobody").
5. A provider's or adviser's own terms are translated at the edge and do not become Management Team terms (Management context map, External parties; no scenario).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The benefits adviser does not deliver options, or is late | `mgmt.provider-unavailable.benefits-options-not-delivered` | No programme is proposed from missing options, and the plans on offer stay as they were | Asks the adviser again. Open: who takes it up when that fails |
| No benefits adviser is engaged, or it is not settled who the adviser is | `mgmt.undecided.benefits-adviser-not-defined` | Nothing is handed over | Stops and raises the open question (entry, open questions 2 and 6) |
| Options need facts about the workforce and no rule says what may be given to an adviser | `mgmt.undecided.workforce-facts-for-benefits-design` | No personal data is handed over | Stops and raises the open question (entry, open question 3) |
| Which benefits must be provided or offered where people work is needed and not published | `mgmt.undecided.benefits-obligations-by-work-location` | No programme is reported as meeting obligations that are not known | Stops and raises the open question; the states where people work are not listed |
| The approver declines the proposed programme | `mgmt.declined.benefits-programme-not-approved` | The programme does not stand; the plans on offer stay as they were (guarantee 2) | Changes the proposal, or asks the adviser for further options, and proposes again |
| A programme's plans are to be passed on to be administered and the programme is not approved | `mgmt.not-ready.benefits-programme-not-approved` | Nothing is passed to Payroll & benefits (guarantee 2) | Takes the proposal to approval |
| The plans on offer are asked for and no programme is approved | `mgmt.not-ready.no-benefit-plan-on-offer` | Nothing is returned as a plan on offer | Waits for a programme to be approved |
| A programme is to be changed or ended while employees are enrolled in its plans | `mgmt.undecided.benefits-programme-change-with-enrolments` | Open | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/benefits-notices-to-a-new-employee` (external constraint; US federal and Canada federal only): the plans chosen here determine which of its points 3 to 6 apply. No precondition or guarantee states them; they show in benefits administration.
- The programmes are designed in Organizational well-being and administered in Payroll & benefits (Management domain map; no catalog rule): guarantees 3 and 4.
- External parties connect through an anti-corruption layer (Management context map; no catalog rule): guarantee 5 and the adviser rows in Inputs and Outputs.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): the error `mgmt.undecided.workforce-facts-for-benefits-design`.

## Related capabilities

No edge from this capability to another capability of the journey *Setting the people strategy and workforce plan* is shown by the sources. People strategy `precedes` this capability; the edge is in the [people strategy contract](people-strategy.md). The Management Team's agreement (stage 5, `mgmt:capability/consensus-decision-making`) comes before the carrying into benefits (stage 6); it is reported as `precedes` in the run notes.

Outside this journey: Benefits administration (`mgmt:capability/benefits-administration`) relies on the plans on offer (its precondition 2); that edge belongs to its own contract and journey.

## Links

- Capability entry: [`../capabilities/benefits-programme-design.md`](../capabilities/benefits-programme-design.md)
- Specification: [`../specifications/benefits-programme-design.feature`](../specifications/benefits-programme-design.feature)
- Rules: [`../policies/benefits-notices-to-a-new-employee.md`](../policies/benefits-notices-to-a-new-employee.md)
- Decisions: none specific to benefits design. Management domain map, Human Resources (subdomain table) and Decisions from review, "How is a capability's degree of automation recorded?"
- Cross-domain contracts it relies on: none. The benefits provider is an external party (context-map row "Benefits & wellness providers, Organizational well-being, Benefits and well-being programmes", two-way); no contract for an external-party row exists, and none is written here. The hand-over to Payroll & benefits stays inside Human Resources.

## Open questions

1. Whether a context-map row with an external party gets a contract of its own (the same question as in the benefits administration contract).
2. Preconditions 1 and 2 and guarantees 1 and 2 rest on the capability's candidate mode and provider, not on a recorded decision.
3. Whether the Management Team's consensus decision, or an approval of the cost, is needed besides the role holder's approval (entry, open questions 4 and 5). If so, precondition 2 changes.
4. What may be given to an adviser (entry, open question 3): the Outputs table leaves it open and hands over no personal data meanwhile.
5. Three hand-overs have no context-map row: benefits obligations from Compliance to Organizational well-being; the engagement of an adviser and the contracting of providers between Organizational well-being and Procurement; and the cost of a programme to whichever budget carries it.
6. A programme changed or ended while employees are enrolled: nothing is recorded.
