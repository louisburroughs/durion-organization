---
id: mgmt:catalog/contract/corporate-bonus-rule-setting
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/corporate-bonus-rule-setting
graph_nodes: [mgmt:capability/corporate-bonus-rule-setting]
sources:
  - mgmt:catalog/capability/corporate-bonus-rule-setting
  - mgmt:catalog/specification/corporate-bonus-rule-setting
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-050)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-056)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-025)
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 25)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-051)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-26, P-47, P-58, P-59)
---

# Corporate bonus rule setting: capability contract

Promises Payroll & benefits and the teams that the bonus rules in force are ones that were decided, and never a draft. The content of the rules is policy and is not stated here. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A ground for setting or revising the rules | That rules are first needed, due for their yearly review (P-26) or no longer fit | Governance; a Product Team's bonus structure (stage 1 of its journey) | no | when rules are set |
| *Proposed.* The effect of candidate rules | A model of the rules on teams, in aggregate | Governance (AI-assisted) | no | when drafting |
| The decision on the drafted rules | That the rules were decided | The Management Team, by consensus; the board's approval as well only where they are the profit rules the Management Team is paid under (open register 2, mgmt2-056; Strategy & Governance 1) | no | before the rules are in force |

## Outputs

| Output | Kind of fact | To | Personal data |
| --- | --- | --- | --- |
| The corporate bonus rules in force | The rules as decided | Payroll & benefits; Product Teams, read at stage 1 of `pt:journey/bonus-structure-and-payout` ("Reading of the corporate bonus rules"), within which the team designs its bonus structure (open register 2, pt2-025) | no |

## Preconditions

1. For rules to be in force: they have been decided.

## Guarantees

1. The rules in force are the rules as decided ("Governance sets the corporate bonus rules").
2. A draft is never used as the rules ("A draft of the rules is not the rules in force").
3. The rules are distinct from a team's profit share rules ("The corporate bonus rules are distinct from a team's profit share rules").
4. The rules are decided by the Management Team's consensus; they go to the board only where they are the profit rules the Management Team is paid under ("The Management Team decides the corporate bonus rules by consensus"; open register 2, mgmt2-056).
5. The bonus rules are held here and not in Role and pay frameworks, which set roles and base pay only ("A team reads the corporate bonus rules, not the pay frameworks, for its bonus structure"; open register 2, pt2-025).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Rules are asked for and none is in force | `mgmt.not-found.corporate-bonus-rules-not-set` | No draft or assumed value is given | Stops; the rules' content is a draft (P-58) until the Management Team decides it |
| Drafted rules are to be put in force and have not been decided | `mgmt.not-ready.corporate-bonus-rules-not-decided` | Rules in force stand (guarantee 2) | Takes the draft to decision |

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Bonus payout (`mgmt:capability/bonus-payout`) | requires | Corporate bonus rule setting | The payout checks the rules in force (Human Resources' capability; the edge is in the graph) |
| Corporate bonus rule setting | relates_to | Profit participation rule setting (`mgmt:capability/profit-participation-rule-setting`) | Kept distinct; that one holds the rules for each team's share |

## Links

- Capability entry: [`../capabilities/corporate-bonus-rule-setting.md`](../capabilities/corporate-bonus-rule-setting.md)
- Specification: [`../specifications/corporate-bonus-rule-setting.feature`](../specifications/corporate-bonus-rule-setting.feature)

## Open questions

1. *Draft content set* (The Board, open register 3, P-58 with P-47 and P-59; see the entry) and the review cycle (P-26: yearly, with the operating budget and the pay-rate adjustment, and in between if the business model or profit definitions change). Who decides them is settled (guarantee 4; mgmt2-056). The content is a draft until the Management Team decides it by consensus; the guarantees state no content.
