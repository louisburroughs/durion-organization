---
id: mgmt:catalog/capability/corporate-purchasing
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/corporate-purchasing]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Payables; Governance; Decisions from review, who buys for the corporation)
  - ontologies/management/domain-models/context-map.md (Procurement to Payables; Procurement to Workplace technology & support; Suppliers and Procurement)
  - ontologies/management/domain-models/journey-map.md (Carrying out a collective separation; Buying for the corporation; Paying a supplier invoice)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys)
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 15)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations other 18)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 18)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 26)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-074)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-056)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-065)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 18)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-037, mgmt4-038)
---

# Corporate purchasing

Places the corporation's own orders, for example workplace devices and company software, and passes them on for payment.

## Where it sits

Procurement subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Payment for the purchases sits in Payables (Finance & Investor Relations); devices and software that are bought go to Workplace technology & support (graph edges of the capability).

## Roles

- Accountable: Corporate buyer (`mgmt:role/corporate-buyer`).
- Contributing: Workplace technology planner (`mgmt:role/workplace-technology-planner`; input on what to buy).
- In the journey *Carrying out a collective separation*, stage 7, the Corporate buyer works beside the Employment and separation officer and the Well-being and safety coordinator (journey map).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: AI can prepare and place orders, but committing the corporation's money needs a role holder's approval until buying limits are defined.

## Starts when

A Management Team subdomain, or the workplace technology plan, needs something bought for the corporation (trigger of `mgmt:journey/corporate-purchase`). In `mgmt:journey/collective-separation`, stage 7: an outside outplacement provider is needed for the people affected. The graph relates Outplacement support (`mgmt:capability/outplacement-support`, Employment & separation) to Procurement as "contracting of any outside outplacement provider".

## Ends when

The order is placed with the supplier and the purchase has been passed to Payables for payment (graph description; context map, "Purchases for payment"). Receipt of what was ordered, its registration and the payment itself are other capabilities (`mgmt:journey/corporate-purchase`, stages 5 and 6).

## Exceptions

Settled by a recorded decision:

- The purchase is a Product Team's own. It is not placed here: Product Teams place their own orders within their limits ([buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md), point 2).
- The purchase is the Business Support Team's own. It is not corporate buying: that team places its own orders and confirms them against its operating budget, as a Product Team does, and Payables pays (Business Support decisions, Team Management 12).
- The purchase is for something the corporation or more than one team uses (shared components, AI model accounts, security tests). It is placed here, and the Technical Team's build-or-buy outcome is a recommendation (decisions-steward-survey.md, Shared Operations 7; Product Team decisions, Go-to-Market 18).
- The supplier has not cleared the security, privacy and sanctions checks. The purchase waits on them, and Payables pays only a purchase that has cleared them: the clearance travels with the purchase for payment (Finance & Investor Relations other 18).
- Benefits, well-being and outplacement providers are chosen in Organizational well-being and sourced, contracted and held here; they are engaged in advance, not at a departure (Human Resources 4 and 18).
- Outside counsel for a dispute or an inquiry is instructed by Disputes & claims and engaged through this capability (Risk & Compliance 14).
- The outside investigator of fraud that implicates the Financial controller is engaged through this capability, as a purchase of an outside service, before Compliance instructs it (`mgmt:capability/controller-fraud-outside-investigation`; Procurement's Suppliers row; open register mgmt-065).
- Financing counsel (for financing documents and offering filings) is engaged through this capability as a purchase of an outside service, instructed by one Finance & Investor Relations subdomain, named and recorded for each engagement (conflict 26; open point 5). Finance & Investor Relations decides what counsel is needed and instructs; Procurement does not choose the legal strategy or see privileged content. The vendor checks apply in proportion, and an urgent engagement is not gated. Business Support's Legal supports the engagement terms. Risk & Compliance 14 is unchanged; a financing that becomes a dispute or inquiry passes to Disputes & claims, and Compliance leads regulator inquiries.
- Which Finance & Investor Relations subdomain instructs financing counsel is decided by the matter (open point 5, 9 December 2026): New investor relations for a raise from new investors, Capital planning for a credit facility or other planned capital with no investor audience, Existing investor relations for matters with existing shareholders. Finance & Investor Relations decides which applies; a matter that spans two still has one named instructing subdomain, recorded on the engagement. The engagement always goes through this capability; Legal advises and does not instruct. A financing that becomes a dispute is handed to Disputes & claims; one that becomes a regulator inquiry is led by Compliance, with the instructing subdomain supplying facts and records.
- The engagement itself (letter, fees, orders and invoices with financing counsel) stays on Procurement's existing Suppliers row; no Procurement row to External legal counsel is added. Instructions on the financing go from the one named instructing subdomain to External legal counsel, and advice, drafts and filings come back to it, on that subdomain's own two-way link through the anti-corruption layer, not through Procurement. In stage 5 of `mgmt:journey/capital-raise` the Corporate buyer (`mgmt:role/corporate-buyer`) is the role for the engagement; Legal advises on request through `bss:role/regulatory-advisor` (decided 9 December 2026, leftover L5). Which role instructs for Capital planning and Existing investor relations, and whether `mgmt:capability/outside-counsel-instruction` is widened beyond disputes, stay open for Finance & Investor Relations; the overlap with Governance's transaction row is parked for `mgmt-strategy-governance`.
- The outside auditor is chosen in Governance and ordered here (Strategy & Governance 8).
- No recorded capital decision covers the purchase. It waits: routine spending needs a decision recorded in Team budget & profit-share allocation, and larger items the board's decision through Board reporting (Shared Operations 9). The line between them is The Board's (open register 3, P-39, draft): spending outside the board-approved annual budget, a single commitment above 5% of the annual operating budget, or a commitment longer than 12 months goes to the board; an item in the approved budget is routine.
- Financing counsel is instructed, for New investor relations and Existing investor relations, by the Investor relations officer, and for Capital planning by the Treasurer (open register 3, R-14); the outside party is the Outside financing counsel role (R-19), not yet a graph node.
- What was ordered has not been confirmed as received by the requester. It is not payable: the requester confirms receipt before payment, and invoice matching stays in Payables (Shared Operations 9).
- A licence a joiner needs is missing. Joiner and leaver setup starts a corporate purchase and waits for it (Shared Operations 13).
- The supplier's security, privacy, supplier-risk or sanctions check has failed, or the contract is unsigned. The purchase returns to selection (Shared Operations 6).
- When AI works with no person present, a person confirms each payment or other effect that reaches outside; otherwise AI acts within the limits of the approved offering (Shared Operations 15).
- The team limit for outside buying (P-31) is asked about. It does not apply: the team limits of P-31 do not apply to purchases for the corporation, and P-39 sets when such a purchase goes to the board. A purchase for the corporation is one charged to the corporate lines of the board-approved annual budget. A purchase the Management Team makes as a team, for its own working needs and from its own team budget, is bound by P-31 as for every team (P-05) (fourth open register, mgmt4-037, draft).
- The Corporate buyer's approval of the order stays beside the recorded capital decision: the capital decision allows the spending; the approval accepts the order and the supplier (fourth open register, mgmt4-038, draft).

Following from the capability's candidate mode (not a decision):

- The Corporate buyer has not approved the order, or declines it: no order is placed and no money is committed.

Not settled; each is an open question:

- The purchase needs a contract and a signature first, and the delegated signature limits are not defined.
- The supplier does not confirm the order or cannot deliver.
- The need is withdrawn after the order is placed.

## Rules it depends on

- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft).
- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md), point 3 (Management Team, draft): devices and software are bought through Procurement.
- [Portfolio capital is planned apart from the corporation's own capital spending](../policies/portfolio-capital-apart-from-corporate-own-spending.md) (Management Team, draft): where the money for a corporate purchase is planned and approved.
- "Personal data stays inside this domain" (Management context map, section 2, Human Resources). Recorded there, with no catalog entry: a need that comes from Human Resources reaches Procurement without facts about any person.
- The limits for outside buying and delegated contract signature (Governance; Management glossary, "Delegated limits"). P-31's team limit does not apply to a purchase for the corporation (mgmt4-037); the signature limit has no catalog entry, so no rule can be linked.

## Used by

- `mgmt:journey/collective-separation`, stage 7, "Outplacement and well-being support".
- `mgmt:journey/corporate-purchase`, stage 4, "Order placement".
- `mgmt:journey/supplier-invoice-to-payment`, stage 1, "Purchase within limits".
- Also, per the Management graph: `benefits-programme-renewal` (4), `well-being-programme-cycle` (3), `insurance-programme-renewal` (2), `lawsuit-defence` (5), `certification-and-external-audit` (2), `workplace-joiner-equipping` (2), `lost-or-stolen-device` (4), `outside-audit-cycle` (1), `mgmt-team-spending` (2), `mgmt-corporate-capital-spending` (5). Per the Business Support journey map: the purchase of a coaching service (stage 3; whether the buyer is the requesting team or the corporation is a recorded gap).

## Specification

[`../specifications/corporate-purchasing.feature`](../specifications/corporate-purchasing.feature)

## Contract

[`../contracts/corporate-purchasing.md`](../contracts/corporate-purchasing.md) (draft). Cross-domain: [`../contracts/procurement-to-payables-purchases-for-payment.md`](../contracts/procurement-to-payables-purchases-for-payment.md) (draft).

## Open questions

1. Who approves an order. The graph's candidate mode has a role holder approve each order "until buying limits are defined", and the candidate owner is the Corporate buyer. The journey *Buying for the corporation* puts the confirmation of need and budget with the Management Team budget steward, in Team budget & profit-share allocation, before the order. Shared Operations 9 now requires a recorded capital decision before buying (Team budget & profit-share allocation for routine spending, the board through Board reporting for larger items). Where the line between routine and larger spending falls is decided (open register 3, P-39). Decided (fourth open register, mgmt4-038): the Corporate buyer's approval of the order remains beside the capital decision; the capital decision allows the spending, and this approval accepts the order and the supplier. The confirmation of need and budget from Team budget & profit-share allocation no longer applies to the Management Team's own team purchase: that purchase is recorded in Team spending decisions and paid through Team purchase payment, not placed here (fifth open register, mgmt5-005).
2. Decided (Human Resources 18): the outplacement provider is chosen in Organizational well-being and engaged in advance, its contract held here; in the collective separation journey, stage 7 uses the arrangement already in place. Whether stage 7 still needs an order for each separation is not recorded.
3. Outplacement support (`mgmt:capability/outplacement-support`) is a candidate third-party capability in which "a role holder approves the arrangement for each departure". How that approval and the approval of the order relate is not recorded: they sit in two domains and have two candidate owners.
4. Rows now carry needs into Procurement from Organizational well-being, Employment & separation (the outside investigator), Disputes & claims, Governance, Team budget & profit-share allocation and the three Finance & Investor Relations subdomains. Decided since (fifth open register, mgmt5-017, R-02): the engagement of the outside employee relations investigator, as a corporate purchase, on a new row "Employment & separation | Procurement", starting at stage 2 of `mgmt:journey/management-member-complaint-investigation` when every holder of `mgmt:role/employee-relations-investigator` is the subject of the complaint or named in it; the findings go to the deciding role only, never through Procurement.
5. Decided (fourth open register, mgmt4-037; closes conflict C22): P-31's team limit does not bind the corporation's own purchases; P-39 governs them. A purchase the Management Team makes as a team is bound by P-31 (P-05). Decided (fifth open register, mgmt5-005, option A): such a team purchase is recorded here, in Team spending decisions (`mgmt:capability/team-spending-decisions`), and paid through Team purchase payment (`mgmt:capability/team-purchase-payment`, Payables), as every team's own purchase; Corporate purchasing does not record it. Above the P-31 limit it goes to `above-limit-purchase-decision` (P-05). The row from Team spending decisions to Procurement stays for corporate capital spending only.
6. Decided (Shared Operations 6): the vendor checks, sanctions screening among them, run during the vendor assessment and are conditions of signature; they are made in vendor sourcing and selection, not before every order. The law behind the screening is not in the RAG (US federal first, then Canada).
7. What follows when the supplier does not confirm or deliver, or when the need is withdrawn after the order is placed: no rule is recorded.
8. Decided (Shared Operations 9): the requester confirms receipt before payment, and invoice matching stays in Payables. How the requester's confirmation reaches Payables is decided (9 December 2026, mgmt-074): one row to Payables, "Confirmation of receipt before an invoice is payable", from each Management subdomain that raises a corporate purchase (Workplace technology & support, Organizational well-being, Disputes & claims and Governance; a subdomain that later raises purchases is added to the row). The cross-domain contract with Payables is `mgmt-finance-investor-relations`'s side as well. Also decided (9 December 2026): the engagement of outside counsel for a financing, instructed by the one Finance & Investor Relations subdomain named and recorded for the engagement (New investor relations, Capital planning or Existing investor relations; open point 5, replacing mgmt-056 on who instructs), and of the outside investigator of a fraud that implicates the Financial controller, which Compliance instructs through `mgmt:capability/controller-fraud-outside-investigation` (mgmt-065), run here, on Procurement's Suppliers row.
9. The maps use "supplier" (context map, Payables) and "vendor" (domain map, Procurement) for the same parties; neither is in a glossary.
10. The secondary mode (deterministic) is not described by any source: which orders, if any, could be placed by rule once limits are defined.
