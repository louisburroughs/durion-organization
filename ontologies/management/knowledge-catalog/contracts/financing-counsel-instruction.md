---
id: mgmt:catalog/contract/financing-counsel-instruction
status: accepted
steward: mgmt:role/treasurer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/financing-counsel-instruction
graph_nodes: [mgmt:capability/financing-counsel-instruction]
sources:
  - mgmt:catalog/capability/financing-counsel-instruction
  - mgmt:catalog/specification/financing-counsel-instruction
  - mgmt:catalog/capability/outside-counsel-instruction
  - mgmt:catalog/capability/corporate-purchasing
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/term-sheet-negotiation
  - mgmt:catalog/contract/offering-filings
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 26)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-056)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-057)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-14)
---

# Financing counsel instruction: capability contract

Promises Finance & Investor Relations and the corporation that outside counsel acts for the corporation in a financing only on a role holder's choice and confirmed instruction, from the one Finance & Investor Relations subdomain named and recorded for the engagement; that the engagement is bought through Corporate purchasing; and that Governance, Legal and Disputes & claims instruct no financing counsel. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The financing that needs counsel | A raise, a credit facility or other planned capital, or an offering filing, and what counsel is to do | New investor relations, Capital planning or Existing investor relations (same domain) | Open: a raise names investors | always |
| The comparison of firms and the draft instruction | Firms compared and an instruction drafted with AI help; never a choice | Finance & Investor Relations (this capability) | Open | always |
| The choice of firm and the confirmed instruction | That the role holder has chosen the firm and confirmed the instruction | A role holder in the instructing subdomain: the Investor relations officer for a raise from new investors or a shareholder matter, the Treasurer for a credit facility or other planned capital (The Board, R-14, third open register, 10 December 2026) | no | before any instruction |
| Durion-side constraints | What a contract obliges and a compliant path, explained on request | Business Support, Legal (`bss:capability/legal-constraint-explanation`; row "legal constraint explanation for a financing, on request") | Open | when asked for |
| Counsel's advice, drafts and filings | What financing counsel hands back | External legal counsel (external party, through the anti-corruption layer) | Open | for a review |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The instruction to counsel | That the firm acts for the corporation in the financing, and on what | External legal counsel (external party, through the anti-corruption layer, from the one named instructing subdomain) | Open |
| The record of the engagement | Which firm is instructed for which financing, and by which instructing subdomain | Held in the instructing subdomain | no: the firm, not a person |
| The engagement, as a purchase | That the corporation engages the firm | Procurement (`mgmt:capability/corporate-purchasing`; Suppliers row). This capability `triggers` Corporate purchasing (in the graph) | no |
| Facts and records of a financing that has become a dispute or inquiry | What Disputes & claims or Compliance needs | Disputes & claims; Compliance | Open |

## Preconditions

1. A financing needs outside counsel (scenario "Financing counsel is instructed from the one named instructing subdomain", first Given).
2. For an instruction: a role holder has chosen the firm and confirmed the instruction ("Nothing reaches a firm on a comparison or a draft alone").

## Guarantees

1. Financing counsel is instructed only on a role holder's choice and confirmed instruction, from the one named instructing subdomain, which is recorded on the engagement ("Financing counsel is instructed from the one named instructing subdomain"; point 5).
2. The instructing subdomain follows the matter: New investor relations for a raise from new investors, Capital planning for a credit facility or other planned capital with no investor audience, Existing investor relations for matters with existing shareholders ("The instructing subdomain follows the matter").
3. *Proposed.* No firm is instructed on a comparison or a draft alone; AI compares and drafts and chooses nothing ("Nothing reaches a firm on a comparison or a draft alone"; the capability's proposed mode).
4. The engagement is bought through Corporate purchasing in Procurement, which chooses no legal strategy ("The engagement is bought through Corporate purchasing"; conflict 26).
5. Governance, Legal and Disputes & claims instruct no financing counsel; Legal explains Durion-side constraints on request and instructs nobody ("Governance and Legal do not instruct financing counsel"; "Legal explains Durion-side constraints on request"; open register items mgmt-057, bss-119, bss-120).
6. A financing that becomes a dispute is handed to Disputes & claims, and one that becomes a regulator inquiry is led by Compliance; the instructing subdomain supplies facts and records ("A financing that becomes a dispute is handed to Disputes & claims"; conflict 26).
7. *Proposed.* No legal judgement is made here; it is counsel's. No scenario.

## Error behaviour

All codes are in `errors.md`. No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The instruction is asked for as sent and the role holder has not chosen the firm or confirmed it | `mgmt.not-ready.financing-counsel-instruction-not-confirmed` | No firm is instructed (guarantee 3) | Takes the comparison and draft to the role holder |
| Financing counsel is to be instructed from Governance, Legal, Disputes & claims or another subdomain | `mgmt.not-permitted.financing-counsel-instructed-outside-finance-investor-relations` | No counsel is instructed from there (guarantee 5) | Brings the need to Finance & Investor Relations |
| The matter has no named instructing subdomain | `mgmt.not-ready.financing-instructing-subdomain-not-named` | No counsel is instructed (guarantee 1) | Has Finance & Investor Relations name one |
| *Proposed.* The engagement is to reach Procurement and no agreed message carries the need | `mgmt.undecided.purchase-need-handover-not-agreed` (existing) | Nothing is engaged outside Procurement (guarantee 4) | Stops and raises the open question |
| *Proposed.* The engagement may need a contract and a signature, and who signs and the limits are not defined | `mgmt.undecided.purchase-contract-and-signature` (existing) | Nothing is signed on an assumption | Stops and raises the open question |
| *Proposed.* Counsel cannot act, does not deliver or does not report | `mgmt.provider-unavailable.outside-counsel-not-delivering` (existing) | The record shows the instruction and that nothing has come back | Open |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: guarantee 4.
- *Proposed.* Guarantee 3 rests on the capability's proposed mode, not on a catalog rule.
- No external constraint is enforced.

## Related capabilities

The `triggers` edge is in the graph; the three `relates_to` edges are proposed (open register item mgmt-056) and not in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Financing counsel instruction | triggers | Corporate purchasing (`mgmt:capability/corporate-purchasing`) | The engagement is bought through Corporate purchasing (open register item mgmt-056) |
| *Proposed.* Term sheet negotiation (`mgmt:capability/term-sheet-negotiation`) | relates_to | Financing counsel instruction | Counsel supports the financing documents at stage 5 of the capital raise |
| *Proposed.* Offering filings (`mgmt:capability/offering-filings`) | relates_to | Financing counsel instruction | Counsel prepares the filing |
| *Proposed.* Credit facility management (`mgmt:capability/credit-facility-management`) | relates_to | Financing counsel instruction | Counsel supports the facility documents |

## Links

- Capability entry: [`../capabilities/financing-counsel-instruction.md`](../capabilities/financing-counsel-instruction.md)
- Specification: [`../specifications/financing-counsel-instruction.feature`](../specifications/financing-counsel-instruction.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Neighbour (disputes and inquiries): [`outside-counsel-instruction`](outside-counsel-instruction.md)

## Open questions

1. Answered (R-14): the Investor relations officer for a raise from new investors or a shareholder matter, the Treasurer for a credit facility or other planned capital. Still open: the graph's `owned_by` names the Treasurer for every kind (entry, open question 1).
2. Who signs the engagement and against which limit (entry, open question 2).
3. What choosing a firm tests (entry, open question 3).
4. Who approves counsel's bill and how it reaches Payables (entry, open question 4).
5. The three `relates_to` edges above are proposals until the steward adds them to the graph.
