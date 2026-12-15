---
id: mgmt:catalog/capability/escalated-chargeback-takeover
status: accepted
steward: mgmt:role/disputes-and-claims-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/escalated-chargeback-takeover]
sources:
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from review, "Where do card chargebacks end and disputes begin, and does Disputes & claims cover claims against parties other than suppliers?", "When does a card chargeback become a legal claim?"; open question 7)
  - ontologies/management/domain-models/context-map.md (section 1, Revenue collection & billing operations to Disputes & claims, "Chargebacks the billing provider hands back"; section 3, Business Support Team to Disputes & claims, "Legal advice and case support on disputes and litigation")
  - ontologies/management/domain-models/journey-map.md (Handling a chargeback handed back as a legal claim, stages 2 and 4; Handling a card chargeback, stage 4)
  - ontologies/product-team/domain-models/journey-map.md (Referring a customer contract dispute, stage 2)
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis "map"; roles and journeys)
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - mgmt:catalog/capability/lawsuit-and-claim-intake
  - pt:catalog/capability/customer-dispute-referral
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 17)
---

# Escalated chargeback takeover

Takes over a card chargeback or other payment dispute from Revenue collection & billing operations once the third-party billing provider has handed it back to Durion and it has become a legal claim, with its evidence and history, and handles it from then on as a claim.

**Scope of this draft.** Written for the Product Team's journey *Referring a customer contract dispute* (`pt:journey/customer-dispute-referral`), stage 2, "Separation of card chargebacks": a card chargeback does not go through the team's dispute referral, and reaches Disputes & claims only by this takeover. The handling of the claim after takeover is described only as far as the takeover promises it.

## Where it sits

Disputes & claims subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Recorded decisions: Revenue collection & billing operations handles a chargeback as routine and hands it to Disputes & claims only if it becomes a legal claim, which is when the third-party billing provider hands the issue back to Durion; from then it is a legal claim the Management Team handles in Disputes & claims ([policy](../policies/disputes-and-claims-handled-in-disputes-claims.md), point 4).

What sits elsewhere, by the capability's graph edges and recorded decisions:

- Routine handling of the chargeback, and the hand-over with the evidence gathered: Revenue collection & billing operations (Finance & Investor Relations; `mgmt:capability/payment-dispute-handling`; context-map row "Chargebacks the billing provider hands back").
- Advice on whether and how the payment dispute stands as a legal claim: Business Support's Regulatory & compliance advisory, which advises and supports and does not run the case ([policy](../policies/disputes-and-claims-handled-in-disputes-claims.md), point 2; context-map row "Legal advice and case support on disputes and litigation").
- The history of the customer's account, and the continuing customer relationship: the Product Team's Customer success & accounts (graph relates_to). No context-map row carries either.
- Recording the reversed revenue and the costs of the claim: Accounting & financial reporting (graph relates_to; *Handling a chargeback handed back as a legal claim*, stage 5). No context-map row.
- Directing the defence and recording the end of the claim: Defence direction and Dispute settlement and resolution (same subdomain; same journey, stages 4 and 5).

## Roles

- Accountable: Disputes and claims coordinator (`mgmt:role/disputes-and-claims-coordinator`).
- No contributing role has a graph edge to this capability.
- Named on journey stages: Billing operations specialist (`mgmt:role/billing-operations-specialist`; *Handling a chargeback handed back as a legal claim*, stage 2, and *Referring a customer contract dispute*, stage 2, with Payment dispute handling); Customer success partner (Product Team, `pt:role/customer-success-partner`; the same Management journey, stage 4). Who in a Product Team supplies chargeback evidence is a parked role question (Management domain map, open question 7).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can assemble the evidence and history into a claim file; a role holder accepts each takeover as a legal claim.

## Starts when

The third-party billing provider has handed a chargeback or payment dispute back to Durion, and Revenue collection & billing operations hands it to Disputes & claims with the evidence gathered (decision; context-map row; *Handling a chargeback handed back as a legal claim*, trigger and stage 2; *Referring a customer contract dispute*, stage 2).

## Ends when

