---
id: mgmt:catalog/contract/benefits-programme-design
status: accepted
steward: mgmt:role/well-being-and-safety-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/benefits-programme-design
graph_nodes: [mgmt:capability/benefits-programme-design]
sources:
  - mgmt:catalog/capability/benefits-programme-design
  - mgmt:catalog/specification/benefits-programme-design
  - mgmt:catalog/policy/benefits-notices-to-a-new-employee
  - mgmt:catalog/policy/benefit-plans-under-federal-law
  - mgmt:catalog/contract/benefits-administration
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 17)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 18)
---

# Benefits programme design: capability contract

Promises Payroll & benefits, and through it every employee, that a plan is on offer only as part of a benefits programme a Durion role holder has chosen and approved from the options a benefits adviser prepared, and that designing a programme enrols nobody. It states no law beyond pointing to the one external constraint in the catalog.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* What the programme is to achieve | The design brief. Open: what it holds; no source says | Well-being and safety coordinator (Organizational well-being) | no | always |
| The agreed people strategy | The strategy as the Management Team agreed it | People strategy (Talent acquisition) | no | when the design follows a people strategy. Open: what it can change (entry, open question 9) |
| The current plans, their take-up and engagement signals | Facts in aggregate about the plans on offer and how they are used; aggregates only (steward survey Human Resources 17) | Benefits administration (Payroll & benefits); Engagement measurement (Organizational well-being) | no | when a programme already exists (`mgmt:journey/benefits-programme-renewal`, stage 1) |
| *Proposed.* The benefits obligations that apply | Which benefits must be provided or offered, for each place people work | Compliance. Open: no context-map row carries benefits obligations to Organizational well-being | no | Open |
| *Proposed.* The options the benefits adviser prepared | Plan options, with the adviser's market and plan expertise | Benefits & wellness providers (external party). Open: whether an adviser is that party (entry, open question 2) | no | always |
| That the chosen provider is contracted | Procurement sources and contracts the provider Organizational well-being chose, and holds the contract; providers are engaged in advance (steward survey Human Resources 18) | Procurement (Shared Operations); context-map row "Organizational well-being, Procurement, Choice of benefits, well-being and outplacement providers" | no | before a plan is offered |
| The plan document and the named fiduciaries | That each plan has a plan document and named fiduciaries (steward survey Human Resources 18) | Open: the source is not named | no | before a plan is offered |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The design brief, as needed to prepare options | What the programme is to achieve. Open: which facts about the workforce may go with it (entry, open question 3) | Benefits & wellness providers (external party) | no. Open, as in the cell to the left |
| The approved benefits programme: the benefit plans on offer | Benefit plans on offer (Management glossary) | Benefits administration (Payroll & benefits) | no |
| *Proposed.* That a proposed programme was declined at approval | A fact about the proposal | Well-being and safety coordinator; nothing passes to Payroll & benefits | no |
| The provider chosen, for sourcing and contracting | Which provider Organizational well-being chose (steward survey Human Resources 18) | Procurement (Shared Operations); context-map row "Organizational well-being, Procurement, Choice of benefits, well-being and outplacement providers" | no |

## Preconditions

