---
id: mgmt:catalog/capability/benefits-administration
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/benefits-administration]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources; Organizational well-being; Payroll & benefits)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 18)
---

# Benefits administration

Administers the benefit plans on offer, including enrolment and employees' claims, with the benefits providers. This entry covers only what the journey *Employing a person a team has selected* needs: enrolling a new employee in the plans on offer. Life-event changes, claims and the renewal of the programme are not covered.

No benefits law is stated here: none is in the RAG. See Open questions.

## Where it sits

Payroll & benefits subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The benefits programmes themselves are designed in Organizational well-being (`mgmt:capability/benefits-programme-design`); this capability administers what is on offer. Benefits and wellness providers connect to Payroll & benefits for "benefit plans, enrolment", through an anti-corruption layer like every external party (Management context map).

## Roles

- Accountable: Payroll and benefits administrator (`mgmt:role/payroll-and-benefits-administrator`).
- Contributing: Well-being and safety coordinator (design of the programmes being administered).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with an AI-assisted secondary mode. Provider: in-house. Reason given in the graph: enrolment and plan changes follow rules; a person handles claim problems and exceptions with the providers.

## Starts when

In this journey: the new employee's [employment record](employee-record-keeping.md) is open and states where the person works (stage 6). In `mgmt:journey/benefits-enrolment-and-claims` the trigger is "an employee joins".

## Ends when

In this journey: the new employee is enrolled, with the benefits provider, in the plans the employee chose, and the deductions that follow have been passed to [payroll processing](payroll-processing.md) (`mgmt:journey/benefits-enrolment-and-claims`, outcome: "The employee is enrolled in the plans they chose, deductions match").

## Exceptions

Settled by a recorded decision (steward survey Human Resources 18):

- A plan is administered only if it is offered, and a plan is offered only with a plan document and named fiduciaries.
- A renewal that fails extends the current plans: enrolments in them continue.
- Providers are chosen in Organizational well-being, contracted by Procurement, which holds the contract, and engaged in advance.

Not settled; each is an open question:

- No benefit plan is on offer yet: none is recorded in this repository.
- The new employee makes no choice, or chooses no plan.
- The benefits provider does not confirm the enrolment.
- The benefits on offer or required differ by where the person works: benefit obligations depend on the states where people work, which are not listed (gap in `mgmt:journey/benefits-programme-renewal`).
- The person withdraws before employment starts, after the enrolment.

## Rules it depends on

No catalog policy or invariant covers benefits yet. Recorded statements this capability rests on:

- Benefits and well-being programmes sit in Organizational well-being; benefits administration sits in Payroll & benefits (Management domain map, Human Resources).
- Every external interface goes through an anti-corruption layer: a provider's own terms are translated at the edge and never become Management Team terms (Management context map, External parties).
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry. Enrolment passes personal data to an outside provider, so the statement cannot hold as written; see Open questions.
- [Benefits notices and enrolment limits for a new employee](../policies/benefits-notices-to-a-new-employee.md) (`mgmt:catalog/policy/benefits-notices-to-a-new-employee`; external constraint, draft, added after the sentence above was written): the notice every new employee gets, and the notices and limits that apply once a plan is offered. US federal and Canada federal only; no state or provincial law.

## Used by

- `mgmt:journey/new-hire-employment`, stage 7, "Set-up on payroll, tax withholding and benefits".
- Also, per the graphs (not covered by this entry): `mgmt:journey/benefits-enrolment-and-claims`, `mgmt:journey/benefits-programme-renewal`, `mgmt:journey/payroll-run`, `mgmt:journey/work-location-change`, `mgmt:journey/long-absence`, `mgmt:journey/voluntary-separation`, `mgmt:journey/death-in-service`, `mgmt:journey/collective-separation`. The generated journey maps hold the full list.

## Specification

[`../specifications/benefits-administration.feature`](../specifications/benefits-administration.feature)

## Contract

[`../contracts/benefits-administration.md`](../contracts/benefits-administration.md) (draft)

## Open questions

1. Which benefit plans are on offer is not recorded; the programme is designed in Organizational well-being and contracted through Procurement (`mgmt:journey/benefits-programme-renewal`).
2. Who is eligible for which plan, from when, how long a new employee has to choose, and what happens when no choice is made are not recorded. They depend on the plans' terms and on law that is not in the RAG (US federal and the states where people work, which are not listed; then Canada, federal and provincial). Nothing here states it.
3. Outside evidence is missing: which benefits or contributions an employer must provide or offer, and what an employer must tell a new employee about them, in the US and then in Canada. The points are listed as evidence needed in the run notes.
4. How "personal data stays inside this domain" fits enrolment data passing to an outside benefits provider, and which privacy and vendor security requirements cover the provider (Privacy & data protection and vendor security sit in Business Support). Needs agreement from `bss-data-management-security`. Runs into the parked point in the Management domain map, open question 8.
5. **Closed** (steward survey Human Resources 6): enrolment need not be complete before the new employee is handed to the team on the first day; it may finish later.
6. The same benefits providers connect to three subdomains (Organizational well-being, Talent retention, Payroll & benefits); which of them holds the provider relationship for enrolment problems is a role question. Organizational well-being chooses the provider and Procurement holds the contract (steward survey Human Resources 18).
7. No state model is written: the states of an enrolment are not recorded.
