---
id: mgmt:catalog/contract/pay-and-reward-decisions
status: accepted
steward: mgmt:role/reward-and-retention-specialist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/pay-and-reward-decisions
graph_nodes: [mgmt:capability/pay-and-reward-decisions]
sources:
  - mgmt:catalog/capability/pay-and-reward-decisions
  - mgmt:catalog/specification/pay-and-reward-decisions
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/contract/role-and-pay-frameworks
  - mgmt:catalog/contract/payroll-processing
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 11)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-084)
---

# Pay and reward decisions: capability contract

Promises Payroll & benefits that every pay and reward decision it is asked to pay applies, by rule, the one published rate of the role the employee holds, with no case approval (steward survey Human Resources 11), and promises every team that a pay and reward decision never allocates its profit share. It states no law: none that bears on pay decisions is in the RAG.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The employee the decision is about, and the published role the employee holds or moves into | The employee's identity; which published role | Employee record keeping (Employment & separation); held there. *Proposed:* Open: whether the record holds the role (record entry, open question 1) | yes | always |
| The published pay rate for that role | Published pay rate | Role and pay frameworks (Talent acquisition) | no | always |
| The yearly inflation adjustment of the published rates | That the published rates are adjusted for the year, as changed frameworks agreed by Management Team consensus once costed (steward survey Human Resources 11). The planned adjustment is costed in Business Support's Pricing, budgeting & expense advisory, not in cost allocation (Financial Advisory 1). *Proposed:* Open: the measure, the reference market and the adjustment point (entry, open question 2) | Role and pay frameworks (Talent acquisition) | no | when the decision applies the yearly adjustment |
| That the loaded rate has taken effect | That the HR/payroll system change carrying the rate was tested and the rate has taken effect | HR/payroll system configuration (Payroll & benefits) | no | when the decision applies a changed rate |
| An advancement or transfer outcome | That an employee has advanced or transferred, and into which published role | Advancement outcome intake (Talent retention), from the Technical Team's Advancement & transfer pathways | yes | when the decision follows an advancement or transfer |
| *Proposed.* Engagement signals | Signals in aggregate. Open: how they inform a decision within published rates (entry, open question 5) | Organizational well-being | no | Open |
| *Proposed.* The agreed people strategy | The strategy as the Management Team agreed it | People strategy (Talent acquisition) | no | Open: what it can change in a decision (entry, open question 7) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The pay and reward decision, applying the published rate of the role held | Pay and reward decision (Management glossary), within the published pay rates | Payroll & benefits (payroll processing), to be paid | yes |

## Preconditions

1. The employee holds, or moves into, a published role that has a published pay rate (`mgmt:capability/role-and-pay-frameworks`; "A pay and reward decision stays within the published pay rates").
2. For a decision that applies the yearly adjustment: the frameworks in Talent acquisition have been changed for the year, agreed by Management Team consensus once costed ("The yearly inflation adjustment is applied to an employee's pay"; steward survey Human Resources 11).
3. For a decision that applies a changed rate to be paid: the rate has been loaded and has taken effect, after the system change was tested ("Pay moves when the loaded rate takes effect"; steward survey Human Resources 11). No case approval is needed.

## Guarantees

