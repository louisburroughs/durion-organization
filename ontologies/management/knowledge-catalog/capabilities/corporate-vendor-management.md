---
id: mgmt:catalog/capability/corporate-vendor-management
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/corporate-vendor-management]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from review, "Who runs workplace technology and buys for the corporation?"; "Who owns disputes and litigation ...?")
  - ontologies/management/domain-models/context-map.md (Suppliers and Procurement; Benefits & wellness providers and Organizational well-being; Human Resources, "Personal data stays inside this domain")
  - ontologies/management/domain-models/journey-map.md (Choosing and renewing the benefits programme, stage 4; Managing a corporate vendor from selection to exit, stages 4 and 5; Resolving a vendor performance issue, stages 1 and 3; Renewing or ending a subscription or licence, stage 2)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/corporate-purchasing
  - mgmt:catalog/contract/renewal-and-licence-tracking
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 18)
---

# Corporate vendor management

Manages the relationship with, and the performance of, the corporation's own vendors.

## Where it sits

Procurement subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The domain map places "buying for the corporation and managing its vendors" in Procurement. By the graph edges of the capability: support for the vendor contracts sits in Business Support's Contract support; a claim against a vendor is taken over in Disputes & claims, with the vendor relationship and performance record supplied from here.

## Roles

- Accountable: Corporate buyer (`mgmt:role/corporate-buyer`).
- Contributing: Workplace technology administrator (`mgmt:role/workplace-technology-administrator`; day-to-day experience of vendor service for performance review).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: vendor relationships and performance conversations rest on trust between people; AI can monitor performance and prepare the reviews.

## Starts when

The corporation has a vendor of its own to manage. In `mgmt:journey/benefits-programme-renewal`, stage 4, "Contracting with the providers": providers have been selected for the benefit plans (stage 3) and are being contracted. In *Managing a corporate vendor from selection to exit*, stage 4, after contracting. Whether the relationship starts at the choice, the contract or the first order is not recorded.

## Ends when

Open. *Managing a corporate vendor from selection to exit* ends with "the vendor is exited with service moved and the contract closed" (stage 5, which also uses this capability); what closes the relationship here, and what is kept afterwards, is not recorded.

## Exceptions

Settled by a recorded decision:

- The vendor is a Product Team's own. It is not managed here: Product Teams manage their own vendors within their limits ([buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md), point 2).
- A matter with a vendor has become a claim. Disputes & claims takes it over; the Corporate buyer hands it the contract facts (the contract, its terms and the record of the issue) on the row Procurement to Disputes & claims, "Contract facts for a vendor claim", and Procurement decides nothing about the claim (Management domain map, Decisions from review; The Board, C-19, 10 December 2026).
- An issue is escalated with a vendor of the corporation, or an exit is considered. For a vendor only one Management subdomain uses, that subdomain decides with the Corporate buyer; for any vendor the corporation or more than one subdomain or team uses, the Management Team decides by consensus; no new gate is put on a Product Team (The Board, C-18, 10 December 2026). An escalation with a vendor every product depends on is decided the same way, by Management Team consensus: the Corporate buyer prepares it and the CTO takes part (third open register, mgmt3-037; the CTO's part awaits `durion-cto`'s consent).
- The vendor is a benefits, well-being or outplacement provider. Organizational well-being chooses it; Procurement sources and contracts it and holds the contract, and it is engaged in advance (decisions-steward-survey.md, Human Resources 4 and 18). The relationship as a contract holder is managed here; the programme it delivers stays with Human Resources.

Following from the capability's boundaries in the journeys (not a decision of its own):

- The capability is asked to place an order, or to renew, renegotiate or end a contract. Orders are corporate purchasing; the renewal decision is made elsewhere (*Renewing or ending a subscription or licence*, stage 3); drafting, negotiation support and ending support are Business Support's Contract support.

Not settled; each is an open question:

- The vendor is one every product depends on: its contract and relationship are in shared vendor contract ownership, and how the two capabilities divide the work is not recorded.
- The vendor fails to perform: the point at which that becomes a claim is not recorded (the hand-over once it is one is settled, C-19).
- A matter with the vendor concerns one person (for example a benefits claim the provider has not settled).
- The vendor is exited: the return or destruction of Durion's data has no Procurement-side capability (recorded gap).

