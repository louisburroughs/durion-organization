---
id: mgmt:catalog/capability/outside-counsel-instruction
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/outside-counsel-instruction]
sources:
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from review, who owns disputes and litigation; legal advice from a third-party expert service)
  - ontologies/management/domain-models/context-map.md (section 3, External legal counsel and Disputes & claims; Business Support Team and Disputes & claims; Suppliers and Payables)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stages 5 and 9)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/lawsuit-and-claim-intake
  - bss:catalog/contract/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (People Enablement 17)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 17)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 26)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-056)
---

# Outside counsel instruction

Selects, instructs and oversees the outside lawyers who act for the corporation in a dispute.

## Where it sits

Disputes & claims subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) External legal counsel is an external party that connects to Disputes & claims through an anti-corruption layer ("Instructions on disputes and litigation; advice and representation back", two-way). The graph relates the capability to Procurement ("handling of the engagement as a corporate purchase"), to Payables ("payment of counsel's invoices") and to Business Support's Regulatory & compliance advisory ("briefing of counsel on the legal background and earlier advice"). Business Support's own engagement of law firms (`bss:capability/outside-counsel-engagement`) excludes counsel for disputes and litigation. Directing the case once counsel acts is `mgmt:capability/defence-direction`.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Disputes and claims coordinator (`mgmt:role/disputes-and-claims-coordinator`).
- Contributing: none in the graph. The journey names the Corporate buyer (`mgmt:role/corporate-buyer`) at stage 5, for Corporate purchasing, and the Payables specialist at stage 9, for paying counsel.

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: choosing and overseeing lawyers rests on trust, confidentiality and judgement; AI helps compare firms, draft instructions and review bills. Counsel's own work is outside; this capability is Durion's part in choosing, instructing and overseeing.

## Starts when

A claim by or against the corporation is recorded in Disputes & claims and needs outside counsel (`mgmt:journey/lawsuit-defence`, stage 5, after intake at stage 2 and the insurer's notification at stage 4). In other journeys: a customer dispute taken over as a claim, or a claim the corporation pursues (graph).

## Ends when

Counsel has been instructed for the claim and the instruction is recorded, so that the defence can be directed (stage 6); oversight goes on while counsel acts, including the review of counsel's bills before they are paid in Payables (stage 9).

## Exceptions

Settled by the sources:

- Counsel for a dispute is instructed from Disputes & claims; Business Support's Legal domain supports the case and does not instruct counsel for it ([policy](../policies/disputes-and-claims-handled-in-disputes-claims.md), points 1 and 2; `bss:capability/outside-counsel-engagement`, exceptions).
- A Management role instructs outside counsel and works with the result; the legal judgement is counsel's (policy, point 6).
- AI compares firms, drafts instructions and reviews bills; a role holder chooses and instructs (graph, mode reason; candidate).
- Counsel's invoices are paid in Payables, not here (graph edge; journey stage 9).
- There is one outside counsel relationship for the corporation; Disputes & claims instructs counsel within it and sets up none of its own (steward survey, Business Support, People Enablement 17 and Legal 17). Whether that means one firm is not stated.

- *Decided 9 December 2026 (open register, mgmt-056):* this capability is not widened beyond disputes and government inquiries. Instructing financing counsel is the separate candidate capability `mgmt:capability/financing-counsel-instruction` in Capital planning (Finance & Investor Relations), which triggers `mgmt:capability/corporate-purchasing`; this capability is kept for disputes and inquiries only.
- Counsel for a financing (financing documents, offering filings) is not instructed here: it is engaged through Corporate purchasing, instructed by Finance & Investor Relations, and this capability is unchanged. A financing that becomes a dispute is handed to Disputes & claims; one that becomes a regulator inquiry is led by Compliance, with the instructing subdomain supplying facts and records (decided 9 December 2026, conflict 26; no role id added).
- Which Finance & Investor Relations subdomain instructs financing counsel is decided by the matter (decided 9 December 2026, open point 5): New investor relations for a raise from new investors, Capital planning for a credit facility or other planned capital with no investor audience, Existing investor relations for matters with existing shareholders. Finance & Investor Relations decides which applies, and one instructing subdomain is named and recorded for each engagement, so a financing that becomes a dispute has one clear point to hand over from. Legal advises and does not instruct. Disputes & claims does not reinstruct financing counsel unless the dispute takes the matter over; its own instructions under Risk & Compliance 14 are unchanged.

Not settled; each is an open question:

- Whether the engagement of counsel is always bought through Procurement, and how the need reaches Procurement (no context-map row; policy open question).
- Who signs the engagement with the firm, and against which delegated limit (the limits have no values).
- Whether the insurer chooses or approves counsel (gap in `mgmt:journey/insurance-claim`, stage 3).
- What the choice of a firm tests, including a conflict of interest on the firm's side.
- Who approves counsel's bill for payment, and how the reviewed bill reaches Payables.
- Counsel that does not deliver, or is replaced.

## Rules it depends on

- [Disputes and claims of the corporation are handled in Disputes & claims](../policies/disputes-and-claims-handled-in-disputes-claims.md) (Management Team, draft).
- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): its open question asks whether outside counsel is always bought through Procurement.
- [Legal advice comes from a third-party expert service](../../../business-support/knowledge-catalog/policies/legal-advice-from-third-party-expert-service.md) (Business Support Team, draft): the briefing material Business Support supplies comes from that service.
- No external constraint is linked. Rules on engaging lawyers, conflicts of interest, who may appear for a corporation, and protection of what passes between the corporation and its counsel (US federal law, Delaware and the law of each US state involved; in Canada, federal and provincial law and law-society rules) are not in the RAG, and no law is stated here.

