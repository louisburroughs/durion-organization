---
id: mgmt:catalog/contract/bonus-payout
status: draft
steward: TBD
version: 0.1.0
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
---

# Bonus payout: capability contract

Promises a Product Team that the bonuses it has allocated from its profit participation and passed to Payroll & benefits are paid through payroll as allocated, without the payout deciding or approving the allocation. It covers a Product Team's allocations only (`pt:journey/bonus-structure-and-payout`, stage 4). It states no law: none on bonuses is in the RAG.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's bonus allocations | Which person is allocated which bonus, from which team's profit participation | Profit participation allocation (Product Team); the Profit participation steward. Held in Payroll & benefits once received | yes | always |
| That the allocations are the team's consensus decision | A fact about the team's decision | Consensus decisions & escalation (Product Team) | no | Open: the journey has the agreement at stage 3; whether the payout must be shown it is not recorded |
| That each person named is on payroll | A fact about the employee | Payroll processing (Payroll & benefits) | yes | always |
| That each person named is a current employee and a member of the allocating team | Facts from the employment record | Employee record keeping (Employment & separation) | yes | Open: what is checked before paying is not decided (entry, open question 1) |
| The bonus portion of the team's profit participation | An amount for the team | Open: no context-map row carries it to Payroll & benefits (entry, open question 5) | no | Open |
| That withholding is set up for each person | A fact about the employee's payroll set-up | Payroll tax withholding (Payroll & benefits) | yes | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The bonuses to be paid | Bonus amounts per person and the allocating team; the data stays in Payroll & benefits | Payroll processing (Payroll & benefits) | yes |
| That the team's bonuses have been paid | A fact about the team's allocations as a whole | Open: the journey's outcome is that they are paid, and no context-map row carries anything back to the team (entry, open question 6) | no |
| The cost of the bonuses, by team | Payroll cost per team (context map: "Payroll costs") | Accounting & financial reporting, with the pay run's payroll costs | no |

## Preconditions

1. A Product Team has passed bonus allocations from its profit participation to Payroll & benefits (Management context map, Product Teams to Payroll & benefits; "The bonuses a team allocates are paid through payroll").
2. Each person the allocations name is on payroll (`mgmt:capability/payroll-processing`, guarantee 1; same scenario). The bonus is paid through payroll, so no other route exists.
3. Each allocation states the person, the amount and the allocating team (same scenario; "The cost of a team's bonuses can be recorded in that team's books").

## Guarantees

1. Each allocated bonus is paid through payroll to the person it names, in the amount the team allocated before withholding; withholding follows payroll tax withholding ("The bonuses a team allocates are paid through payroll").
2. The payout sets and changes no allocation and no bonus structure, and is not an approval of the team's decision; the allocation stays the team's own ("Paying a bonus does not decide or approve the team's allocation").
3. A bonus changes no base pay: base pay stays the published rate for the role ("A bonus leaves base pay unchanged").
4. The payout states which team allocated the bonuses, so that their cost can be recorded in that team's books ("The cost of a team's bonuses can be recorded in that team's books").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No bonus allocations have been received from the team | `mgmt.not-found.bonus-allocation-not-received` | Nothing is paid | The team passes its allocations on |
| An allocation does not state the person, the amount or the allocating team | `mgmt.not-ready.bonus-allocation-facts-missing` | That allocation is not paid. Open: whether the team's other allocations are paid meanwhile | The team supplies the missing fact |
| A person an allocation names is not on payroll | `mgmt.not-found.allocated-person-not-on-payroll` | That bonus is not paid. Open: whether the others are, and what applies to a person who has left | Returns the matter to the team; Open |
| A check before paying would be needed and none is defined (current employee, member of the allocating team) | `mgmt.undecided.bonus-allocation-checks-not-defined` | Open (entry, open question 1) | Stops and raises the open question |
| The allocations add up to more than the bonus portion of the team's profit participation | `mgmt.undecided.bonus-allocation-exceeds-bonus-portion` | Open: no source says whether Payroll & benefits knows the portion or what follows | Stops and raises the open question |
| An allocation is questioned against the corporate rules a bonus structure must fit | `mgmt.undecided.bonus-corporate-rules-not-defined` | Guarantee 2 holds: the payout changes nothing in the allocation | Stops and raises the open question |
| The team withdraws or changes an allocation after passing it on | `mgmt.withdrawn.bonus-allocation-withdrawn` | Open: nothing is recorded for an allocation already taken into a pay run | Open |
| The rules for withholding are not published for the place where a person works | `mgmt.not-ready.payroll-rules-not-published-for-work-location` | See the [payroll tax withholding contract](payroll-tax-withholding.md) | See that contract |

