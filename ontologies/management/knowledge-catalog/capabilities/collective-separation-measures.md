---
id: mgmt:catalog/capability/collective-separation-measures
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/collective-separation-measures]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Employment & separation; Compliance; Decisions from review, people strategy, workforce planning, collective redundancy and outplacement; time worked, leave and the record of where people work)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/capability/employee-record-keeping
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
---

# Collective separation measures

Plans and carries out the measures needed when many people leave at once, including the notices and consultation that apply.

No law is stated here. Which notices and consultation apply is a legal question that depends on where each affected person works, and the RAG holds no source on it. See Open questions.

## Where it sits

Employment & separation subdomain, Human Resources domain, Management Team (Management domain map, Employment & separation row: "collective measures when many people leave at once, and outplacement"; Decisions from review, "Who owns people strategy, workforce planning, collective redundancy and outplacement?"). A subdomain says where the responsibility lives; it does not act.

From the graph's `relates_to` edges: the workforce plan behind a measure comes from Talent acquisition; the notice and reporting obligations for each place people work come from Compliance; the signal of a product retirement, sale or team change comes from Product portfolio management, and the signal of a company-level restructuring from Strategy; final pay and benefits for the people affected are settled in Payroll & benefits. Where each person works is recorded in Employment & separation ([Employee record keeping](employee-record-keeping.md)).

Since steward survey Human Resources 3, the signal of a measure (from Product portfolio management or Strategy) goes to [Workforce planning](workforce-planning.md) in Talent acquisition, which sizes the measure in aggregate; this capability receives the sized measure and names the people. Since Human Resources 2, final pay for the people affected reaches Payroll & benefits from [Offboarding](offboarding.md), not from this capability. The graph's edges still show the old routes.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Employment and separation officer (`mgmt:role/employment-and-separation-officer`).
- Contributing: Payroll and benefits administrator (final pay and benefits for the people affected); People and pay framework steward (workforce-planning link to the measures); Well-being and safety coordinator (support for the people affected).
- In `mgmt:journey/collective-separation`, the Compliance officer is a role at the determination of notice and consultation obligations, and the Brand and communications steward at the communication to the people affected and the company.

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: rare, high-stakes work with notices and consultation that may be required by law (jurisdiction to check); people lead, AI helps plan.

## Starts when

In `mgmt:journey/people-strategy-and-workforce-planning`: the Management Team has agreed the workforce plan and the plan calls for a collective measure (stage 6; the journey's outcome says "where needed, collective measures"). In `mgmt:journey/collective-separation`: a product retirement, sale, team change or company restructuring means many people will leave at once; the signal goes to workforce planning, which sizes the measure in aggregate and passes it here (steward survey Human Resources 3).

## Ends when

The measure is planned, the notices and consultation that apply are done, and the people affected have been passed on for what follows in other capabilities: the termination decision and its execution, outplacement and offboarding (which hands over final pay; steward survey Human Resources 2) (`mgmt:journey/collective-separation`, stages 5 to 8; outcome: "Required notices and consultation are done, the people affected are separated lawfully with outplacement support").

## Exceptions

Settled by recorded decisions:

- The measure itself ends nobody's employment. The decision to terminate employment is reserved to the Management Team and sits in Employment & separation as its own capability; a team may remove a member from the team but not from the company ([Only the Management Team ends employment](../invariants/only-management-ends-employment.md)).
- Where a person works is not recorded: no place is assumed, and the pay benchmark is never used as the place of work (Management domain map, Decisions from review: the work-location record sits in Employment & separation; South Carolina is the pay benchmark, not where people work).

Not settled; each is an open question:

- How many people leaving, over what time, counts as "many people at once".
- Whether the people affected are offered places in other teams first, and who decides; teams decide their own membership (gap in `mgmt:journey/collective-separation`, stage 2).
- Compliance has not published the notice and reporting obligations for a place where an affected person works.
- Whether team members may transfer to a buyer of a product, and on what terms (gap in `mgmt:journey/product-sale-or-spin-off`, stage 5).
- Where members of a retired product's team go next (gap in `mgmt:journey/product-succession-or-retirement`, stage 5).

## Rules it depends on

- [Only the Management Team ends employment](../invariants/only-management-ends-employment.md) (Management Team, draft).
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft), point 3: the pay benchmark does not say where people work.
- Obligations and required controls are published once by Risk & Compliance in a stable form that every domain consumes as is (Management context map, between domains: open host service, published language). Recorded; no catalog rule, and no subdomain row from Compliance to Employment & separation.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry. Who is affected by a measure is personal data.
- [Employment and payroll records an employer must keep](../policies/employment-and-payroll-records-kept.md) (external constraint, draft; US federal and Canada federal only): bears on the records of the people affected, which Employment & separation and Payroll & benefits keep.
- [Advance notice of a collective separation](../policies/advance-notice-of-a-collective-separation.md) (`mgmt:catalog/policy/advance-notice-of-a-collective-separation`; external constraint, draft; US federal and Canada federal only, no state or provincial law): the written notice a covered employer gives before a plant closing or a mass layoff. Whether it applies to Durion is not known: headcount is not recorded, and how a "single site" reads for a remote workforce is not settled. Added on 5 December 2026; the rest of this entry was written before it and has not been brought into line.

