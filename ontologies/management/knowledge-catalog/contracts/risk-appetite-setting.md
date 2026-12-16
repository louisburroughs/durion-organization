---
id: mgmt:catalog/contract/risk-appetite-setting
status: accepted
steward: mgmt:role/governance-rules-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/risk-appetite-setting
graph_nodes: [mgmt:capability/risk-appetite-setting]
sources:
  - mgmt:catalog/capability/risk-appetite-setting
  - mgmt:catalog/specification/risk-appetite-setting
  - mgmt:catalog/contract/board-reporting
  - mgmt:catalog/contract/delegated-limit-setting
  - mgmt:catalog/contract/risk-appetite-reporting
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-066)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-071)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-009)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-037)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-038)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-06, mgmt5-046)
---

# Risk appetite setting: capability contract

Promises the board that the risk appetite it is asked to approve is a draft that states the input Enterprise risk gave, and promises Delegated limit setting and Risk appetite reporting that the appetite they rely on is one the board approved. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Enterprise risk's input on the risk position | The aggregate risk position and any risk that cannot be brought within the appetite in force | Enterprise risk (context-map row "Risk appetite reporting"); in aggregate, never about a person | no | always, before a draft |
| A ground for setting or revising the appetite | That an appetite is first needed, is due for review or a risk cannot be brought within it | Governance | no | when a draft is made |
| The board's decision on the draft | That the board approved or did not approve the draft | Board member, through Board reporting | no | before an appetite is in force |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted risk appetite, for approval | A draft, never the appetite | Board reporting (Governance), for the board | no |
| The risk appetite in force | The appetite the board approved, and each revision | Delegated limit setting (same domain); Enterprise risk, on the context-map row Governance to Enterprise risk (open register 2, mgmt2-037), applied in assessment (stage 4 of `mgmt:journey/enterprise-risk-reporting-cycle` reads it) and in Risk appetite reporting; Enterprise risk does not originate it | no |

## Preconditions

1. For a draft: Enterprise risk's input has been received.
2. For an appetite to be in force: the board has approved it.

## Guarantees

1. A risk appetite in force is one the board approved ("Only the board's approval makes a risk appetite the one in force").
2. A draft is never given as the appetite (same scenario).
3. Enterprise risk applies the appetite and does not originate it ("Enterprise risk does not originate the risk appetite").
4. A risk that cannot be brought within the appetite leads to a new draft; the appetite in force stands until the board approves it ("A risk that cannot be brought within the appetite leads to a new draft"). The risk reaches Governance on row 42 as Enterprise risk's report, and the new draft is made at stage 2 of `mgmt:journey/delegated-limit-setting` or as a separate act of this capability, never inside Enterprise risk's assessment (open register 2, mgmt2-038).
5. No delegated limit is drafted before the appetite is approved ("Delegated limits wait for the approved appetite").
6. The approved appetite and each revision reach Enterprise risk from Governance ("The approved appetite and each revision reach Enterprise risk"; mgmt2-037).

## Error behaviour

Codes are defined in the Management Team's [`errors.md`](errors.md); the two below are *new* (see the notes file of this apply).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A draft is to be made and Enterprise risk's input has not been received | `mgmt.not-ready.risk-appetite-input-missing` (*new*) | No draft is made; the appetite in force stands | Waits for Enterprise risk's input |
| The appetite in force is asked for and the board has approved none | `mgmt.not-ready.risk-appetite-not-approved` (*new*) | A draft is not given in its place (guarantee 2) | Waits for the board's approval |

## Rules enforced

- Management domain map, Decisions from review, Strategy & Governance 1 (the risk appetite is in the board's reserved set) and 5 (limits wait for it).
- No external constraint is enforced.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Delegated limit setting (`mgmt:capability/delegated-limit-setting`) | requires | Risk appetite setting | Precondition 3 of that contract |
| Risk appetite reporting (`mgmt:capability/risk-appetite-reporting`) | requires | Risk appetite setting | It reports against the appetite set here and only reports (mgmt-066) |
| Risk appetite setting | relates_to | Board reporting (`mgmt:capability/board-reporting`) | The draft goes to the board and its approval comes back through it |

The capability also `relates_to` the subdomain Enterprise risk (`mgmt:subdomain/enterprise-risk`), which "gives the input the appetite is drafted from, and applies the approved appetite; does not originate it" (open register 2, mgmt2-009).

## Links

- Capability entry: [`../capabilities/risk-appetite-setting.md`](../capabilities/risk-appetite-setting.md)
- Specification: [`../specifications/risk-appetite-setting.feature`](../specifications/risk-appetite-setting.feature)

## Open questions

1. *In part set (third open register, P-22, mgmt3-066; draft):* the appetite is stated per category: for each of six categories, one plain sentence, a level (averse, cautious or open) and up to two measurable tolerances. *Set 11 December 2026 (fifth open register, P-06, mgmt5-046; draft; as in `mgmt:catalog/capability/risk-appetite-setting`):* the six categories, and for each a sentence, a level and its tolerance measures. (1) delivery and product: "We accept risk in trying new products, never in what we committed to customers"; level open; measure: committed releases late beyond a margin. (2) financial: "We protect runway and accept no fraud"; level cautious, fraud averse; measures: months of runway, share of revenue from the largest customer, fraud losses. (3) technology and AI: "We adopt new technology and AI agents where the risk is reported and reversible"; level cautious; measure: high-rated AI agent incidents per quarter. (4) security and privacy: "We accept the least risk practical"; level averse; measures: notifiable breaches, overdue critical findings. (5) legal and compliance: "We do not knowingly breach an obligation"; level averse; measures: overdue regulator or audit findings, open sanctions hits. (6) people and continuity: "We keep the company running if any one person is lost"; level cautious; measures: key roles without cover, untested continuity plan. Still open: the thresholds of the measures, for The Board to set after four quarterly team risk reports; whether the financial category may keep three measures where P-22 allows up to two tolerances; and how often the appetite is reviewed (policy content).
2. Settled in part (Strategy & Governance other 18; Shared Operations 5): a risk above the appetite is never accepted. Who decides its treatment for the corporation is still open (gap, `mgmt:journey/risk-treatment`, stage 3).
