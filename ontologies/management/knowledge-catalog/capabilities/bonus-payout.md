---
id: mgmt:catalog/capability/bonus-payout
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/bonus-payout]
sources:
  - ontologies/management/domain-models/domain-map.md (Human Resources; Payroll & benefits; Decisions from review, earning more than base pay, profit sharing)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md (Profit participation allocation; what a Product Team may decide)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 4)
---

# Bonus payout

Pays the bonuses teams allocate from their profit participation. This entry covers only what the journey *Setting the bonus structure and sending bonuses for payout* (`pt:journey/bonus-structure-and-payout`) needs: paying, through payroll, the bonus allocations a Product Team has agreed and passed on. The same route and terms cover the Business Support, Technical and Management Teams' allocations (steward survey Human Resources 13).

## Where it sits

Payroll & benefits subdomain, Human Resources domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The Management domain map gives Payroll & benefits "paying the bonuses teams allocate from their profit participation".

## Roles

- Accountable: Payroll and benefits administrator (`mgmt:role/payroll-and-benefits-administrator`).
- Contributing: none in the graph. The journey's stage 4 also names the Product Team's Profit participation steward (`pt:role/profit-participation-steward`), who submits the allocations.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: the teams decide the allocation; paying it through payroll is a rule-based step.

## Starts when

A Product Team's bonus allocations from its profit participation, agreed by the team's consensus (journey stage 3), reach Payroll & benefits (Management context map: Product Teams to Payroll & benefits, "Bonus allocations from the team's profit participation", into the Management Team).

## Ends when

The allocated bonuses are paid through payroll (journey outcome: "Bonus allocations are paid through payroll under a structure that fits corporate rules"). The Management Team's own candidate journey for the same work (`mgmt:journey/profit-share-bonus-payout`) adds "with tax withheld and the cost charged to the team".

## Exceptions

Settled by a recorded decision (steward survey Human Resources 13):

- Every team's allocation (Product, Business Support, Technical and Management Teams) is paid by one route, on the same terms, as each allocation arrives.
- The Management Team's own allocation is paid only under profit rules the board has approved.
- The allocation stays with the team: payout pays it and does not change it.
- Before money moves, payroll checks three things only: that the team's decision is recorded, the payroll status of each person named, and the total.
- Tax rules govern the payout ([Tax withholding on a bonus](../policies/tax-withholding-on-a-bonus.md)).
- Nothing is paid while neither the team's consensus on the allocation nor a binding Management Team decision on it exists. A Management Team decision, taken after the team and Business Support's facilitation both failed and recorded by the team's Consensus facilitator, reaches the payout by the same route and states its basis (fourth open register, tech4-044 and C52; K-03, K-06).
- A person who has left is paid pro rata (The Board, K-15, 10 December 2026), counted in calendar days in the team: allocated bonus × (days both employed and a member of the team in the period) ÷ (days in the period); paid leave counts; paid in the normal run with withholding; the unpaid rest stays in the team's share (P-08, The Board, 11 December 2026; contract guarantee 6).
- A revision of an allocation already in a pay run is written by the existing record operation; it has no operation of its own (mgmt4-046).

Not settled; each is an open question:

- What happens when a check fails (a person not on payroll; a total above the bonus portion), beyond the failing item being returned with its reasons.
- An allocation does not state a fact the payout needs.

## Rules it depends on

- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft), point 6: base pay stays the published rate for the role; team members add to their earnings through profit sharing, team and corporate.
- "Product Team members share in their own product's profits only" (Management domain map, Decisions from review, "Do Product Team members share in corporate profits?"). Recorded; no catalog entry.
- A Product Team may "allocate its profit participation to marketing, bonuses and R&D; decide its bonus structure within corporate rules" (Product Team domain map; operating model, evidence only). No catalog entry; the corporate rules are not defined.
- "Interfaces to Product Teams are services or published constraints with help to meet them, never routine approval gates" (`CLAUDE.md`, context-map design rules). The payout is not an approval of the team's allocation.
- "Pay must be lawful" (Management context map, Compliance to Payroll & benefits: payroll tax and employment rules). No catalog entry; the rules themselves are not in the RAG, and the RAG covers a bonus at US federal and Canada federal level only (policies below).
- "Payroll is recorded in each team's books" (Management context map, Payroll & benefits to Accounting & financial reporting). No catalog entry.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded; no catalog entry.
- [Employment and payroll records an employer must keep](../policies/employment-and-payroll-records-kept.md) (external constraint, draft; US federal and Canada federal only): the pay and payment records kept. Whether and how it reaches a bonus payment is not stated in the note behind it; see Open questions.
- [Tax withholding on a bonus](../policies/tax-withholding-on-a-bonus.md) (`mgmt:catalog/policy/tax-withholding-on-a-bonus`; external constraint, draft; US federal and Canada federal only, no state or provincial law): a bonus is supplemental wages with withholding rules of its own. The Canadian income tax method is not verified. Added on 5 December 2026; the rest of this entry was written before it and has not been brought into line.
- [A bonus and the regular rate of pay for overtime](../policies/bonus-and-the-regular-rate-of-pay.md) (`mgmt:catalog/policy/bonus-and-the-regular-rate-of-pay`; external constraint, draft; US federal only): a bonus can change what is owed for overtime hours already worked. Whether it applies is not known: which roles are overtime-exempt is not recorded, and whether a team's bonus from its profit participation is excluded as a bona fide profit-sharing plan was not read. Added on 5 December 2026.

