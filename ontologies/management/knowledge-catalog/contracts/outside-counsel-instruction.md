---
id: mgmt:catalog/contract/outside-counsel-instruction
status: accepted
steward: mgmt:role/disputes-and-claims-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/outside-counsel-instruction
graph_nodes: [mgmt:capability/outside-counsel-instruction]
sources:
  - mgmt:catalog/capability/outside-counsel-instruction
  - mgmt:catalog/specification/outside-counsel-instruction
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/lawsuit-and-claim-intake
  - mgmt:catalog/contract/corporate-purchasing
  - bss:catalog/contract/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 17)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 17)
---

# Outside counsel instruction: capability contract

Promises Disputes & claims and the corporation that outside counsel acts for the corporation in a recorded claim only on the Disputes and claims lead's choice and instruction, made from Disputes & claims; that the instruction is recorded and made known to Defence direction; that counsel is briefed with the background and earlier advice Business Support supplies; and that counsel's bills are reviewed here and paid elsewhere. Counsel is bought through Corporate purchasing in Procurement, for disputes and for government inquiries (steward survey Risk & Compliance 14, 7 December 2026); how it is signed for and paid is open. It states no law. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The claim record | Who claims what against whom, and where its handling stands | Disputes & claims (`mgmt:capability/lawsuit-and-claim-intake`) | yes where the other party is a person; held in Disputes & claims | always, for a dispute |
| A request for counsel in a government inquiry | That Compliance, leading an inquiry or audit, needs outside counsel | Compliance (`mgmt:capability/government-inquiry-response`; steward survey Risk & Compliance 14); same domain | Open: as the inquiry record | for an inquiry |
| The comparison of firms and the draft instruction | Firms compared for the claim, and a drafted instruction; prepared with AI help, never a choice | Disputes & claims (this capability) | Open: the draft may carry facts of the claim | always |
| The choice of firm and the confirmed instruction | That the accountable role holder has chosen the firm and confirmed the instruction | Disputes and claims lead | no | before any instruction |
| Legal background and earlier advice | What Business Support's Legal domain supplies for the case | Business Support Team (context-map row "Legal advice and case support on disputes and litigation"; `bss:catalog/contract/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support`) | Open | when supplied. *Proposed:* Open: whether the third-party service's analysis may go to counsel (entry, open question 6) |
| The consent check for an insured claim | What the policy's consent terms require of the choice of counsel | Enterprise risk (`mgmt:capability/insurance-programme-management`, guarantee 8; steward survey Risk & Compliance 14); same domain | no | when the claim is insured |
| Counsel's bill | What counsel asks to be paid for, and for what work | External legal counsel (external party, through Disputes & claims' anti-corruption layer). *Proposed:* Open: whether the bill reaches Disputes & claims or Payables first (counsel's invoice is on the Suppliers row to Payables) | Open | for a review |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The instruction to counsel | That the firm acts for the corporation in the claim, and on what | External legal counsel (external party, through the anti-corruption layer) | Open: depends on the claim |
| The record of the engagement | Which firm is instructed for which claim, the instruction, and the reviews of its bills | Held in Disputes & claims, with the claim record | no: the firm, not a person |
| That outside counsel is instructed | Which counsel acts for the corporation in the claim | Disputes & claims (`mgmt:capability/defence-direction`, Inputs) | no |
| The engagement, as a purchase | That the corporation engages the firm | Procurement (`mgmt:capability/corporate-purchasing`; steward survey Risk & Compliance 14), on the row "Engagement of outside counsel as a corporate purchase" | no |
| *Proposed.* The bill review | Whether the bill matches the instruction and the work, as reviewed by the role holder | Payables (`mgmt:capability/supplier-invoice-processing`). Open: who approves for payment and no context-map row carries it (entry, open question 5) | no |

## Preconditions

1. A claim is recorded in Disputes & claims, or Compliance has asked for counsel in a government inquiry it leads (steward survey Risk & Compliance 14) (`mgmt:catalog/contract/lawsuit-and-claim-intake`, guarantee 1; scenario "Outside counsel is instructed for a recorded claim on the role holder's choice", first Given).
2. For an instruction: the Disputes and claims lead has chosen the firm and confirmed the instruction (same scenario; "Nothing reaches a firm on a comparison or a draft alone").
3. For a bill review: counsel is instructed for the claim and has sent a bill ("Counsel's bill is reviewed in Disputes & claims and is not paid here", Given).

## Guarantees

1. Outside counsel is instructed for a recorded claim only on the accountable role holder's choice and confirmed instruction; the instruction is recorded with the claim and Defence direction knows that counsel is instructed ("Outside counsel is instructed for a recorded claim on the role holder's choice").
2. No firm is instructed on a comparison or a draft alone; AI compares firms, drafts and reviews, and chooses nothing ("Nothing reaches a firm on a comparison or a draft alone"; graph mode reason, candidate).
3. Counsel for a dispute of the corporation is instructed from Disputes & claims only ("Counsel for a dispute is instructed from Disputes & claims only"; policy, points 1 and 2).
4. The legal background and earlier advice Business Support supplies for the case is part of the briefing of counsel, and Business Support instructs nobody ("Counsel is briefed with the legal background and earlier advice Business Support supplies"; graph relates_to edge; context-map row).
5. Counsel's bills are reviewed in Disputes & claims and the review is recorded with the engagement; nothing is paid here ("Counsel's bill is reviewed in Disputes & claims and is not paid here"; graph edge to Payables).
6. No legal judgement on the claim is made here; it is counsel's (policy, point 6). No scenario.
7. Outside counsel for a dispute or a government inquiry is instructed from Disputes & claims and engaged through Corporate purchasing in Procurement; Compliance and other domains instruct no counsel of their own ("Counsel for a government inquiry is instructed from Disputes & claims through Procurement"; steward survey Risk & Compliance 14).
8. Where a claim is insured, the choice and instruction of counsel follow the policy's consent terms, checked through Insurance programme management before the instruction ("Counsel for an insured claim follows the policy's consent terms"; steward survey Risk & Compliance 14).
9. Once counsel is instructed, the case rests on counsel's analysis; Business Support's Legal domain supplies history and earlier advice, not the case analysis (steward survey Risk & Compliance 15; guarantee 4).
10. Counsel is instructed here within the corporation's one outside counsel relationship, the same one Business Support's Legal domain uses; Disputes & claims sets up no second relationship of its own (steward survey, Business Support, People Enablement 17 and Legal 17). No scenario. Whether "one relationship" means one firm, and so whether firms are still compared for a claim (guarantee 2), is not stated.

## Error behaviour

Codes are *new* unless marked; new ones are proposed in this run's notes, or in the notes of `mgmt-risk-compliance-1` where marked, and are not yet in the Management Team's [`errors.md`](errors.md). No scenario covers the `undecided` ones; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Counsel is asked for, or a bill reviewed, for a claim that is not recorded | `mgmt.not-found.claim-not-found` (new with `mgmt:catalog/contract/lawsuit-and-claim-intake`) | Nothing is instructed or recorded | Has the claim taken in |
| The instruction is asked for as sent and the role holder has not chosen the firm or confirmed it | `mgmt.not-ready.counsel-instruction-not-confirmed` | No firm is instructed (guarantee 2) | Takes the comparison and draft to the Disputes and claims lead |
| Counsel for a dispute is to be instructed from outside Disputes & claims | `mgmt.not-permitted.dispute-counsel-instructed-outside-disputes-claims` | No counsel is instructed from there (guarantee 3) | Brings the need to Disputes & claims |
| A bill is to be reviewed and no engagement is recorded for the claim | `mgmt.not-found.counsel-engagement-not-found` | Nothing is recorded | Checks which claim and firm are meant |
| *Proposed.* Counsel cannot act, does not deliver or does not report | `mgmt.provider-unavailable.outside-counsel-not-delivering` (new with `mgmt:catalog/contract/defence-direction`) | The record shows the instruction and that nothing has come back | Open (entry, open question 7) |
| *Proposed.* The engagement is to reach Procurement and no agreed message carries a need from Disputes & claims | `mgmt.undecided.purchase-need-handover-not-agreed` (existing) | Nothing is engaged outside Procurement (guarantee 7) | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The engagement may need a contract and a signature, and who signs and the delegated limits are not defined | `mgmt.undecided.purchase-contract-and-signature` (existing) | Nothing is signed on an assumption | Stops and raises the open question (entry, open question 2) |
| *Proposed.* The claim is insured and the policy's consent terms are not recorded, so they cannot be checked (guarantee 8) | `mgmt.undecided.insurer-control-of-defence` (new with `mgmt:catalog/contract/insurance-programme-management`) | No counsel is instructed on an assumption | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A reviewed bill is to be approved for payment or passed to Payables | `mgmt.undecided.counsel-bill-approval-and-payment-route` | Nothing is paid or passed for payment on an assumption | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The choice of firm depends on where the claim is brought or where counsel may act, and the places involved are not listed | `mgmt.undecided.jurisdictions-not-listed` (existing) | No state or province is assumed | Stops and raises the open question |

## Rules enforced

- `mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims`: guarantee 3 (points 1 and 2), guarantee 6 (point 6).
- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: guarantee 7 (outside counsel is bought through Corporate purchasing; steward survey Risk & Compliance 14). Point 3 (paid through Payables) bears on guarantee 5.
- Guarantee 2 rests on the accepted entry, Exceptions, not on a catalog rule.
- No external constraint is enforced: no law on engaging lawyers, conflicts of interest or protection of communications is in the RAG.

## Related capabilities

Edges inside `mgmt:journey/lawsuit-defence`, and only what the sources show.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Outside counsel instruction | requires | Lawsuit and claim intake (`mgmt:capability/lawsuit-and-claim-intake`) | Precondition 1 holds only because intake recorded the claim |
| Outside counsel instruction | requires | Insurance programme management (`mgmt:capability/insurance-programme-management`) | Where a claim is insured, counsel follows the policy's consent terms, checked through Insurance programme management (steward survey Risk & Compliance 14). Replaces the earlier order-only `precedes` from that capability |
| Outside counsel instruction | triggers | Corporate purchasing (`mgmt:capability/corporate-purchasing`) | The engagement of counsel is bought through Corporate purchasing in Procurement (steward survey Risk & Compliance 14; graph edge). Replaces the earlier `parallel_with` |
| Defence direction (`mgmt:capability/defence-direction`) | requires | Outside counsel instruction | Defence direction's precondition 2 holds only because counsel was instructed (guarantee 1). Reported in that contract |
| Outside counsel instruction | precedes | Dispute case support (`bss:capability/dispute-case-support`) | Order only: stage 5 before its stage 6 use. Reported by `bss-legal` |
| Outside counsel instruction | precedes | Supplier invoice processing (`mgmt:capability/supplier-invoice-processing`) | Order only: stage 5 before stage 9, "Payment of counsel"; how the reviewed bill reaches Payables is open |

## Links

- Capability entry: [`../capabilities/outside-counsel-instruction.md`](../capabilities/outside-counsel-instruction.md)
- Specification: [`../specifications/outside-counsel-instruction.feature`](../specifications/outside-counsel-instruction.feature)
- Rules: [`../policies/disputes-and-claims-handled-in-disputes-claims.md`](../policies/disputes-and-claims-handled-in-disputes-claims.md), [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review, "Who owns disputes and litigation ...?", "Which Management subdomain holds disputes and litigation?" and "Does the Management Team get its legal advice in-house or from an outside expert service?"
- Cross-domain contracts it relies on: [`regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support`](../../../business-support/knowledge-catalog/contracts/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support.md) (Business Support Team, draft), for the briefing material. External legal counsel is an external party, not a domain. The rows Disputes & claims to Procurement and to Payables have no contract yet.

## Open questions

1. *Decided (steward survey Risk & Compliance 14):* counsel is bought through Corporate purchasing. The row Disputes & claims to Procurement carries the engagement. Still open: the order of the instruction and the order at stage 5 (entry, open question 1).
2. Who signs the engagement, and against which limit (entry, open question 2).
3. *Decided in principle (steward survey Risk & Compliance 14):* an insured claim's counsel follows the policy's consent terms, checked through Insurance programme management; the terms are not recorded (entry, open question 3).
4. What choosing a firm tests (entry, open question 4). No error stops a choice for want of criteria.
5. Who approves counsel's bill for payment, and the route to Payables (entry, open question 5).
6. Whether the third-party service's analysis may go to counsel (entry, open question 6). Once counsel is instructed the case rests on counsel's analysis and Legal supplies history and earlier advice (steward survey Risk & Compliance 15; guarantee 9); whether an earlier third-party analysis is part of that history is not stated.
7. No operation takes Compliance's request for counsel in an inquiry; one is listed in the steward-survey knock-on notes.
8. Counsel that cannot act or is replaced (entry, open question 7).
9. Guarantee 6 has no scenario.
