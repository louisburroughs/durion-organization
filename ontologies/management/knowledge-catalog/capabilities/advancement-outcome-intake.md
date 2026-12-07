---
id: mgmt:catalog/capability/advancement-outcome-intake
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/advancement-outcome-intake]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, Talent retention; open question 8)
  - ontologies/management/domain-models/context-map.md (Technical Team and Talent retention, advancement and transfer outcomes; Talent retention to Payroll & benefits)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md (Advancement & transfer pathways)
  - ontologies/technical/domain-models/context-map.md (Advancement & transfer pathways, advancement & transfer outcomes)
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/contract/pay-and-reward-decisions
  - tech:catalog/policy/transfer-needs-selection-by-the-receiving-team
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10)
---

# Advancement outcome intake

Takes the Technical Team's advancement and transfer outcomes into pay and reward decisions. It receives an outcome that has already been agreed elsewhere and passes it on; it decides nothing about the advancement, the transfer or the pay.

No law is stated here: none that bears on this hand-over is in the RAG. See Open questions.

## Where it sits

Talent retention subdomain, Human Resources domain, Management Team (Management domain map, Talent retention row: pay and reward decisions are "informed by engagement signals and by the Technical Team's advancement and transfer outcomes"). A subdomain says where the responsibility lives; it does not act.

The outcomes come from the Technical Team's Advancement & transfer pathways subdomain (Management context map, "Technical Team, Talent retention, Advancement and transfer outcomes, Into the Management Team"; Technical context map, "Advancement & transfer pathways, advancement & transfer outcomes, Out to the team"). They are passed to [Pay and reward decisions](pay-and-reward-decisions.md), in the same subdomain.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Reward and retention specialist (`mgmt:role/reward-and-retention-specialist`).
- Contributing: People and pay framework steward (`mgmt:role/people-and-pay-framework-steward`; use of advancement and transfer outcomes in placement and workforce planning).
- In the journeys that use it, the Technical Team's Talent pathway steward (`tech:role/talent-pathway-steward`) reports the outcome.

## How it is done

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: receiving agreed advancement and transfer outcomes and passing them into pay decisions is a rule-based hand-over.

## Starts when

The Technical Team reports an advancement or transfer outcome (`mgmt:journey/pay-change-after-advancement`, trigger and stage 1; `tech:journey/member-advancement`, stage 3; `tech:journey/transfer-to-product-team` and `tech:journey/transfer-to-business-support`, stage 7). In `mgmt:journey/employee-transfer-between-teams` it is used in stage 2, after the receipt of the agreed move in stage 1; what starts it there when the move does not come from the Technical Team is open (Open questions 1).

## Ends when

The outcome has been received and passed into pay and reward decisions (graph description). In `mgmt:journey/employee-transfer-between-teams` the stage it belongs to ends with the employee's role, pay and agreement updated; the pay decision and the agreement are other capabilities' work ([Pay and reward decisions](pay-and-reward-decisions.md), [Employment agreements](employment-agreements.md)).

## Exceptions

Settled by recorded statements:

- Intake does not decide or reopen a transfer. Moving to another team needs that team to select the member ([Transfer needs selection by the receiving team](../../../technical/knowledge-catalog/policies/transfer-needs-selection-by-the-receiving-team.md), Technical Team); the outcome arrives already agreed.
- Intake decides no pay. The decision sits in Pay and reward decisions, and base pay stays the published rate for the role ([Published roles and base pay](../policies/published-roles-and-base-pay.md)).
- Intake receives every agreed move between teams, not only the Technical Team's outcomes: member exchanges, rebuilds of a team and moves to the Management Team included (steward survey Human Resources 10).
- Intake records the published role the employee holds after the move; pay changes only if the role does (steward survey Human Resources 10).
- The member must agree to the move, and a move may be withdrawn before it takes effect (steward survey Human Resources 10).
- Only outcomes that change a person's role cross from the Technical Team by name; its assessments, plans and findings stay with that team (steward survey Human Resources 9).

Not settled; each is an open question:

- The outcome arrives only as an aggregate report (`tech:journey/advancement-and-transfer-reporting`, stage 2), which names no employee and changes no one's role.

## Rules it depends on

- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): the outcome can lead only to pay at a published rate.
- [Transfer needs selection by the receiving team](../../../technical/knowledge-catalog/policies/transfer-needs-selection-by-the-receiving-team.md) (Technical Team, draft): a transfer outcome exists only because a team selected the member.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry. An outcome about a named employee is personal data once received and passes only between Human Resources subdomains. How the outcome crosses from the Technical Team under this statement is open (Open questions 3).

## Used by

- `mgmt:journey/employee-transfer-between-teams`, stage 2, "Update of role, pay and agreement".
- `mgmt:journey/pay-change-after-advancement`, stage 1, "Receipt of the advancement or transfer outcome".
- `tech:journey/member-advancement`, stage 3, "Report of the outcome to the Management Team".
- `tech:journey/transfer-to-product-team`, stage 7, and `tech:journey/transfer-to-business-support`, stage 7, "Report of the transfer outcome".
- `tech:journey/advancement-and-transfer-reporting`, stage 3, "Intake by the Management Team".
- `tech:journey/advancement-criteria-setting`, stage 3, "Check against pay and reward frameworks".

This entry was written for the first journey; the others are listed from the graphs and not covered in detail.

## Specification

[`../specifications/advancement-outcome-intake.feature`](../specifications/advancement-outcome-intake.feature)

## Contract

[`../contracts/advancement-outcome-intake.md`](../contracts/advancement-outcome-intake.md) (draft)

## Open questions

1. **What receives a move between teams that is not a Technical Team outcome.** The journey map records the gap: "No HR capability receives a transfer explicitly; it falls between New-hire intake and Advancement outcome intake." The graph description covers only "the Technical Team's advancement and transfer outcomes". Whether this capability also receives a member exchange and other moves between teams, or a capability of its own is needed, is not decided. No context-map row carries a move from a Product Team's Membership & hiring to Human Resources.
2. **Whether an advancement or a transfer changes the published role and pay.** The pay and reward decisions contract expects "into which published role"; the Technical Team's journey map says it is not stated whether a transfer changes the member's role and pay, and nothing records how a level in the Technical Team's skills framework relates to a published role.
3. **Individual or aggregate.** The Technical Team's reporting journey prepares an aggregate report so that individual personnel data stays out of shared records; a pay decision about an employee needs an outcome about that employee. Which of the two crosses on the context-map row, and for which use, is not recorded.
4. How the change of team is recorded, and where (the journey has Employee record keeping in stage 4; the Technical Team's map says how the Management Team records the change of team is not stated). Whether intake passes the outcome to Employment & separation as well as to pay decisions is open.
5. From what date an outcome takes effect, and whether intake comes before or after the member has moved (the Technical Team's transfer journeys report the outcome last, after onboarding into the new team).
6. The use of outcomes in placement and workforce planning (the contributing role's edge in the graph) and in the check of advancement criteria against the pay frameworks (`tech:journey/advancement-criteria-setting`, stage 3) is not described by any source beyond those lines.
7. The cross-domain contract for the context-map row "Advancement and transfer outcomes" is not written; the Technical Team owns what is exposed.
8. Outside evidence is missing: US federal and state rules, and where Canada differs, on notice of a change in role or pay and on passing an employee's development information between teams are not in the RAG; the US states where people work are not listed. Nothing here states them.
9. No state model is written: the states of an outcome (received, passed on) are *Proposed* only in the contract's wording.
