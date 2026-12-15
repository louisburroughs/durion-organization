---
id: mgmt:catalog/capability/benefits-programme-design
status: accepted
steward: mgmt:role/well-being-and-safety-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/benefits-programme-design]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Organizational well-being, Payroll & benefits; Decisions from review, how a capability's degree of automation is recorded)
  - ontologies/management/domain-models/context-map.md (External parties, Benefits & wellness providers)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/capability/benefits-administration
  - mgmt:catalog/policy/benefits-notices-to-a-new-employee
  - mgmt:rag/research-note-employee-records-and-benefits
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 17)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 18)
---

# Benefits programme design

Chooses and shapes the benefits programmes offered to employees, with benefits providers.

Which benefit plans Durion has or intends is not recorded anywhere. This entry states where the choice sits, who brings what to it, and what follows from it.

## Where it sits

Organizational well-being subdomain, Human Resources domain, Management Team (Management domain map, Organizational well-being row: "Benefits and well-being programmes"). A subdomain says where the responsibility lives; it does not act.

The plans chosen here are administered in Payroll & benefits ([Benefits administration](benefits-administration.md); graph: "administration of the plans"). Benefits & wellness providers connect to Organizational well-being for "Benefits and well-being programmes", two-way, through an anti-corruption layer like every external party (Management context map).

## Roles

- Accountable: Well-being and safety coordinator (`mgmt:role/well-being-and-safety-coordinator`).
- Contributing: Payroll and benefits administrator (administrability of the plans); Reward and retention specialist (fit of benefits with the overall reward offer).
- In `mgmt:journey/benefits-programme-renewal`, the Corporate buyer (`mgmt:role/corporate-buyer`) is a role at the selection of providers and plans and at the contracting with the providers, and the Compliance officer at the check of benefits obligations.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: third-party. Reason given in the graph: a benefits broker or adviser brings market and plan expertise and prepares options; a Durion role holder chooses and approves. For a third-party capability the mode describes Durion's part in it (Management domain map, Decisions from review, "How is a capability's degree of automation recorded?").

## Starts when

In `mgmt:journey/people-strategy-and-workforce-planning`: the Management Team has agreed the people strategy and workforce plan, and they are carried into benefits (stage 6). In `mgmt:journey/benefits-programme-renewal`: a benefits plan comes up for renewal, or the people strategy calls for a change. In `mgmt:journey/engagement-and-retention-review`: a retention review decides on actions.

## Ends when

A benefits programme is chosen and approved, and its plans are the benefit plans on offer, ready to be administered in Payroll & benefits (Management glossary, "Benefit plans on offer"). The outcome of `mgmt:journey/benefits-programme-renewal` goes further ("Agreed benefit plans are contracted, configured and communicated to employees"); contracting, configuration and communication are other capabilities' work in that journey.

## Exceptions

Settled by recorded decisions:

- Organizational well-being chooses the benefits providers; Procurement sources and contracts them and holds the contract (steward survey Human Resources 18).
- Providers are engaged in advance, not when a need arises (steward survey Human Resources 18).
- A plan is offered only once it has a plan document and named fiduciaries (steward survey Human Resources 18).
- A renewal that fails extends the current plans; employees are not left without them (steward survey Human Resources 18).
- Benefits advisers receive aggregates only (steward survey Human Resources 17).

Not settled; each is an open question:

- The benefits adviser does not deliver options, or is late.
- The approver declines the proposed programme.
- The benefits that must be provided or offered differ by where people work: benefit obligations depend on the states where people work, which are not listed (gap in `mgmt:journey/benefits-programme-renewal`, stage 2).
- A plan in a programme cannot be administered as designed.
- A programme is changed or ended while employees are enrolled in its plans.

## Rules it depends on