## Used by

- `mgmt:journey/lawsuit-defence`, stage 5, "Instruction of outside counsel".
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/customer-dispute-claim` (stage 4), `mgmt:journey/supplier-or-third-party-claim` (4), and `bss:journey/dispute-case-support` (5).

## Specification

[`../specifications/outside-counsel-instruction.feature`](../specifications/outside-counsel-instruction.feature)

## Contract

[`../contracts/outside-counsel-instruction.md`](../contracts/outside-counsel-instruction.md) (draft)

## Open questions

1. *Decided 7 December 2026 (steward survey Risk & Compliance 14):* Disputes & claims instructs outside counsel for disputes and for government inquiries, through Corporate purchasing in Procurement. Still open: the order of the instruction and the order at stage 5, and the context-map row carrying the need from Disputes & claims to Procurement (needs agreement from `mgmt-shared-operations`).
2. Who signs the engagement with the firm, and against which delegated limit; the limits have no values. Needs agreement from `mgmt-strategy-governance`.
3. *Decided in principle (steward survey Risk & Compliance 14):* where a claim is insured, counsel follows the policy's consent terms, checked through Insurance programme management. Still open: the terms (no policy recorded), and whether the insurer pays counsel directly.
4. What choosing a firm tests (expertise, the places where it may act, a conflict of interest); nothing is recorded.
5. Who approves counsel's bill for payment, and how the reviewed bill reaches Payables (no context-map row from Disputes & claims to Payables; counsel's invoice arrives on the Suppliers row). Needs agreement from `mgmt-finance-investor-relations`.
6. Whether Business Support's third-party expert service's analysis may go to counsel in the briefing, or only the legal background and earlier advice (raised by `bss-legal`; the graph names background and earlier advice). Steward survey Risk & Compliance 15: once counsel is instructed the case rests on counsel's analysis, with Legal supplying history and earlier advice; whether an earlier analysis counts as history is not stated.
7. What follows when counsel cannot act, does not deliver or is replaced.
8. Who besides the coordinator may read an engagement and its instructions, which are confidential.
9. Outside evidence is missing; see the notes of this run (`evidence_needed`). No law is stated here.