1. *Proposed.* A benefits adviser has prepared options ("A benefits programme is chosen from the options the benefits adviser prepares"; rests on the capability's candidate provider). The adviser was engaged in advance and Procurement holds the contract (steward survey Human Resources 18); context-map row "Organizational well-being, Procurement".
2. *Proposed.* For a plan to be on offer: a person holding the accountable role has approved the programme it belongs to ("Nothing is on offer until a programme is approved"; rests on the capability's candidate mode).
3. For a plan to be on offer: it has a plan document and named fiduciaries, and its provider is contracted by Procurement ("A plan is offered only with a plan document and named fiduciaries"; steward survey Human Resources 18).

## Guarantees

1. *Proposed.* The benefits programme offered to employees is one a Durion role holder chose among the adviser's options and approved; the choice is Durion's, not the adviser's ("A benefits programme is chosen from the options the benefits adviser prepares").
2. *Proposed.* No plan is a benefit plan on offer until the programme it belongs to is approved ("Nothing is on offer until a programme is approved").
3. The plans of an approved programme are the benefit plans on offer that Payroll & benefits administers, and employees are enrolled only in those ("The plans of an approved programme are the plans administered"; benefits administration contract, precondition 2 and guarantee 2).
4. Designing a programme enrols nobody; enrolment remains benefits administration ("Designing a programme enrols nobody").
5. A provider's or adviser's own terms are translated at the edge and do not become Management Team terms (Management context map, External parties; no scenario).
6. Organizational well-being chooses the provider; Procurement sources and contracts it and holds the contract ("Well-being chooses the provider and Procurement contracts it"; steward survey Human Resources 18).
7. When a renewal fails, the current plans are extended and stay on offer ("A failed renewal extends the current plans"; steward survey Human Resources 18).
8. An adviser receives facts about the workforce in aggregate only ("Benefits advisers receive aggregates only"; steward survey Human Resources 17).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The benefits adviser does not deliver options, or is late | `mgmt.provider-unavailable.benefits-options-not-delivered` | No programme is proposed from missing options, and the plans on offer stay as they were | Asks the adviser again. Open: who takes it up when that fails |
| *Proposed.* It is not settled who the adviser is in kind | `mgmt.undecided.benefits-adviser-not-defined` | Nothing is handed over | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Which benefits must be provided or offered where people work is needed and not published | `mgmt.undecided.benefits-obligations-by-work-location` | No programme is reported as meeting obligations that are not known | Stops and raises the open question; the states where people work are not listed |
| *Proposed.* The approver declines the proposed programme | `mgmt.declined.benefits-programme-not-approved` | The programme does not stand; the plans on offer stay as they were (guarantee 2) | Changes the proposal, or asks the adviser for further options, and proposes again |
| *Proposed.* A programme's plans are to be passed on to be administered and the programme is not approved | `mgmt.not-ready.benefits-programme-not-approved` | Nothing is passed to Payroll & benefits (guarantee 2) | Takes the proposal to approval |
| *Proposed.* The plans on offer are asked for and no programme is approved | `mgmt.not-ready.no-benefit-plan-on-offer` | Nothing is returned as a plan on offer | Waits for a programme to be approved |
| *Proposed.* A programme is to be changed or ended while employees are enrolled in its plans | `mgmt.undecided.benefits-programme-change-with-enrolments` | Open | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/benefits-notices-to-a-new-employee` (external constraint; US federal and Canada federal only): the plans chosen here determine which of its points 3 to 6 apply. No precondition or guarantee states them; they show in benefits administration.
- The programmes are designed in Organizational well-being and administered in Payroll & benefits (Management domain map; no catalog rule): guarantees 3 and 4.
- External parties connect through an anti-corruption layer (Management context map; no catalog rule): guarantee 5 and the adviser rows in Inputs and Outputs.
- "Personal data stays inside this domain" (Management domain map; no catalog entry) and aggregates only for benefits advisers (steward survey Human Resources 17): guarantee 8.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Consensus decision-making (`mgmt:capability/consensus-decision-making`) | precedes | This capability | The Management Team's agreement (journey stage 5) comes before the carrying into benefits (stage 6). Mere order. Listed here because consensus decision-making fills a slot and has no contract of its own |

People strategy `precedes` this capability; the edge is in the [people strategy contract](people-strategy.md).

Outside this journey: Benefits administration (`mgmt:capability/benefits-administration`) relies on the plans on offer (its precondition 2); that edge belongs to its own contract and journey.

## Links

- Capability entry: [`../capabilities/benefits-programme-design.md`](../capabilities/benefits-programme-design.md)
- Specification: [`../specifications/benefits-programme-design.feature`](../specifications/benefits-programme-design.feature)
- Rules: [`../policies/benefits-notices-to-a-new-employee.md`](../policies/benefits-notices-to-a-new-employee.md), [`../policies/benefit-plans-under-federal-law.md`](../policies/benefit-plans-under-federal-law.md)
- Decisions: steward survey Human Resources 17 and 18. Management domain map, Human Resources (subdomain table) and Decisions from review, "How is a capability's degree of automation recorded?"
- Cross-domain contracts it relies on: none. The benefits provider is an external party (context-map row "Benefits & wellness providers, Organizational well-being, Benefits and well-being programmes", two-way); no contract for an external-party row exists, and none is written here. The hand-over to Payroll & benefits stays inside Human Resources.

## Open questions

1. Whether a context-map row with an external party gets a contract of its own (the same question as in the benefits administration contract).
2. Preconditions 1 and 2 and guarantees 1 and 2 rest on the capability's candidate mode and provider, not on a recorded decision.
3. Whether the Management Team's consensus decision, or an approval of the cost, is needed besides the role holder's approval (entry, open questions 4 and 5). If so, precondition 2 changes.
4. Settled (guarantee 8; steward survey Human Resources 17): aggregates only. `mgmt.undecided.workforce-facts-for-benefits-design` is no longer used here.
5. Two hand-overs have no context-map row: benefits obligations from Compliance to Organizational well-being; and the cost of a programme to whichever budget carries it.
6. No error code covers a plan without a plan document or named fiduciaries (precondition 3), or a failed renewal (guarantee 7).
7. A programme changed or ended while employees are enrolled: nothing is recorded.