- [Benefits notices and enrolment limits for a new employee](../policies/benefits-notices-to-a-new-employee.md) (`mgmt:catalog/policy/benefits-notices-to-a-new-employee`; external constraint, draft; US federal and Canada federal only, no state or provincial law). Its point 1 records what US federal law does and does not require an employer to provide, and points 3 to 6 bind only once a plan of a given kind is offered or a headcount is reached; which plans are offered is decided here, so the choice determines which of those points apply.
- [What federal law requires of a benefit plan an employer sets up](../policies/benefit-plans-under-federal-law.md) (`mgmt:catalog/policy/benefit-plans-under-federal-law`; external constraint, draft; US federal and Canada federal only, no state or provincial law): which plans come under ERISA, the written plan and fiduciary duties, and how the large-employer headcount is counted. Which points apply is not known: Durion's headcount, related entities and intended plans are not recorded. Added on 5 December 2026; the rest of this entry was written before it and has not been brought into line.
- Benefits and well-being programmes sit in Organizational well-being; benefits administration sits in Payroll & benefits (Management domain map, Human Resources). Recorded; no catalog rule.
- Every external interface goes through an anti-corruption layer (Management context map, External parties). Recorded; no catalog rule.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry. See Open questions for what an adviser may be given.
- Buying for the corporation and managing its vendors sits in Procurement (Management domain map, Shared Operations). Recorded; no catalog rule for benefits providers.

## Used by

- `mgmt:journey/people-strategy-and-workforce-planning`, stage 6, "Carrying of the plan into frameworks, reward, benefits and separation measures".
- `mgmt:journey/benefits-programme-renewal`, stages 1 ("Review of the current plans, take-up and employee signals") and 3 ("Selection of providers and plans").
- `mgmt:journey/engagement-and-retention-review`, stage 5, "Decision on retention actions".

This entry was written for the first journey; the others are listed from the graph and not covered in detail.

## Specification

[`../specifications/benefits-programme-design.feature`](../specifications/benefits-programme-design.feature)

## Contract

[`../contracts/benefits-programme-design.md`](../contracts/benefits-programme-design.md) (draft)

## Evidence

- [`mgmt:rag/research-note-employee-records-and-benefits`](../../../management/rag/sources/research-notes/employee-records-benefits.md): research note behind the policy above. US federal and Canada federal level only. Evidence is not policy.

Still missing: state and provincial benefit mandates, and the rules for designing a plan (as distinct from the notices and limits that start at hire or enrolment).

## Open questions

1. Which benefit plans Durion has or intends is not recorded, and neither is who is eligible for them.
2. Who the third-party provider is in kind. The graph's reason names "a benefits broker or adviser"; the context map has one external party, "Benefits & wellness providers", connected to Organizational well-being, Talent retention and Payroll & benefits. Whether an adviser is that party or a further one is not recorded.
3. Partly closed (steward survey Human Resources 17): benefits advisers receive aggregates only. Which privacy and vendor security requirements cover the adviser (they sit in Business Support), is not recorded. Needs agreement from `bss-data-management-security`. Runs into the parked point in the Management domain map, open question 8.
4. Where the choice is agreed. The graph has a role holder choose and approve; the journey this entry was written for has the Management Team agree the people strategy and plan first (stage 5). Whether a benefits programme, which commits the corporation's money, also needs the Management Team's consensus decision or a larger-item approval is not recorded.
5. How the cost of a programme is set against a budget, and whose: no source says. Needs agreement from `mgmt-finance-investor-relations` and `mgmt-team-management` before anything is proposed.
6. **Closed** (steward survey Human Resources 18): Organizational well-being chooses providers and Procurement sources, contracts and holds the contract.
7. How Compliance's benefits obligations reach the design: the context-map row from Compliance to Organizational well-being carries health and safety obligations only.
8. Whether the same programme is offered to every employee in every team, and what differs by US state, by Canadian province or by country. The US states where people work are not listed.
9. How the people strategy is carried into the programme (journey stage 6): no source says what it can change.
10. No state model is written: the states of a programme (proposed, approved, on offer, ended) are not recorded.
