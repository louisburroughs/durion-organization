---
id: mgmt:catalog/capability/corporate-continuity-planning
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/corporate-continuity-planning]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 5)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk; Decisions from review, "Who owns business continuity?", "Which Management subdomain declares and coordinates an emergency?", "Who holds emergency (break-glass) access to critical accounts held by one person or one team?", "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?", "Who holds the company-wide view of key-person dependency?")
  - ontologies/management/domain-models/context-map.md (section 1, Capital planning to Enterprise risk; section 2, All domains to Risk & Compliance)
  - ontologies/management/domain-models/journey-map.md (Exiting or replacing a critical vendor, stage 2; Keeping the corporate continuity plan ready, stages 1 and 3; Declaring and coordinating an emergency, stage 3)
  - ontologies/product-team/domain-models/journey-map.md (Assuring backup and recovery, stages 1 and 8)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, basis "map"; roles and journeys; none agreed)
  - mgmt:catalog/policy/corporate-continuity-plan-sits-in-enterprise-risk
  - mgmt:catalog/capability/supplier-risk-and-exit-planning
  - mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-056)
---

# Corporate continuity planning

Prepares and keeps current the corporation's own continuity plan for disruptions such as loss of people, funding, systems or a critical supplier.

## Where it sits

Enterprise risk subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Recorded decision: the corporation's own continuity plan sits with Enterprise risk; product backup and recovery requirements follow the standards path and each Product Team meets them ([the corporate continuity plan sits in Enterprise risk](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md)).

What sits elsewhere, by the capability's graph edges and recorded decisions:

