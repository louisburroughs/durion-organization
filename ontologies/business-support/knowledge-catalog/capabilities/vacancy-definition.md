---
id: bss:catalog/capability/vacancy-definition
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/vacancy-definition]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md (Human Resources; Decisions from review: how roles and base pay are set)
  - ontologies/management/knowledge-graph/graph.yaml (mgmt:journey/new-role-request)
  - mgmt:catalog/contract/hiring-procedures
  - bss:catalog/contract/hiring-under-corporate-procedures
  - mgmt:rag/organizational-operating-model
---

# Vacancy definition

Describing the role the team needs to fill and asking for the vacancy to be opened under the corporate hiring procedures. It is the Business Support Team's own-team step between agreeing to open a vacancy and looking for candidates.

## Where it sits

Subdomain **Membership & hiring**, in the Business Support Team's **Team Management** domain: "Selecting and hiring the team's own members within corporate personnel and budget procedures" (domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to Talent acquisition in the Management Team ("the corporate hiring procedures and role frameworks the vacancy follows"), to Candidate screening support in People Enablement ("destination of the role's requirements when screening is requested") and to the team's own Team budget & profit-share allocation ("confirmation of the budget for the vacancy"). That last description is from before the decision of 5 December 2026 (Management domain map, Decisions from review): there is no budget confirmation. What this capability takes from that subdomain is the result of the team's own budget check, and the graph's wording is to be brought into line.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Business Support membership coordinator (`bss:role/bss-membership-coordinator`).
- **Contributing:** the graph lists the Business Support budget steward (`bss:role/bss-budget-steward`): "Confirmation of the budget for the vacancy". By the decision of 5 December 2026 no role confirms or approves the budget for a hire, so that contribution no longer holds as worded; the graph edge is to be brought into line.
- **From the Management Team, in the journey:** People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`), for the hiring procedures and the role and pay frameworks the vacancy follows.

The coordinator is accountable for the vacancy being defined. Whether to open the vacancy, and later who the team chooses, are the team's decisions by consensus.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, provider **in-house**. Reason given there: "AI drafts the role description from the identified need; the team approves it before asking for the vacancy to be opened."

## Starts when

The Business Support Team has identified a staffing need (`bss:journey/member-hiring`, stage 1), its own check has given the result that the planned hire fits its existing operating budget (stage 2), and it has agreed by consensus to open a vacancy (stage 3). This capability is in stage 3, "Consensus on opening a vacancy, and definition of the vacancy", after the consensus.

## Ends when

A vacancy of the Business Support Team is opened within corporate hiring procedures, for a published role, and sourcing of candidates can start (stage 4); or no vacancy is opened because the role is not a published one.

Finding, screening and selecting candidates, and carrying the hire through, are outside this capability ([Hiring under corporate procedures](hiring-under-corporate-procedures.md) takes the opened vacancy as its precondition 2).

## Exceptions

Settled by the sources:

- **The role is not in the published role and pay frameworks.** No vacancy is opened for it: a vacancy is for a published role ([Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md); Hiring procedures contract, guarantee 1). The Management graph holds a candidate journey for it, `mgmt:journey/new-role-request`, "Adding a role a team needs", whose first stage uses this capability; whether a team may request a new role at all is not decided (that journey's gap).
- **No consensus to open a vacancy.** No vacancy is defined or put forward (domain map, Consensus decisions & escalation).
- **The role description is not approved.** It is not put forward (graph, mode reason; candidate).

Not settled; each is an open question:

- Whether opening a vacancy needs any Management Team step beyond following the corporate procedures (journey stage 3, gap), and so of whom the opening is "asked".
- The budget for the vacancy is not confirmed.
- The vacancy does not fit the corporate personnel and budget procedures, which are not defined.
- The team withdraws or changes the vacancy, or a framework changes while it is open.

## Rules it depends on

No new rule is written for this capability. It depends on rules held elsewhere:

- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (Management Team, draft). Its open questions include whether opening a vacancy needs any Management Team step.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft): the role and its base pay are the published ones; this capability sets neither.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft). That entry is worded for a Product Team; for the Business Support Team the same rule rests on the domain map and the operating model.
- [Screening is advisory](../policies/screening-is-advisory.md) (Business Support Team, draft), where the role's requirements go to Candidate screening support at the team's request.

## Used by

- `bss:journey/member-hiring`, "Hiring a Business Support Team member", stage 3, Definition of the vacancy and budget confirmation.
- `bss:journey/capacity-shortfall-response`, stage 5, Hiring where the shortfall is lasting.
- `mgmt:journey/new-role-request`, "Adding a role a team needs", stage 1, Description of the need by the team.

Only the first has been taken through these phases.

## Specification

[`../specifications/vacancy-definition.feature`](../specifications/vacancy-definition.feature)

## Contract

[`../contracts/vacancy-definition.md`](../contracts/vacancy-definition.md) (draft)

## Personal data

None. A vacancy describes a role, not a person. Nothing about a candidate or a member belongs in a role description.

## Open questions

1. **Does opening a vacancy need a Management Team step?** The graph says the team is "asking for the vacancy to be opened"; the Management Team's Hiring procedures contract says the procedures are "used, not started: the team reads what is published". Whether the Business Support Team opens its own vacancy by following the procedures, or asks Talent acquisition to open it, is not recorded (journey stage 3, gap; Hiring within corporate procedures, open questions).
2. **No context-map row carries a Business Support vacancy** to or from Talent acquisition: both context maps carry Membership & hiring to the Management Team for a resignation only, and the Management Team's cross-domain contract for hiring procedures and hires covers Product Teams only.
3. **The budget confirmation.** The graph names it as the budget steward's contribution here, and the journey puts it at stage 3; [Hiring under corporate procedures](hiring-under-corporate-procedures.md) also names a budget confirmation before the hand-over. Whether these are one confirmation or two, what "confirmed" means, and whether it is a condition of opening the vacancy rest on candidates only.
4. **Corporate personnel and budget procedures are not defined** (operating model, "To define"), so what a vacancy must contain to follow them is not known.
5. **What a role description holds** beyond the published role, and who in the team approves it. The graph's reason says "the team approves"; the accountable candidate role is the membership coordinator.
6. **Passing the role's requirements to Candidate screening support.** The context map's row for screened candidates is with Product Teams; none carries the Business Support Team's own request.
7. **Where and to whom a vacancy is made known** (inside Durion, including transfer from the Technical Team; outside) is not recorded. What a vacancy notice may lawfully say, including any duty to state pay, is not covered by the RAG: US federal law first, then the states involved, which are not listed; Canada differs by province.
8. **Withdrawing or changing a vacancy**, and a framework that changes while a vacancy is open, have no rule.
9. **Role question, parked:** who holds the Business Support membership coordinator role is a role question for the Management domain map's open questions.
