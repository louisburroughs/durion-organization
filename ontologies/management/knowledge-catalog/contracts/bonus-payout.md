---
id: mgmt:catalog/contract/bonus-payout
status: accepted
steward: mgmt:role/payroll-and-benefits-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/bonus-payout
graph_nodes: [mgmt:capability/bonus-payout]
sources:
  - mgmt:catalog/capability/bonus-payout
  - mgmt:catalog/specification/bonus-payout
  - mgmt:catalog/capability/payroll-processing
  - mgmt:catalog/capability/payroll-tax-withholding
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - mgmt:catalog/policy/tax-withholding-on-a-bonus
  - mgmt:catalog/policy/employment-and-payroll-records-kept
  - mgmt:catalog/policy/bonus-and-the-regular-rate-of-pay
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-049, P-47, P-59)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 4)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-044, mgmt4-046, P-08)
---

# Bonus payout: capability contract

Promises every team that the bonuses it has allocated from its profit participation and passed to Payroll & benefits are paid through payroll as allocated, by one route and on the same terms for every team, as each allocation arrives, without the payout deciding or approving the allocation (steward survey Human Resources 13). It was written for a Product Team's allocations (`pt:journey/bonus-structure-and-payout`, stage 4); the Business Support, Technical and Management Teams' allocations reach it on their own context-map rows (open question 7). Tax rules govern the payout ([Tax withholding on a bonus](../policies/tax-withholding-on-a-bonus.md), external constraint, draft).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's bonus allocations | Which person is allocated which bonus, from which team's profit participation; sent from the per-member allocations Profit participation allocation keeps in its own record, or "nothing allocated" when the team allocates nothing; a correction sent before payment replaces the allocation (Product Team Finance 4) | Profit participation allocation (Product Team); the Profit participation steward. Held in Payroll & benefits once received | yes | always |
| That each person named is a member of the allocating team | A fact about the person (Product Team Finance 3). Open: the source is not named | Open | yes | always |
| That the allocations are the team's recorded consensus decision, or the Management Team's binding decision recorded by the team's Consensus facilitator after the team and facilitation both failed (K-03, K-06) | A fact about the team's decision, stating its basis: "team consensus" or "Management Team decision, K-03, K-06" (fourth open register, tech4-044, settled by consent) | The team's decision record (Consensus decisions & escalation, each team), where the team's Consensus facilitator also records the Management Team's decision | no | always (steward survey Human Resources 13) |
| That each person named is on payroll | A fact about the employee (payroll status) | Payroll processing (Payroll & benefits) | yes | always |
| The total the allocations are checked against | The team's bonus portion (Product Team Finance 3). Open: from where it reaches Payroll & benefits (entry, open question 5) | Open: no context-map row carries it to Payroll & benefits | no | always (steward survey Human Resources 13) |
| For the Management Team's own allocation: the board-approved profit rules | The rules the board has approved | Governance (the board) | no | when the allocation is the Management Team's (steward survey Human Resources 13) |
| *Proposed.* That withholding is set up for each person | A fact about the employee's payroll set-up | Payroll tax withholding (Payroll & benefits) | yes | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The bonuses to be paid | Bonus amounts per person and the allocating team; the data stays in Payroll & benefits | Payroll processing (Payroll & benefits) | yes |
| A failing item, with its reasons | Only the allocation that fails a fact check, and why; nothing else is returned (Product Team Finance 3) | The allocating team's Profit participation allocation. No context-map row carries it back | yes |
| *Proposed.* That the team's bonuses have been paid | A fact about the team's allocations as a whole | Open: the journey's outcome is that they are paid, and no context-map row carries anything back to the team (entry, open question 6) | no |
| The cost of the bonuses, by team | Payroll cost per team (context map: "Payroll costs") | Accounting & financial reporting, with the pay run's payroll costs | no |

## Preconditions