- Supplier risk and exit planning for vendors every product depends on: Procurement (Shared Operations).
- Approval of the product backup and recovery requirements the plan relies on: Standards (Shared Operations).
- The emergency access the plan relies on: Workplace technology & support (Shared Operations), which holds break-glass access.
- The cash position and financial exposure: Capital planning (Finance & Investor Relations).
- Outside communication when the plan is in use: Brand & corporate communications (Strategy & Governance).
- Exercising the plan, and declaring and coordinating an emergency: other capabilities in Enterprise risk (`mgmt:capability/continuity-plan-exercising`, `mgmt:capability/emergency-declaration-and-coordination`).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Continuity and emergency coordinator (`mgmt:role/continuity-and-emergency-coordinator`).
- Contributing: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`; the risk scenarios and supplier exposure the plan addresses).
- In the journeys that use it, inputs come from the Corporate buyer, the Workplace technology administrator and the Treasurer (*Keeping the corporate continuity plan ready*, stage 1), and from the Site reliability engineer (Product Team; *Assuring backup and recovery*, stage 8).

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can draft and refresh the plan from known dependencies; an accountable role must approve what the corporation commits to.

## Starts when

- In *Exiting or replacing a critical vendor* (`mgmt:journey/supplier-exit`), stage 2 "Report to the enterprise risk register": the supplier risk of a vendor the corporation or every product depends on has been assessed in Procurement (stage 1), and the plan is checked for the loss of that vendor.
- In *Keeping the corporate continuity plan ready*: the plan is due for review, an exercise is scheduled, or a change in people, systems, suppliers or funding affects it (journey trigger).
- In *Declaring and coordinating an emergency*, stage 3: an emergency has been declared and the plan is used in coordinating the response.

## Ends when

A plan, or a revision of it, has been approved by the accountable role holder and stands as the corporation's continuity plan (graph mode reason). Exercising it, declaring an emergency and deciding to exit a vendor are not part of it.

## Exceptions

Settled by a recorded decision:

- A product's own backup and recovery requirements are not set in the corporate plan: they follow the standards path and each Product Team meets them ([policy](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md), point 2).
- Nobody holds a company-wide view of key-person dependency: each team manages its own ([the team manages its own key-person dependency](../../../product-team/knowledge-catalog/policies/team-manages-its-own-key-person-dependency.md), point 2). The corporate plan does not take that over.

Following from the capability's candidate mode (not a decision):

- A draft that the accountable role holder has not approved, or has declined, does not stand as the plan.

Following from a recorded gap (not a decision):

- The plan is not the decision to exit a vendor: the Management Team decides the exit of a vendor every product depends on by consensus, after Enterprise risk has checked the continuity plan for its loss (steward survey Shared Operations 5).

Not settled; each is an open question:

- Who approves the plan (gap, *Keeping the corporate continuity plan ready*, stage 3).
- A vendor fails suddenly before the plan addresses it (the supplier-exit journey leads to an emergency declaration).
- An input reaches the plan over a link no context map records. Supplier risk, backup and recovery requirements, emergency access and a Product Team's recovery results now each have a row (Shared Operations 5 and 8; fourth open register, mgmt4-056).

## Rules it depends on

- [The corporate continuity plan sits in Enterprise risk](../policies/corporate-continuity-plan-sits-in-enterprise-risk.md) (Management Team, draft; written in this run from the Decisions from review).
- [The team manages its own key-person dependency](../../../product-team/knowledge-catalog/policies/team-manages-its-own-key-person-dependency.md) (Product Team, draft): no company-wide key-person view is assumed.
- [Buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): supplier risk comes from Procurement and is not assessed here.
- No rule on the content of the plan, its review interval or its approver is recorded. None can be linked.

## Used by

- `mgmt:journey/supplier-exit`, stage 2, "Report to the enterprise risk register".
- `mgmt:journey/corporate-continuity-plan`, stages 1 and 3.
- `mgmt:journey/cross-team-emergency`, stage 3.
- `pt:journey/backup-and-recovery-assurance`, stages 1 and 8 (Product Team).

## Specification

[`../specifications/corporate-continuity-planning.feature`](../specifications/corporate-continuity-planning.feature)

## Contract

[`../contracts/corporate-continuity-planning.md`](../contracts/corporate-continuity-planning.md) (draft). No cross-domain contract was written: the only context-map row that carries one of its inputs (Capital planning to Enterprise risk, "Financial exposure") is owned by Capital planning and already has a contract; the other inputs and the plan itself cross no recorded row.

## Open questions

1. Who approves the corporate continuity plan (recorded gap, *Keeping the corporate continuity plan ready*, stage 3). The tool design names the accountable role as approver until it is set.
2. What the plan must hold (which disruptions, which recovery objectives) and how often it is reviewed: nothing is recorded.
3. *Decided 11 December 2026 (fourth open register, mgmt4-056):* backup and recovery requirements come on a separate row Standards to Enterprise risk (row 1, option A), emergency access arrangements on the row Workplace technology & support to Enterprise risk (row 2: which accounts, never the credentials), and a Product Team's recovery results on the row SRE to Enterprise risk (row 3: a report, never a gate), all taken up here; the cartographer draws them. Supplier risk from Procurement now crosses the row Enterprise risk and Procurement (Shared Operations 5 and 8), and every team's continuity input crosses its report row, the Management Team's included (second confirmation cycle, Q-083 and C-14, 10 December 2026).
4. Whether the plan is made known to Product Teams, the Business Support Team and the Technical Team, and in what form: the Product Team's backup and recovery journey "comes from" the plan, but no context-map row carries it.
5. How the plan joins Brand & corporate communications when it is in use: the graph names the coordination; the only row (Enterprise risk to Brand & corporate communications, "Declared emergencies") carries declared emergencies, not the plan.
6. In *Exiting or replacing a critical vendor*, what the continuity planning step adds to the report to the risk register: whether the plan is revised for each critical vendor's assessed risk, or only checked. The journey names the capability without saying.
7. *Decided 7 December 2026 (steward survey Risk & Compliance 7):* continuity input names responsibilities only, never the people who hold them. Each team's continuity input and residual key-person dependency arrive in its approved risk report for the cycle (steward survey Risk & Compliance 5).
8. Whether any law, insurer or customer contract requires a continuity plan of a given form (US federal and the states involved, which are not listed; Canada). No source is in the RAG.