## Used by

- `mgmt:journey/people-strategy-and-workforce-planning`, stage 6, "Carrying of the plan into frameworks, reward, benefits and separation measures".
- `mgmt:journey/collective-separation`, stages 2 ("Identification of who is affected and of redeployment options") and 4 ("Communication to the people affected and the company").
- `mgmt:journey/company-restructuring-or-transaction`, stage 6, "Workforce consequences".
- `mgmt:journey/product-succession-or-retirement`, stage 5, "Workforce consequences".
- `mgmt:journey/product-sale-or-spin-off`, stage 5, "Transfer of the product and its people".

This entry was written for the first journey; the others are listed from the graph and not covered in detail.

## Specification

[`../specifications/collective-separation-measures.feature`](../specifications/collective-separation-measures.feature)

## Contract

[`../contracts/collective-separation-measures.md`](../contracts/collective-separation-measures.md) (draft)

## Open questions

1. Outside evidence is missing. The RAG holds no source on the notice, consultation or reporting duties of an employer when many people are separated at once: US federal law, the law of each US state where an affected person works (the states are not listed), and where Canada differs (federal and provincial). Nothing here states any of it; the points are listed as evidence needed in the run notes. Durion's headcount, and how employees are counted across teams, are not recorded either.
2. What counts as "many people at once": no number, share or period is recorded. Whether it is set by law, by Durion or by both is part of question 1.
3. How who is affected is determined, and by which criteria. The decision to terminate is reserved to the Management Team; a product retirement or sale is decided in Product portfolio management and a restructuring in Strategy. Which of them settles who is affected is not recorded.
4. Whether redeployment into other teams is offered first, and who decides; teams decide their own membership (journey gap). Needs agreement from `pt-management`, `bss-team-management`, `tech-team-management` and `mgmt-team-management` before anything is proposed.
5. Whether a collective measure needs the Management Team's consensus decision as such, beyond the agreement of the workforce plan or the decision that causes it, and whether any of it belongs to the CEO or the CTO (Management domain map, open question 6).
6. "Consultation" with whom: no employee representation of any kind is recorded for Durion.
7. Which Compliance capability gives the obligations for each place, and by what message: no context-map row runs from Compliance to Employment & separation (the rows go to Talent acquisition, Payroll & benefits and Organizational well-being), and none carries the signal from Product portfolio management or Strategy, or the communication to Brand & corporate communications.
8. Who gives a notice that goes outside the company. Compliance handles filings and notices with regulators and government agencies (Management context map, External parties); whether a notice of this kind is a Compliance filing or is given from Employment & separation is not recorded. Needs agreement from `mgmt-risk-compliance`.
9. How the people affected in a Product Team relate to that team's profit participation in the year of the measure: not recorded. Needs agreement from `mgmt-finance-investor-relations` and `pt-finance`.
10. No state model is written: the states of a measure are not recorded.