The chargeback is recorded as a claim through Lawsuit and claim intake on the hand-back alone, with its evidence and history, and is handled from then on as a claim (steward survey, Product Team, Go-to-Market 17). Directing the defence, ending the claim and recording it in the books are other capabilities; the books change at the claim's outcome (same decision).

## Exceptions

Settled by a recorded decision:

- A handed-back chargeback is recorded as a claim through Lawsuit and claim intake on the hand-back alone; the Disputes and claims coordinator may only send the file back for correction, and cannot refuse the takeover (steward survey, Product Team, Go-to-Market 17).
- The books change at the claim's outcome, not at the takeover (same decision).

- A chargeback the billing provider has not handed back is not taken over: it stays with Revenue collection & billing operations as routine ([policy](../policies/disputes-and-claims-handled-in-disputes-claims.md), point 4).
- A card chargeback does not reach Disputes & claims through a Product Team's dispute referral ([Customer dispute referral](../../../product-team/knowledge-catalog/capabilities/customer-dispute-referral.md), which does not refer one, resting on the same decision).
- Business Support advises on the claim and does not direct it ([policy](../policies/disputes-and-claims-handled-in-disputes-claims.md), point 2).

Following from the capability's candidate mode (not a decision):

- An AI agent assembles the claim file and sends nothing back for correction. The mode's reason ("a role holder accepts each takeover") no longer matches the decision (open question 1).

Not settled; each is an open question:

- Who corrects a file sent back for correction (open question 2).
- What evidence and history the hand-over must hold (open question 3).

## Rules it depends on

- [Disputes and claims of the corporation are handled in Disputes & claims](../policies/disputes-and-claims-handled-in-disputes-claims.md) (Management Team, draft), points 1, 2, 4 and 5.
- No external constraint is linked: no law, card network rule or consumer protection rule on chargebacks is in the RAG (US federal and the states involved, which are not listed; Canada federal and provincial).

## Used by

- `pt:journey/customer-dispute-referral`, stage 2, "Separation of card chargebacks" (this draft).
- `mgmt:journey/escalated-chargeback`, stages 2 "Hand-over with evidence to Disputes & claims" and 4 "Handling as a claim".
- `mgmt:journey/card-chargeback`, stage 4, "Hand-over to Disputes & claims when the provider returns it as a legal claim".

## Specification

[`../specifications/escalated-chargeback-takeover.feature`](../specifications/escalated-chargeback-takeover.feature)

## Contract

[`../contracts/escalated-chargeback-takeover.md`](../contracts/escalated-chargeback-takeover.md) (draft). No cross-domain contract was written here: the row "Revenue collection & billing operations to Disputes & claims, Chargebacks the billing provider hands back" exposes what Revenue collection & billing operations owns, so its contract belongs on that side (`mgmt-finance-investor-relations`).

## Open questions

1. **Claim record.** *Decided 7 December 2026 (steward survey, Product Team, Go-to-Market 17):* Lawsuit and claim intake records a handed-back chargeback as a claim on the hand-back alone. The graph's candidate mode (AI-led and human-approved, with a role holder accepting each takeover) does not match; the mode is for the graph to settle, and the tool design keeps an approval until it is.
2. **A file sent back.** *Decided in part (same decision):* the coordinator may only send the file back for correction, never refuse the takeover. Who corrects the file is not stated.
3. What evidence and history the hand-over must hold, and who in a Product Team supplies the evidence (Management domain map, open question 7).
4. No context-map row carries the customer's account history from the Product Team, the continuing relationship back to it, or the reversed revenue and the costs of the claim to Accounting & financial reporting.
5. Whether Disputes & claims requests a legal hold for every taken-over chargeback (it may request one directly, policy point 5); nothing says when.
6. The claim may identify the cardholder or the customer's people (personal data, held in Disputes & claims). What may be kept and for how long needs a requirement from `bss-data-management-security`.
7. Whether consumer credit, card network or provincial consumer protection rules bear on a handed-back chargeback (US federal and the states involved, which are not listed; Canada). No source is in the RAG; no law is stated.
