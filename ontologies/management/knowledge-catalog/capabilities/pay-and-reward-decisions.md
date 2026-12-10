---
id: mgmt:catalog/capability/pay-and-reward-decisions
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/pay-and-reward-decisions]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources, hiring and pay model, Talent retention; Decisions from review, roles and base pay, earning more than base pay, other countries; open question 4)
  - ontologies/management/domain-models/context-map.md (Talent retention to Payroll & benefits; Technical Team and Talent retention)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-084)
---

# Pay and reward decisions

Decides pay and rewards for employees within the published pay rates, including the yearly inflation adjustment.

No pay law is stated here: none that bears on pay decisions is in the RAG. See Open questions.

## Where it sits

Talent retention subdomain, Human Resources domain, Management Team (Management domain map, Talent retention row: "Keeping people: pay and reward decisions within the published pay rates, including the yearly inflation adjustment, informed by engagement signals and by the Technical Team's advancement and transfer outcomes"). A subdomain says where the responsibility lives; it does not act.

The published pay rates themselves are kept in Talent acquisition ([Role and pay frameworks](role-and-pay-frameworks.md)). What is decided here is paid in Payroll & benefits ("Payroll pays what retention decides", Management context map).

## Roles

Candidates from the graph; none is agreed.

- Accountable: Reward and retention specialist (`mgmt:role/reward-and-retention-specialist`).
- Contributing: People and pay framework steward (the published pay rates the decisions stay within); Payroll and benefits administrator (payment of the decided pay and reward).

## How it is done

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: each role has one published rate applied by rule without case approval; the yearly adjustment is a change to the role and pay frameworks, agreed by Management Team consensus. The tool design has no approve or decline operation (open register mgmt-084): the rate is applied by rule and a role reviews after the effect.

## Starts when

In `mgmt:journey/people-strategy-and-workforce-planning`: the Management Team has agreed the people strategy and workforce plan, and they are carried into reward (stage 6). In the other journeys that use it: the yearly adjustment point is reached; the Technical Team reports an advancement or transfer outcome, or an employee moves into a different published role; two teams agree that an employee moves; a retention review decides on actions; a pay period collects pay changes.

## Ends when

A pay and reward decision within the published pay rates is recorded by rule and passed to Payroll & benefits to be paid ("Pay and reward decisions", Management context map, Talent retention to Payroll & benefits).

## Exceptions

Settled by recorded decisions:

- A decision would put an employee's pay outside the published pay rates: it is not made. Base pay stays the published rate for the role ([Published roles and base pay](../policies/published-roles-and-base-pay.md), point 6).
- Earning more than base pay comes through profit sharing, team and corporate. Allocating a team's profit share is the team's own decision and is not a pay and reward decision; Payroll & benefits pays the bonuses teams allocate (Management domain map, Decisions from review, "How can team members earn more than base pay?"; Payroll & benefits row).
- The person works in a high-wage area of the US: whether adjustment bands exist is to be decided later; meanwhile one rate applies everywhere in the US (Management domain map, open question 4; third open register, P-41). The published rate stays the South Carolina benchmark; the pay benchmark never says where a person works.
- Each role has one published rate, applied by rule with no case approval (steward survey Human Resources 11). A pay decision for an employee applies the rate of the role held.
- The yearly adjustment changes the frameworks in Talent acquisition ([Role and pay frameworks](role-and-pay-frameworks.md)) and is agreed by Management Team consensus once costed; it is not decided here (steward survey Human Resources 11).
- Pay moves when a loaded rate takes effect, after the HR/payroll system change is tested (steward survey Human Resources 11; [HR/payroll system configuration](hr-payroll-system-configuration.md)).
- After an agreed move between teams, pay changes only if the role does (steward survey Human Resources 10).

Not settled; each is an open question:

- No inflation measure or adjustment point is decided for the yearly adjustment (Role and pay frameworks).
- The published role the employee holds, or moves into, has no published rate.
- (Closed, open register mgmt-084: there is no approver and no decline; the approve and decline operations are removed.)

## Rules it depends on

- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): points 3 to 6 (the benchmark, other countries and regions, the yearly adjustment, base pay stays the published rate).
- "Payroll pays what retention decides" (Management context map, Talent retention to Payroll & benefits). Recorded; no catalog rule.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry. A pay and reward decision about an employee is personal data and passes only between Human Resources subdomains.
- [Employment and payroll records an employer must keep](../policies/employment-and-payroll-records-kept.md) (external constraint, draft; US federal and Canada federal only): bears on the record of what an employee is paid, which Payroll & benefits keeps; this capability keeps no record of its own that the entry names.

## Used by

- `mgmt:journey/people-strategy-and-workforce-planning`, stage 6, "Carrying of the plan into frameworks, reward, benefits and separation measures".
- `mgmt:journey/yearly-pay-rate-adjustment`, stage 3, "Agreement of the adjusted rates".
- `mgmt:journey/pay-change-after-advancement`, stage 2, "Pay and reward decision within the published rates".
- `mgmt:journey/employee-transfer-between-teams`, stage 2, "Update of role, pay and agreement".
- `mgmt:journey/payroll-run`, stage 2, "Collection of pay changes, bonuses and corrections".
- `mgmt:journey/engagement-and-retention-review`, stage 5, "Decision on retention actions".
- `tech:journey/member-advancement`, stage 4, "Pay and reward decision".

This entry was written for the first journey; the others are listed from the graphs and not covered in detail.

## Specification

[`../specifications/pay-and-reward-decisions.feature`](../specifications/pay-and-reward-decisions.feature)

## Contract

[`../contracts/pay-and-reward-decisions.md`](../contracts/pay-and-reward-decisions.md) (draft)

## Open questions

1. Partly closed (steward survey Human Resources 11; open register mgmt-084): each role has one published rate, applied by rule without case approval, and the graph's mode is deterministic. What "reward" covers besides base pay is still not recorded.
2. Which inflation measure the yearly adjustment uses, for which reference market, and when it is applied (policy open question; gap in `mgmt:journey/yearly-pay-rate-adjustment`, stage 1).
3. **Closed** (steward survey Human Resources 11): the yearly adjustment changes the frameworks in Talent acquisition and is agreed by Management Team consensus once costed. The domain map's Talent retention row ("including the yearly inflation adjustment") now states an old position.
4. How the adjustment reaches each team's budget and P&L (gap in `mgmt:journey/yearly-pay-rate-adjustment`, stage 2). Needs agreement from `mgmt-finance-investor-relations`, `bss-financial-advisory` and `pt-finance` before anything is proposed.
5. How engagement signals inform a decision that stays within published rates (the domain map says "informed by engagement signals"), and how individual data stays inside the domain when they do (gap in `mgmt:journey/engagement-and-retention-review`, stage 1).
6. From what date a decision takes effect, and whether an employment agreement must be updated before payroll pays it (`mgmt:journey/pay-change-after-advancement` puts the update of the agreement after the decision).
7. How the people strategy is carried into pay and reward decisions (journey stage 6): no source says what the strategy can change in decisions that stay within published rates.
8. Outside evidence is missing: US federal and state rules on pay equity, pay transparency and notice of a change in pay, and where Canada differs, are not in the RAG; the US states where people work are not listed. Nothing here states them.
9. No state model is written: the states of a pay and reward decision (proposed, approved, declined, paid) are *Proposed* only in the contract's wording.