## Rules enforced

- `mgmt:catalog/policy/published-roles-and-base-pay` (point 6): guarantee 3.
- "Paying the bonuses teams allocate from their profit participation" (Management domain map, Payroll & benefits; no catalog rule): precondition 1, guarantees 1 and 2.
- "Never routine approval gates" for interfaces to Product Teams (`CLAUDE.md`, context-map design rules; no catalog rule): guarantee 2.
- "Payroll is recorded in each team's books" (Management context map; no catalog rule): guarantee 4.
- "Pay must be lawful" (Management context map; no catalog rule): the withholding part of guarantee 1, through the payroll tax withholding contract.
- `mgmt:catalog/policy/employment-and-payroll-records-kept`: external constraint (US federal and Canada federal only) on pay records; no guarantee states it yet.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Bonus payout | requires | Consensus decision-making (`pt:capability/consensus-decision-making`) | The allocations paid are those the team agreed by consensus at stage 3 (precondition 1) |
| Bonus payout | requires | Payroll processing (`mgmt:capability/payroll-processing`) | Each person named is on payroll (precondition 2; payroll processing, guarantee 1) |
| Team decision record (`pt:capability/team-decision-record`) | precedes | Bonus payout | Stage 3 before stage 4; no source makes the record a precondition of the payout |
| Bonus structure design (`pt:capability/bonus-structure-design`) | precedes | Bonus payout | Stage 2 before stage 4; the payout does not test the structure (guarantee 2) |
| Bonus payout | parallel_with | Payroll tax withholding (`mgmt:capability/payroll-tax-withholding`) | Both are in stage 4; no source orders them |

## Links

- Capability entry: [`../capabilities/bonus-payout.md`](../capabilities/bonus-payout.md)
- Specification: [`../specifications/bonus-payout.feature`](../specifications/bonus-payout.feature)
- Rules: [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review, "How can team members earn more than base pay?", "Do Product Team members share in corporate profits?", "Who owns the profit participation rules?"
- Cross-domain contracts it relies on: none exists. The row "Bonus allocations from the team's profit participation" (Product Teams to Payroll & benefits; in the Product Team map, Profit participation allocation, "bonus allocations", out to the Management Team) has no cross-domain contract; the Product Team owns what is exposed. The row "Payroll costs" (Payroll & benefits to Accounting & financial reporting) has none either.

## Open questions

1. What is checked before paying and what follows a failed check (entry, open question 1). Until decided, preconditions 2 and 3 are the only tests, and neither weighs the team's decision.
2. Whether the payout tests an allocation against corporate bonus rules, which are not defined (entry, open question 2).
3. How the allocations reach Payroll & benefits and which Product Team capability hands them over (entry, open question 3); the first input rests on the context-map row alone.
4. The pay cycle a bonus is paid in, and where the approval before money moves sits (entry, open question 4).
5. Who receives "that the team's bonuses have been paid" (Outputs).
6. The amount "before withholding" in guarantee 1 assumes withholding applies to a bonus as the Management journey's outcome says ("with tax withheld"); the law is not in the RAG (entry, open question 7).