1. A team has passed bonus allocations from its profit participation to Payroll & benefits, and the allocation is the team's recorded consensus decision, or the Management Team's binding decision recorded by the team's Consensus facilitator after the team and facilitation both failed (K-03, K-06). The allocation states which basis it rests on. Nothing is paid while neither that decision nor the team's consensus exists (Management context map, Product Teams to Payroll & benefits; "The bonuses a team allocates are paid through payroll"; "Nothing is paid while the team's consensus fails"; steward survey Human Resources 13; fourth open register, tech4-044 and C52, settled by consent; this applies to every team's allocation).
2. Each person the allocations name is on payroll (`mgmt:capability/payroll-processing`, guarantee 1; same scenario). The bonus is paid through payroll, so no other route exists.
3. Each allocation states the person, the amount and the allocating team (same scenario; "The cost of a team's bonuses can be recorded in that team's books").
4. For the Management Team's own allocation: the board has approved the profit rules it is made under ("The Management Team's allocation is paid only under board-approved profit rules"; steward survey Human Resources 13).

## Guarantees

1. Each allocated bonus is paid through payroll to the person it names, in the amount allocated before withholding, whether the allocation rests on the team's recorded consensus decision or on the Management Team's binding decision recorded by the team's Consensus facilitator after the team and facilitation both failed (K-03, K-06); withholding follows payroll tax withholding ("The bonuses a team allocates are paid through payroll"; fourth open register, tech4-044 and C52).
2. The payout sets and changes no allocation and no bonus structure, and is not an approval of the team's decision; the allocation stays the team's own ("Paying a bonus does not decide or approve the team's allocation").
3. A bonus changes no base pay: base pay stays the published rate for the role ("A bonus leaves base pay unchanged").
4. The payout states which team allocated the bonuses, so that their cost can be recorded in that team's books ("The cost of a team's bonuses can be recorded in that team's books").
5. Every team's allocation is paid by the same route and on the same terms, as each allocation arrives ("Every team's allocation is paid by one route"; steward survey Human Resources 13).
6. Before money moves, payroll checks only facts: that the decision is recorded, that each person named is a member of the team during the allocation period, on the payroll record; a leaver is paid pro rata (P-58, K-15); and that the total is within the team's bonus portion. A leaver is paid pro rata, not in full and not refused for having left (The Board, K-15, 10 December 2026: P-58 governs, and this guarantee changes to match). The leaver's part is counted in calendar days: the allocated bonus × (days the person was both employed and a member of the team in the period) ÷ (days in the period). The count starts on the later of the period's first day and the day the person joined the team, and ends on the earlier of the period's last day and the person's last day of employment or of membership. Paid leave counts as days employed. The part is paid in the normal pay run, with withholding; the unpaid rest stays in the team's share (fourth open register, P-08, mgmt4-068, The Board, 11 December 2026; US state final-pay law and Canadian provincial rules not checked, mgmt4-077). It weighs nothing else in the team's decision, does not test the allocation against the corporate bonus rules Governance sets, and no role approves the team's choice ("Payroll checks the recorded decision, payroll status and total"; steward survey Human Resources 13; Product Team Finance 3).
7. An allocation that fails a check is returned to the team as a failing item, with its reasons; the allocations that pass are paid. For a person, the check is that the person is a member of the team during the allocation period, on the payroll record; a leaver is paid pro rata and is not a failing item for having left (P-58, K-15) ("Only a failing item is returned, with reasons"; Product Team Finance 3).
8. "Nothing allocated" is accepted as the team's allocation: nothing is paid and the share is held. A correction sent before payment replaces the allocation it corrects; whether it returns to the team's consensus is the team's own matter (Product Team Finance 4).
9. An allocation already taken into a pay run is never edited. A revision is a new record that names the allocation it corrects, agreed by the team's consensus in Profit participation allocation; an increase is paid in the next pay run; a decrease is recorded as "difference not recovered". A bonus already paid is never recovered from the person until the recovery rule is set on the evidence (third open register, pt3-049, settled by consent; P-47, mgmt3-088, The Board, 10 December 2026: decide later, once state wage-deduction law and Canadian provincial rules are known). A revision is written by the existing record operation (`record-bonus-allocations`), with no operation and no error code of its own (fourth open register, mgmt4-046, settled by consent).
10. Payroll treats every corporate bonus as nondiscretionary pay and includes it in the overtime rate of hourly (non-exempt) employees, unless the plan is later shown to be a bona fide profit-sharing plan (third open register, P-59, pt3-063, The Board, 10 December 2026; US federal rule, see the RAG research note on bonus pay and withholding). Canadian provincial overtime law is not checked, and no US state law is checked (the states are not known; E-01 parked).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No bonus allocations have been received from the team | `mgmt.not-found.bonus-allocation-not-received` | Nothing is paid | The team passes its allocations on |
| *Proposed.* An allocation does not state the person, the amount or the allocating team | `mgmt.not-ready.bonus-allocation-facts-missing` | That allocation is not paid and is returned as a failing item with its reasons; the team's other allocations are paid (guarantee 7) | The team supplies the missing fact |
| A person an allocation names is not on payroll | `mgmt.not-found.allocated-person-not-on-payroll` | That bonus is not paid and is returned as a failing item with its reasons; the others are paid (guarantee 7). A leaver is not refused for having left: the bonus is paid pro rata (P-58, K-15), counted in calendar days as guarantee 6 says (P-08) | The team decides what to do with the item |
| A person an allocation names is not a member of the team during the allocation period, on the payroll record, or the allocations add up to more than the team's bonus portion | Code to be added (see the knock-on notes: a failing item) | The failing item is not paid and is returned with its reasons (guarantee 7); for a total over the portion, nothing is paid on that allocation. A leaver is paid pro rata (P-58, K-15) | The team corrects the allocation and sends it again |
| The team withdraws or corrects an allocation after passing it on | `mgmt.withdrawn.bonus-allocation-withdrawn` | Before payment, the correction replaces the allocation (guarantee 8). After an allocation is taken into a pay run it is not edited: a revision is a new record naming the one it corrects (guarantee 9) | Sends the correction before payment, or a revision agreed by the team's consensus after it |
| The rules for withholding are not published for the place where a person works | `mgmt.not-ready.payroll-rules-not-published-for-work-location` | See the [payroll tax withholding contract](payroll-tax-withholding.md) | See that contract |

## Rules enforced

- `mgmt:catalog/policy/published-roles-and-base-pay` (point 6): guarantee 3.
- "Paying the bonuses teams allocate from their profit participation" (Management domain map, Payroll & benefits; no catalog rule): precondition 1, guarantees 1 and 2.
- "Never routine approval gates" for interfaces to Product Teams (`CLAUDE.md`, context-map design rules; no catalog rule): guarantee 2.
- "Payroll is recorded in each team's books" (Management context map; no catalog rule): guarantee 4.
- "Pay must be lawful" (Management context map; no catalog rule): the withholding part of guarantee 1, through the payroll tax withholding contract.
- `mgmt:catalog/policy/tax-withholding-on-a-bonus` (external constraint, US federal and Canada federal only): the withholding part of guarantee 1.
- `mgmt:catalog/policy/employment-and-payroll-records-kept`: external constraint (US federal and Canada federal only) on pay records; no guarantee states it yet.
- A bonus and the regular rate of pay for overtime (`mgmt:catalog/policy/bonus-and-the-regular-rate-of-pay`; external constraint, US federal only, with Durion's choice of P-59): guarantee 10.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Bonus payout | requires | Consensus decision-making (`pt:capability/consensus-decision-making`) | The allocations paid are those the team agreed by consensus at stage 3 (precondition 1) |
| Bonus payout | requires | Payroll processing (`mgmt:capability/payroll-processing`) | Each person named is on payroll (precondition 2; payroll processing, guarantee 1) |
| Team decision record (`pt:capability/team-decision-record`) | precedes | Bonus payout | Stage 3 before stage 4; no source makes the record a precondition of the payout |
| Bonus structure design (`pt:capability/bonus-structure-design`) | triggers | Bonus payout | Sending the allocations starts the payout (Product Team steward survey Finance 4; the graph's edge and `pt:catalog/contract/bonus-structure-design` guarantee 7); the payout does not test the structure (guarantee 2) |
| Bonus payout | parallel_with | Payroll tax withholding (`mgmt:capability/payroll-tax-withholding`) | Both are in stage 4; no source orders them |

## Links

- Capability entry: [`../capabilities/bonus-payout.md`](../capabilities/bonus-payout.md)
- Specification: [`../specifications/bonus-payout.feature`](../specifications/bonus-payout.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md), [`../policies/tax-withholding-on-a-bonus.md`](../policies/tax-withholding-on-a-bonus.md), [`../policies/employment-and-payroll-records-kept.md`](../policies/employment-and-payroll-records-kept.md), [`../policies/bonus-and-the-regular-rate-of-pay.md`](../policies/bonus-and-the-regular-rate-of-pay.md)
- Decisions: steward survey Human Resources 13 (Management), Finance 3 and 4 (Product Team); third open register pt3-049, P-47, P-59; fourth open register tech4-044, mgmt4-046, P-08; fifth open register mgmt5-072; confirmations K-03, K-06, K-15. Management domain map, Decisions from review, "How can team members earn more than base pay?", "Do Product Team members share in corporate profits?", "Who owns the profit participation rules?"
- Cross-domain contracts it relies on: [`profit-participation-allocation-to-payroll-benefits-bonus-allocations`](../../../product-team/knowledge-catalog/contracts/profit-participation-allocation-to-payroll-benefits-bonus-allocations.md) (Product Team owns what is exposed) and [`team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations`](../../../technical/knowledge-catalog/contracts/team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations.md) (Technical Team). The row "Payroll costs" (Payroll & benefits to Accounting & financial reporting) has none either.

## Open questions

1. What is checked, and what follows a failed check, are settled (guarantees 6 and 7; steward survey Human Resources 13; Product Team Finance 3). `mgmt.undecided.bonus-allocation-checks-not-defined` is no longer used here. No code covers an allocation whose decision is not recorded, a Management Team allocation without board-approved rules (preconditions 1 and 4), or a failing item; they are listed in the knock-on notes.
2. Settled (guarantee 6; Product Team Finance 3): Governance sets the corporate bonus rules and the payout does not test an allocation against them. `mgmt.undecided.bonus-corporate-rules-not-defined` and `mgmt.undecided.bonus-allocation-exceeds-bonus-portion` are no longer used here.
3. How the allocations reach Payroll & benefits and which Product Team capability hands them over (entry, open question 3); the first input rests on the context-map row alone.
4. The pay cycle a bonus is paid in, and where the approval before money moves sits (entry, open question 4).
5. Who receives "that the team's bonuses have been paid" (Outputs).
6. The amount "before withholding" in guarantee 1 assumes withholding applies to a bonus as the Management journey's outcome says ("with tax withheld"); the law is not in the RAG (entry, open question 7).
7. The Business Support, Technical and Management Teams' rows carrying bonus allocations to Payroll & benefits are drawn (Management context map: Team budget & profit-share allocation to Payroll & benefits; Business Support Team and Technical Team to Payroll & benefits), but no cross-domain contract or event carries the Business Support and Management Teams' yet (third open register, tech3-040 and conflict A10). *Closed for the Technical Team* (fifth open register, mgmt5-072): its contract `tech:catalog/contract/team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations` is written, and Bonus payout consumes `tech:event/profit-share-allocation/bonus-allocations-agreed`.
8. Whether a bonus already paid may ever be recovered stays open until state wage-deduction law and Canadian provincial rules are known (P-47; evidence item mgmt3-118, E-05 A: research note to be added after a licence check). Until then, guarantee 9 applies.