## Rules it depends on

- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): points 1 and 2.
- "Personal data stays inside this domain" (Management context map, section 2, Human Resources). Recorded there, with no catalog entry: a vendor engaged for Human Resources is managed in Procurement without facts about any person.
- The decision that claims against suppliers are pursued in Disputes & claims (Management domain map, Decisions from review; no catalog entry).
- [Benefit plans under federal law](../policies/benefit-plans-under-federal-law.md) (Management Team, draft; external constraint; US federal and Canada federal only). Linked for the benefits journey only: this capability states none of it.
- No rule states what a vendor's performance is measured against. See open question 4.

## Used by

- `mgmt:journey/benefits-programme-renewal`, stage 4, "Contracting with the providers".
- Management journey map: *Managing a corporate vendor from selection to exit* (4, 5), *Resolving a vendor performance issue* (1, 3), *Renewing or ending a subscription or licence* (2), *Enrolling in benefits and handling a claim* (4), *Changing the HR/payroll system configuration* (2), *Screening a party against sanctions and export restrictions* (4), *Pursuing a claim against a supplier or other party* (1), *Resolving a workplace support request* (4), *Device from purchase to disposal* (6).
- Per the other teams' graphs: `pt:journey/outside-service-contracting` (1), `tech:journey/sandbox-lifecycle` (2).

## Specification

[`../specifications/corporate-vendor-management.feature`](../specifications/corporate-vendor-management.feature)

## Contract

[`../contracts/corporate-vendor-management.md`](../contracts/corporate-vendor-management.md) (draft). Cross-domain contract on the row Procurement to Disputes & claims (C-19): [`procurement-to-disputes-claims-contract-facts-for-a-vendor-claim`](../contracts/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim.md) (third open register, mgmt3-018). No context-map row carries anything between Procurement and Contract support (for the corporation's own vendors), Organizational well-being or Payroll & benefits.

## Open questions

1. Decided (Human Resources 18): benefits, well-being and outplacement providers are chosen in Organizational well-being, and Procurement sources, contracts and holds their contracts; providers are engaged in advance. Still open: how the day-to-day contact the context map gives Organizational well-being ("Benefits & wellness providers", two-way) and the contract held here divide the relationship.
2. What this capability does in the stage "Contracting with the providers": the stage names it beside corporate purchasing and renewal and licence tracking, and names no contract drafting or signature, which *Buying for the corporation* places in a stage of their own.
3. When a vendor relationship starts (choice, contract or first order). It ends with a decided exit (The Board, C-18); what is kept afterwards, and how Durion's data comes back, are not recorded.
4. What performance is measured against, how often it is reviewed, and what a review can lead to: nothing is recorded.
5. How the work on a vendor every product depends on is divided between this capability and shared vendor contract ownership (*Resolving a vendor performance issue*, stage 3, uses both). The billing provider's performance matters pass from Revenue collection & billing operations to Procurement (decisions-steward-survey.md, Shared Operations 8); which of the two capabilities takes them is not recorded.
6. The point at which a vendor issue becomes a claim. How the record reaches Disputes & claims is decided (The Board, C-19, 10 December 2026: the Corporate buyer hands over the contract facts on the row Procurement to Disputes & claims).
7. *Enrolling in benefits and handling a claim*, stage 4, uses this capability for a claim the provider has not settled. That matter is about one person; how it is handled without personal data entering Procurement is not recorded.
8. Whether the vendor record held here names people (a vendor's contact) and so carries personal data. Decided in part (The Board, C-02, fifth open register, 11 December 2026, draft): a vendor may be a sole trader, recorded by trading name only, and the privacy requirements apply to that vendor record (following bss4-054). Whether a vendor's contact is named stays open.
9. The Business Support row into Procurement carries contract drafting "for vendors every product depends on" only; whether Contract support's work on the corporation's own vendor contracts crosses on it is that contract's open question 2.
10. "Supplier" and "vendor" are used for the same parties.