1. The employee's base pay under the decision is the published rate for the published role the employee holds, and no decision puts an employee's pay outside the published pay rates ("A pay and reward decision stays within the published pay rates").
2. An employee who moves into a different published role is paid the published rate for the new role ("An employee who moves into a different published role is paid that role's published rate").
3. Where the published rates have been adjusted for inflation for the year, each employee's base pay is the adjusted published rate for the employee's role ("The yearly inflation adjustment is applied to an employee's pay").
4. A decision that applies the published rate of the role held is passed to Payroll & benefits by rule, with no case approval; *Proposed:* nothing else is passed on ("Payroll pays what is decided in Talent retention"; steward survey Human Resources 11).
5. A pay and reward decision allocates none of a team's profit share; the allocation remains the team's own decision ("Profit sharing is not decided as a pay and reward decision").
6. A pay and reward decision about an employee is personal data and passes only between Human Resources subdomains (entry, Rules it depends on; no scenario).
7. The yearly adjustment of the published rates is not decided here: it is a change to the frameworks in Talent acquisition ("The yearly adjustment is not decided as a pay and reward decision"; steward survey Human Resources 11).
8. After an agreed move between teams, pay changes only if the employee's published role does ("A move that keeps the role changes no pay"; steward survey Human Resources 10).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A proposed decision would put the employee's pay outside the published pay rates | `mgmt.declined.pay-outside-published-rates` | The decision is not made and nothing is passed to Payroll & benefits (guarantees 1 and 4) | Proposes a decision within the published rates. A change to a rate itself is a change to the role and pay frameworks, not a decision here |
| The role the employee holds or moves into is not a published role | `mgmt.not-found.role-not-published` | No rate is decided (guarantee 1) | See the role and pay frameworks contract |
| *Proposed.* No employment record is open for the person | `mgmt.not-found.employee-record-not-opened` | No decision is made | Asks for the record to be opened (employee record keeping) |
| *Proposed.* The yearly adjustment is to be applied and no inflation measure or adjustment point is decided | `mgmt.undecided.inflation-measure-not-defined` | Pay stays at the published rates as they stand | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The person works in a high-wage area of the US | `mgmt.undecided.high-wage-area-adjustment` | The published rate applies (guarantee 1); one rate applies everywhere in the US until the question is decided (third open register, P-41) | Uses the published rate; the question is decided later, once Durion has products and knows its people's states |
| *Proposed.* A decision is asked for something other than the published rate of the role held: a rate between or above published rates, or a reward that is not base pay | `mgmt.undecided.pay-and-reward-discretion` | Nothing is decided beyond the published rate (guarantee 1) | Stops and raises the open question (entry, open question 1) |
| An allocation of a team's profit share is asked for as a pay and reward decision | `mgmt.not-permitted.profit-share-not-a-pay-decision` | Nothing is allocated (guarantee 5) | Takes it to the team's own profit-share allocation; Payroll & benefits pays the bonuses the team allocates |
| A changed rate is to be paid before it has taken effect | `mgmt.not-ready.published-rates-not-available` | The rate in effect is paid (precondition 3) | Waits for the loaded rate to take effect |

## Rules enforced

- `mgmt:catalog/policy/published-roles-and-base-pay` (points 3 to 6): preconditions 1 and 2, guarantees 1 to 3 and 5, and the decline of a decision outside the published rates.
- "Payroll pays what retention decides" (Management context map; no catalog rule): guarantee 4. It mirrors the [payroll processing contract](payroll-processing.md), guarantee 2.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 6.
- Profit sharing is how team members earn more than base pay, and teams allocate it (Management domain map, Decisions from review; no catalog rule in the Management catalog): guarantee 5.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Pay and reward decisions | requires | Role and pay frameworks (`mgmt:capability/role-and-pay-frameworks`) | A decision stays within the published pay rates, which exist only because the frameworks publish them (precondition 1) |
| Consensus decision-making (`mgmt:capability/consensus-decision-making`) | precedes | This capability | The Management Team's agreement (journey stage 5) comes before the carrying into reward (stage 6). Mere order. Listed here because consensus decision-making fills a slot and has no contract of its own |

People strategy `precedes` this capability; the edge is in the [people strategy contract](people-strategy.md).

## Links

- Capability entry: [`../capabilities/pay-and-reward-decisions.md`](../capabilities/pay-and-reward-decisions.md)
- Specification: [`../specifications/pay-and-reward-decisions.feature`](../specifications/pay-and-reward-decisions.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review: "How are roles and base pay set?", "How can team members earn more than base pay?", "Do the South Carolina rates carry over to other countries?"
- Cross-domain contracts it relies on: none. The hand-over to Payroll & benefits stays inside Human Resources (shared model). The advancement and transfer outcomes cross from the Technical Team on the context-map row "Technical Team, Talent retention, Advancement and transfer outcomes"; the Technical Team owns what is exposed, so that contract is not written here, and none exists yet.

## Open questions

1. What a pay and reward decision can decide (entry, open question 1). Guarantee 1 is written for the reading that base pay is the published rate of the role held; if a published rate is a range, guarantees 1 to 3 and the first error change.
2. Settled (guarantee 7; steward survey Human Resources 11): the yearly adjustment is a change to the frameworks in Talent acquisition.
3. Settled (guarantee 4; steward survey Human Resources 11; open register mgmt-084): no case approval. The graph's mode is deterministic. The tool design has one operation, `record-pay-and-reward-decision`, which applies the role's published rate by rule with review after effect only; the approve and decline operations and their approval blocks are removed. The codes `mgmt.declined.pay-and-reward-decision-not-approved` and `mgmt.not-ready.pay-and-reward-decision-not-approved` are retired once nothing cites them (mgmt-099 rule).
4. Who is told of a decision besides Payroll & benefits (the employee; Employment & separation for the agreement and the record), and from what date it takes effect (entry, open question 6).
5. Outside evidence is missing for pay equity, pay transparency and notice of a pay change (US federal and state, then Canada); see the run notes.