## Used by

- `pt:journey/bonus-structure-and-payout`, stage 4, "Submission of bonus allocations for payout".
- Also, per the graphs (not covered by this entry): `mgmt:journey/profit-share-bonus-payout` (stages 3 and 4), `mgmt:journey/payroll-run` (stage 2), `mgmt:journey/mgmt-profit-share-allocation` (stage 4), `bss:journey/profit-share-allocation` (stage 5), `tech:journey/profit-share-allocation-cycle` (stage 4). The generated journey maps hold the full list.

## Specification

[`../specifications/bonus-payout.feature`](../specifications/bonus-payout.feature)

## Contract

[`../contracts/bonus-payout.md`](../contracts/bonus-payout.md) (draft)

## Open questions

1. **Closed** (steward survey Human Resources 13; Product Team Finance 3): payroll checks facts only (recorded decision, current employee, member of the team, total within the bonus portion) and returns only a failing item, with reasons; no role approves the team's choice. No error code yet names a failing item.
2. **Closed** (Product Team Finance 3): Governance sets the corporate bonus rules, and the payout does not test an allocation against them.
3. **Closed** (Product Team Finance 4): Profit participation allocation hands the allocations over from its own record; "nothing allocated" is reported and the share held; a correction before payment replaces the allocation. The context-map row still has no cross-domain contract.
4. Whether bonuses are paid in the ordinary pay run or separately, in which pay cycle, and where the approval before money moves sits (payroll processing's secondary mode puts it with the pay run, which no entry covers yet).
5. Whether the payout needs the bonus portion of the team's profit participation as an input, and from where: Business Support calculates the profit participation under rules Accounting & financial reporting owns; no context-map row carries the figure to Payroll & benefits.
6. Whether the team is told that the bonuses have been paid. The context-map row runs one way, into the Management Team.
7. Withholding and the overtime rate have US federal (and, for withholding, Canada federal) sources in the policies above; state and provincial law is unsourced, and so is when an allocated bonus must be paid, including to a person who has left (US federal and the states where people work, which are not listed; then Canada). Nothing here states it.
8. How "personal data stays inside this domain" fits a bonus allocation, which names people and amounts and is decided in the team before it reaches Human Resources.
9. How the cost reaches the team's books: the context map carries payroll costs to Accounting & financial reporting; the Management journey's last stage also names a Payables role.
10. Partly closed (steward survey Human Resources 13): every team's allocation goes by one route; the Management Team's only under board-approved profit rules. The rows carrying the Business Support, Technical and Management Teams' allocations to Payroll & benefits are drawn; no cross-domain contract or event yet (third open register, conflict A10, tech3-040).
11. **Closed** (third open register, pt3-049; P-47 and P-59, The Board, 10 December 2026): an allocation already in a pay run is never edited; a revision is a new record naming the one it corrects, agreed by the team's consensus; an increase is paid in the next run; a decrease is recorded as "difference not recovered", and a paid bonus is never recovered until state wage-deduction law and Canadian provincial rules are known (contract guarantee 9). Every corporate bonus is treated as nondiscretionary and counts toward the overtime rate of hourly staff unless the plan is shown to be a bona fide profit-sharing plan (contract guarantee 10). This narrows open question 7 for those two points; the rest of it stands.
12. **Closed** (fourth open register, P-08, The Board, 11 December 2026): how a leaver's pro rata part is counted (calendar days in the team; contract guarantee 6). US state final-pay and wage-payment law, US federal leave rules on bonuses and Canadian provincial rules are not checked (evidence row mgmt4-077, parked under E-02).
