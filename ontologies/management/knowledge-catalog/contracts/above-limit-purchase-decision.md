---
id: mgmt:catalog/contract/above-limit-purchase-decision
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/above-limit-purchase-decision
graph_nodes: [mgmt:capability/above-limit-purchase-decision]
sources:
  - mgmt:catalog/capability/above-limit-purchase-decision
  - mgmt:catalog/specification/above-limit-purchase-decision
  - mgmt:catalog/contract/delegated-limit-setting
  - mgmt:catalog/contract/team-purchase-payment
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-024)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-15)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-029, mgmt3-062, pt3-031, P-31, R-31)
---

# Above-limit purchase decision: capability contract

Promises a team that a purchase above the outside-buying limit is decided one purchase at a time, answered with an approval as a recorded exception or with reasons; and promises that deciding it never changes the limit. Shaped like [Above-limit price decision](above-limit-price-decision.md) (The Board, C-15). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A request to buy above the outside-buying limit | What is to be bought, from which supplier, the amount and the reason | A Product Team: Purchasing & outside services, on the existing two-way row, widened "Above-limit purchases for decision and signature; the decision (a recorded exception, or declined with reasons) and the signature result back" (pt3-031, conflict A11; Management context map row 293, Product Teams to Governance; Q-024) | no | always |
| A Management Team purchase from its own team budget above the outside-buying limit | The same facts, for a purchase the Management Team makes as a team: it is recorded in Team spending decisions and, above the P-31 limit, comes here like any team's (P-05; mgmt5-005 A, fifth open register, 11 December 2026). A corporate purchase does not come here: P-39 governs it | Team budget (Management Team; `mgmt:capability/team-spending-decisions`). No context-map row is named for it (open question 5) | no | when the Management Team's own purchase is above its limit |
| The outside-buying limit in force | The limit as Governance's record holds it. Draft value (The Board, P-31): one purchase up to 10% of the team's approved yearly budget, with an upper dollar cap the Management Team sets (K-18, not the board) by P-03's rule: the lower of that 10% and half of P-39's board line (2.5% of the company's annual operating budget), the dollar figure at the first operating budget (open register 4). P-31 does not bind purchases for the corporation, which P-39 governs (mgmt4-037) | Governance (Delegated limit setting) | no | always |
| The decision of the accountable person | Approve or decline | Chief executive officer (The Board, R-31) | no | before an answer |

## Outputs

| Output | Kind of fact | To | Personal data |
| --- | --- | --- | --- |
| The answer to the request | Approved as a recorded exception for that one purchase, or declined with reasons; recorded and returned to the team by the Corporate secretary (The Board, R-31) | The team that asked: Purchasing & outside services. The team then passes the purchase to Payables with the recorded decision (`mgmt:capability/team-purchase-payment`, input "The Management Team's recorded decision on an above-limit purchase"); it does not go to Payables from Governance | no |
| The recorded exception | The one purchase approved | Governance (record); read as a count and a reason at the review of the outside-buying limit in Delegated limit setting (mgmt3-062) | no |

## Preconditions

1. For a decision: the purchase is above the outside-buying limit in force.
2. For an exception to be recorded: a person has approved it.

## Guarantees

1. An approved purchase is a recorded exception for that one purchase and the limit is unchanged ("An approved purchase is a recorded exception for that one purchase").
2. A declined request returns to the team with reasons and records no exception ("A declined purchase is returned with reasons").
3. A purchase within the limit is not decided here; it stays the team's own ("A purchase within the limit is not decided here").
4. The limit changes only through Delegated limit setting ("Changing the outside-buying limit is a separate act").
5. The answer goes back to the team, which carries it with the purchase to Payables; Payables pays an above-limit purchase only with the recorded decision and does not weigh the purchase itself ("Payables pays an above-limit purchase only with the recorded decision"; Q-024).
6. The recorded exceptions are evidence for reviewing the outside-buying limit, read as a count and a reason; they never change a limit on their own (mgmt3-062). No scenario.

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md) once added; all three are *new* (see `open-register-2/confirm-apply/apply-2/mgmt-strategy-governance.md`).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A purchase within the limit is sent here | `mgmt.declined.purchase-within-team-limit` (*new*) | Nothing is recorded (guarantee 3) | The team decides it |
| The accountable person declines the request | `mgmt.declined.above-limit-purchase-not-approved` (*new*) | No exception is recorded (guarantee 2) | The team revises and may ask again |
| An exception is to be recorded and nobody has approved it | `mgmt.not-ready.above-limit-purchase-not-approved` (*new*) | Nothing is recorded (guarantee 1) | Takes the request to the accountable person |

## Rules enforced

- Management domain map, Decisions from review, Strategy & Governance 5.
- Product Team decisions, Finance 11.
- No external constraint is enforced.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Above-limit purchase decision | relates_to | Delegated limit setting (`mgmt:capability/delegated-limit-setting`) | The limit it works within; changed only there |
| Above-limit purchase decision | relates_to | Above-limit contract signature (`mgmt:capability/above-limit-contract-signature`) | The counterpart for a contract; a purchase that also needs a contract above the signature limit is signed there |
| Team purchase payment (`mgmt:capability/team-purchase-payment`) | requires | Above-limit purchase decision | Condition "only above the outside-buying limit; the decision comes with the purchase from Purchasing & outside services" (mgmt3-029); listed for the graph |
| Product purchasing (`pt:capability/product-purchasing`) | precedes | Above-limit purchase decision | Only for a purchase above the outside-buying limit; in the Product Team graph (The Board, D-06) |
| Above-limit purchase decision | precedes (proposal, not decided) | Delegated limit setting (`mgmt:capability/delegated-limit-setting`) | Optional, condition "at the limit's review" (mgmt3-062, accepted with or without the edge); listed for the graph |

## Links

- Capability entry: [`../capabilities/above-limit-purchase-decision.md`](../capabilities/above-limit-purchase-decision.md)
- Specification: [`../specifications/above-limit-purchase-decision.feature`](../specifications/above-limit-purchase-decision.feature)
- Sibling: [`above-limit-price-decision.md`](above-limit-price-decision.md)

## Open questions

1. *Settled* (The Board, R-31): the CEO decides; the Corporate secretary records and returns.
2. *Draft value set* (P-31); the upper dollar cap's figure is recorded by Governance from P-03's rule when the first operating budget is approved (The Board, P-02, fifth open register).
3. *Settled* (mgmt3-062): guarantee 6.
4. No cross-domain contract carries the team's request; the row exists in both context maps but no contract is written.
5. The Management Team's own purchase above its limit (mgmt5-005, P-05): no source names the row or message by which Team budget brings it here; both subdomains are in the Management Team, in different domains.
6. In `bss:journey/over-limit-purchase-advice` stage 3 this capability is the decision and Above-limit contract signature the step that follows; Team spending decisions is no longer used there, and the Financial controller leaves the stage (bss5-049; The Board, R-05, fifth open register). The graph change is Business Support's.
