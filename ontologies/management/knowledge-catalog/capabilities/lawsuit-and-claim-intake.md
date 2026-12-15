---
id: mgmt:catalog/capability/lawsuit-and-claim-intake
status: accepted
steward: mgmt:role/disputes-and-claims-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/lawsuit-and-claim-intake]
sources:
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Disputes & claims; Decisions from review, who owns disputes and litigation; chargebacks; who may request a legal hold)
  - ontologies/management/domain-models/context-map.md (section 1, Revenue collection & billing operations to Disputes & claims; section 3, Business Support Team and Disputes & claims; Registered agent and Governance)
  - ontologies/management/domain-models/journey-map.md (mgmt:journey/lawsuit-defence, stages 2 and 3)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - bss:catalog/policy/who-may-request-a-legal-hold
  - mgmt:catalog/contract/corporate-records-keeping
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 15)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 17)
---

# Lawsuit and claim intake

Receives lawsuits, claims and legal demands made against the corporation, and the claims the corporation has against others, records them, requests a legal hold directly from Records management & retention and starts their handling.

## Where it sits

Disputes & claims subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Legal papers arrive through the registered agent and official mail, which sit in Governance (`mgmt:capability/corporate-records-keeping`). The hold is placed in Business Support's Records management & retention (`bss:capability/legal-hold-handling`). Insurers are notified from Enterprise risk (`mgmt:capability/insurance-programme-management`). A government inquiry or audit is not a claim and is led in Compliance.

## Roles

