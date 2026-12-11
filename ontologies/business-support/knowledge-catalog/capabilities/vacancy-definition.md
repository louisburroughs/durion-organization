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
  - "ontologies/management/domain-models/domain-map.md (Human Resources; Decisions from review: how roles and base pay are set)"
  - ontologies/management/knowledge-graph/graph.yaml (mgmt:journey/new-role-request)
  - mgmt:catalog/contract/hiring-procedures
  - bss:catalog/contract/hiring-under-corporate-procedures
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 4)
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

The coordinator is accountable for the vacancy being defined: the role drafts the role description and confirms that the record matches what the team agreed. Whether to open the vacancy, the role description itself, and later who the team chooses, are the team's decisions by consensus (steward survey, Team Management 4, 7 December 2026).

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, provider **in-house**. Reason given there: "AI drafts the role description from the identified need; the team approves it before asking for the vacancy to be opened." "The team approves" means the team's consensus: the role description binds the team (steward survey, Team Management 4).

## Starts when

The Business Support Team has identified a staffing need (`bss:journey/member-hiring`, stage 1), its own check has given the result that the planned hire fits its existing operating budget (stage 2), and it has agreed by consensus to open a vacancy (stage 3). This capability is in stage 3, "Consensus on opening a vacancy, and definition of the vacancy", after the consensus.

## Ends when

A vacancy of the Business Support Team is opened within corporate hiring procedures, for a published role, and sourcing of candidates can start (stage 4); or no vacancy is opened because the role is not a published one.

Finding, screening and selecting candidates, and carrying the hire through, are outside this capability ([Hiring under corporate procedures](hiring-under-corporate-procedures.md) takes the opened vacancy as its precondition 2).

## Exceptions

Settled by the sources:

- **The role is not in the published role and pay frameworks.** No vacancy is opened for it: a vacancy is for a published role ([Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md); Hiring procedures contract, guarantee 1). The Management graph holds a candidate journey for it, `mgmt:journey/new-role-request`, "Adding a role a team needs", whose first stage uses this capability; whether a team may request a new role at all is not decided (that journey's gap).
- **No consensus to open a vacancy.** No vacancy is defined or put forward (domain map, Consensus decisions & escalation). A consensus to open that the team cannot reach goes to Business Support's consensus facilitation first, then by escalation to the Management Team; the outcome only returns the matter to the team, and no vacancy is opened on the outcome of an escalation alone (decisions of 5 December 2026, Management domain map, Decisions from review; [Consensus decision-making](consensus-decision-making.md), Exceptions).
- **The planned hire does not fit the team's budget.** No vacancy is opened while the result of the team's own budget check is "does not fit": the vacancy cannot be opened until the hire fits the existing budget. It is a condition on the result of the team's own check; no role and no other team confirms or approves the budget for the hire (decisions of 5 December 2026). What the team does next is open ([Operating budget management](operating-budget-management.md), open question 3).
- **The role description is not agreed by the team's consensus.** It is not put forward; the membership coordinator's confirmation alone does not make it stand (graph, mode reason; steward survey, Team Management 4).

Not settled; each is an open question:

- Whether opening a vacancy needs any Management Team step beyond following the corporate procedures (journey stage 3, gap), and so of whom the opening is "asked".
- The vacancy does not fit the corporate personnel and budget procedures, which are not defined.
- The team withdraws or changes the vacancy, or a framework changes while it is open.

## Rules it depends on

No new rule is written for this capability. It depends on rules held elsewhere:

- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (Management Team, draft). Its open questions include whether opening a vacancy needs any Management Team step.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft): the role and its base pay are the published ones; this capability sets neither.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft). That entry is worded for a Product Team; for the Business Support Team the same rule rests on the domain map and the operating model.
- [Screening is advisory](../policies/screening-is-advisory.md) (Business Support Team, draft), where the role's requirements go to Candidate screening support at the team's request.

## Used by

- `bss:journey/member-hiring`, "Hiring a Business Support Team member", stage 3, Consensus on opening a vacancy, and definition of the vacancy.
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
3. Settled; no longer open: no budget confirmation is a condition of opening the vacancy, because there is none (decision of 5 December 2026, Management domain map, Decisions from review). By the later decision of the same day the vacancy does depend on the result of the team's own budget check: it cannot be opened until the hire fits the existing budget. The number is kept so that references to the questions below still hold. Still open: how the result reaches this capability (where it is held, and whether a result of "fits" must still stand when the vacancy is opened), and whether the condition also holds where this capability is used outside the hiring journey (`bss:journey/capacity-shortfall-response`, `mgmt:journey/new-role-request`).
4. **Corporate personnel and budget procedures are not defined** (operating model, "To define"), so what a vacancy must contain to follow them is not known.
5. **What a role description holds** beyond the published role. Settled: the team agrees the role description by consensus, and the membership coordinator drafts it and confirms the record's wording (steward survey, Team Management 4, 7 December 2026). Whether that consensus is the same one as the consensus to open the vacancy (the only consensus before selection, decision of 5 December 2026) or a second one is not recorded.
6. **Passing the role's requirements to Candidate screening support.** The context map's row for screened candidates is with Product Teams; none carries the Business Support Team's own request.
7. **Where and to whom a vacancy is made known** (inside Durion, including transfer from the Technical Team; outside) is not recorded. What a vacancy notice may lawfully say, including any duty to state pay, is not covered by the RAG: US federal law first, then the states involved, which are not listed; Canada differs by province.
8. **Withdrawing or changing a vacancy**, and a framework that changes while a vacancy is open, have no rule.
9. **Role question, parked:** who holds the Business Support membership coordinator role is a role question for the Management domain map's open questions.