- Accountable: Disputes and claims coordinator (`mgmt:role/disputes-and-claims-coordinator`).
- Contributing: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`), "notification of insurers and recording of the exposure".
- The journey also names, at stage 2, Business Support's Regulatory advisor (a first legal reading, `bss:capability/dispute-case-support`) and, at stage 3, its Records manager.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can record a claim and prepare the legal hold request; a role holder confirms each because missing one has serious consequences.

## Starts when

A lawsuit, claim or legal demand is served on or made against the corporation (`mgmt:journey/lawsuit-defence`, trigger) and reaches Disputes & claims; or the corporation has a claim against another party; or a Product Team refers a customer disagreement that has become a dispute or claim; or the third-party billing provider hands a chargeback back to Durion (graph edges; other journeys).

## Ends when

The claim is recorded, the legal hold it needs has been requested, Enterprise risk knows of it, and its handling has started (graph description; journey stages 2 to 4).

## Exceptions

Settled by the sources:

- Every claim by or against the company is taken in, whoever the other party is ([policy](../policies/disputes-and-claims-handled-in-disputes-claims.md), point 3).
- A card chargeback is taken in only once the third-party billing provider has handed it back to Durion (policy, point 4). It is then recorded as a claim on the hand-back alone, without the coordinator's confirmation; the coordinator may only send its file back for correction (steward survey, Product Team, Go-to-Market 17).
- Nothing is recorded as a claim, and no legal hold is requested, until a role holder has confirmed it (graph, mode; candidate), except a handed-back chargeback (above).
- The legal hold is requested directly; what it covers is set in Records management & retention (policy, point 5; `bss:catalog/contract/legal-hold-handling`, guarantee 1).
- A notice that opens a government inquiry or audit is not a claim; it goes to Compliance ([policy](../policies/compliance-leads-every-government-inquiry.md)).
- When a question about what a contract obliges becomes a dispute, Business Support's Contract support passes it whole to Disputes & claims and continues only as dispute case support (steward survey, Business Support, Legal 7). This holds in `mgmt:journey/customer-dispute-claim` and `mgmt:journey/supplier-or-third-party-claim` as in any other.
- Disputes & claims asks to lift only the legal holds it requested itself, through its own capabilities; a hold placed by Compliance or Legal is not lifted at its request (steward survey, Business Support, Data Management & Security 13).
- When a vendor issue with a corporate or shared vendor becomes a claim, the Corporate buyer hands the contract facts to Disputes & claims on the row Procurement to Disputes & claims, "Contract facts for a vendor claim"; Procurement decides nothing about the claim, and intake confirms whether it is one (The Board, second confirmation cycle, C-19, 10 December 2026).

Not settled; each is an open question:

- When a vendor issue, or a finding that a supplier owes the corporation, becomes a claim (policy point; `mgmt.undecided.vendor-issue-to-claim-handover`, narrowed by the third open register, mgmt3-044).
- What passes back to Employment & separation on a claim by an employee or former employee (open question 2).
- What must be done by when after service: no law is in the RAG.
- When a hold Disputes & claims requested is released.

## Rules it depends on

- [Disputes and claims of the corporation are handled in Disputes & claims](../policies/disputes-and-claims-handled-in-disputes-claims.md) (Management Team, draft; written in this run from the recorded decisions).
- [Who may request a legal hold](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md) (Business Support Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- No external constraint is linked. What the law requires on service of process, the time to answer or the duty to preserve (Delaware and US federal law, and the law of each US state involved; in Canada, federal and provincial law) is not in the RAG, and no law is stated here.

## Used by

- `mgmt:journey/lawsuit-defence`, stages 2 ("Intake and recording of the claim") and 3 ("Legal hold").
- Also, in the graph, not taken through phase 5 for this capability: `mgmt:journey/legal-hold` (stages 1 and 2), `mgmt:journey/official-mail-and-service-routing` (2), `mgmt:journey/insurance-claim` (1), `mgmt:journey/customer-dispute-claim` (2), `mgmt:journey/supplier-or-third-party-claim` (2), `mgmt:journey/vendor-performance-issue` (4), and Business Support and Product Team journeys on a customer dispute and on records production.

## Specification

[`../specifications/lawsuit-and-claim-intake.feature`](../specifications/lawsuit-and-claim-intake.feature)

## Contract

[`../contracts/lawsuit-and-claim-intake.md`](../contracts/lawsuit-and-claim-intake.md) (draft)

## Open questions

1. *Decided 10 December 2026 (third open register, mgmt3-043):* the row Governance to Disputes & claims carries served legal papers received through the registered agent, passed on the day received; `mgmt.undecided.served-papers-handover-not-agreed` retires.
2. How a claim by an employee or former employee is shared with Employment & separation, and what personal data crosses. *Decided in part 7 December 2026 (steward survey Risk & Compliance 15):* a context-map row runs from Employment & separation straight to Disputes & claims (as do rows from Customer success & accounts and Accounting & financial reporting); what passes back is not stated. Needs agreement from `mgmt-human-resources`.
3. No context-map row carries the claim's exposure to Accounting & financial reporting for a provision (stage 4); Enterprise risk is in the same domain.
4. When the legal hold is released (`mgmt:journey/legal-hold`, stage 4, gap). *Decided in part (steward survey, Business Support, Data Management & Security 13):* only Disputes & claims, which requested the hold, may ask to lift it, through its own capabilities.
5. What a legal hold request must hold is not recorded (`bss:catalog/policy/who-may-request-a-legal-hold`, open question 3).
6. *Decided (steward survey Risk & Compliance 15):* intake runs beside the first legal reading from Business Support and does not wait for it (both are at stage 2).
7. Whether a threatened claim, or a demand not yet made formally, is taken in, and whether a hold is requested for it.
8. Whether the claims the corporation has against others pass through the same intake in every case (`mgmt:journey/supplier-or-third-party-claim` uses it). *Decided 10 December 2026 (The Board, second confirmation cycle, C-19):* when a vendor issue with a corporate or shared vendor becomes a claim, the Corporate buyer hands the contract facts to Disputes & claims on the row Procurement to Disputes & claims ("Contract facts for a vendor claim"), and intake confirms whether it is a claim. *Third open register (mgmt3-044):* `mgmt.undecided.vendor-issue-to-claim-handover` is kept, narrowed to "it is not defined when a vendor issue, or a finding that a supplier owes the corporation, becomes a claim; the hand-over once it is one is decided (C-19)", and is raised here and in `supplier-claim-pursuit`; it retires when that point is set.
9. Who may read a claim record, which can identify the other party.
10. Outside evidence is missing; see the notes of this run (`evidence_needed`). No law is stated here.
