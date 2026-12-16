---
id: mgmt:catalog/capability/vendor-sourcing-and-selection
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.1
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries); corrected in approval round 5c (B3)"
graph_nodes: [mgmt:capability/vendor-sourcing-and-selection]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from review, "Who runs workplace technology and buys for the corporation?"; "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?")
  - ontologies/management/domain-models/context-map.md (Suppliers and Procurement; Technical Team and Procurement; Benefits & wellness providers and Organizational well-being)
  - ontologies/management/domain-models/journey-map.md (Choosing and renewing the benefits programme, stage 3; Buying for the corporation, stage 2; Managing a corporate vendor from selection to exit, stage 1; Screening a party against sanctions and export restrictions, stage 1)
  - ontologies/management/knowledge-graph/graph.yaml (capability, basis "proposal"; roles and journeys)
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/corporate-purchasing
  - mgmt:catalog/contract/benefits-programme-design
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 17)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 12)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 22)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 4)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4)
---

# Vendor sourcing and selection

Finds, compares and chooses suppliers for the corporation's needs from quotes and proposals.

## Where it sits

Procurement subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The graph records the capability on the basis of a proposal, not of the domain map's wording. The graph relates it to Compliance (Risk & Compliance) for "screening of the vendors under the trade-compliance programme". Placing the order with the chosen supplier is corporate purchasing; managing the vendor afterwards is corporate vendor management.

## Roles

- Accountable: Corporate buyer (`mgmt:role/corporate-buyer`).
- Contributing: Workplace technology planner (`mgmt:role/workplace-technology-planner`; requirements for the workplace technology being sourced); Chief technology officer (`mgmt:role/chief-technology-officer`; technical judgement on candidate suppliers of technology).
- In *Choosing and renewing the benefits programme*, stage 3, the Corporate buyer works beside the Well-being and safety coordinator (journey map).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can find suppliers and compare quotes and proposals; a role holder makes each choice because it commits the corporation.

## Starts when

A need of the corporation calls for a supplier to be chosen (*Buying for the corporation*, stage 2, after the confirmation of need and budget; trigger of *Managing a corporate vendor from selection to exit*: "A corporate need calls for a new vendor"). In `mgmt:journey/benefits-programme-renewal`, stage 3: providers are to be selected for the benefit plans, after the review of the current plans and the check of benefits obligations.

## Ends when

A supplier has been chosen for the need (graph description). The contract, the order and the vendor relationship are other capabilities (*Buying for the corporation*, stages 3 and 4; `mgmt:journey/benefits-programme-renewal`, stage 4).

## Exceptions

Settled by a recorded decision:

- The purchase is a Product Team's own. Its supplier is not chosen here: Product Teams place their own orders and manage their own vendors within their limits ([buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md), point 2).
- The vendor is one every product depends on (conflict 22; open point 4, decided 9 December 2026). The Technical Team recommends the vendor (build or buy, technical fit), and its choice binds on technical fit. Procurement confirms that the vendor checks (the supplier risk assessment and exit plan) are met and contracts with the vendor: it holds the contract and signs, and Legal drafts. Procurement's confirmation is of the checks, not of the Technical Team's choice. The supplier risk assessment and exit plan stay conditions of signing; a vendor that fails the checks returns to the Technical Team, and a failed check is the only reason for a return. Procurement may put another vendor to the Technical Team only as a candidate for Build-or-buy evaluation, not as a return (leftovers L4). No contract skips the vendor checks. "Selects" stays the verb for the corporation's own purchases, where Procurement does choose; this applies to vendors every product depends on, not to a Product Team's own vendor choices.
- The need is for something the corporation or more than one team uses (shared components, AI model accounts, security tests). It is bought here; the Technical Team's build-or-buy outcome is a recommendation, and a single team buys its own within its limits (decisions-steward-survey.md, Shared Operations 7). It fits the decision above as open question 9 records (conflict 22; open point 4).
- The vendor's security, privacy, supplier-risk and sanctions checks run during the vendor assessment and are conditions of signature. A failed check, or a contract left unsigned, returns the matter to selection, and nothing bought is integrated or added to the reusable set before signature (Shared Operations 6). A check records its result, not the underlying personal data (Shared Operations other 17). For a vendor contract, supplier risk is among the results Procurement records, and Signature routing checks only that the results that apply to that route are on record, without judging them; Legal does not judge them, and Enterprise risk does not assess individual vendors (conflict 12). The supplier risk condition covers the corporation's own purchases and the vendors every product depends on, and its result is produced in Procurement (`mgmt:capability/supplier-risk-and-exit-planning`). A Product Team's own vendor contract, within the team's limits, needs no Procurement result; Procurement Advisory gives the team supplier-risk guidance and a checklist on request, and the team makes and keeps its own result (open point 2).

Following from the capability's candidate mode (not a decision):

- The Corporate buyer has not approved the choice, or declines it: no supplier stands as chosen.

Not settled; each is an open question:

- No supplier answers, or no quote or proposal meets the need.
- Who chooses an outside expert provider of another domain not covered by a decision (insurers and brokers among them); benefits, well-being and outplacement providers, the outside auditor and counsel for disputes are chosen or instructed in their own subdomains (Human Resources 4 and 18; Strategy & Governance 8; Risk & Compliance 14).
- The need is withdrawn while suppliers are being compared.
- What a choice is measured against: no selection criteria are recorded.

## Rules it depends on

- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): points 1 and 2, and its open question on outside expert services of other domains.
- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft): what is sourced for workplace technology stays within those policies.
- [Benefit plans under federal law](../policies/benefit-plans-under-federal-law.md) (Management Team, draft; external constraint; US federal and Canada federal only). Linked for the benefits journey only: this capability states none of it, and whether choosing a benefits provider carries duties of its own is listed as evidence needed.
- "Personal data stays inside this domain" (Management context map, section 2, Human Resources). Recorded there, with no catalog entry: a need that comes from Human Resources reaches Procurement without facts about any person.
- The decision that the Technical Team recommends vendors every product depends on, its choice binding on technical fit, and Procurement confirms the vendor checks and contracts with the vendor (conflict 22; open point 4).
- The limits for outside buying (Governance; Management glossary, "Delegated limits"). Not yet defined, so no rule can be linked.

## Used by

- `mgmt:journey/benefits-programme-renewal`, stage 3, "Selection of providers and plans".
- Management journey map: *Buying for the corporation* (2), *Managing a corporate vendor from selection to exit* (1), *Running well-being programmes* (3), *Arranging the outside audit* (1), *Placing and renewing the corporation's insurance* (2), *Screening a party against sanctions and export restrictions* (1), *Gaining and keeping a certification* (2), *Introducing, running and retiring an internal system* (2), *Spending the Management Team's operating budget* (2).
- Per the other teams' graphs: `bss:journey/vendor-security-assessment` (5), `tech:journey/build-or-buy-decision` (4).

## Specification

[`../specifications/vendor-sourcing-and-selection.feature`](../specifications/vendor-sourcing-and-selection.feature)

## Contract

[`../contracts/vendor-sourcing-and-selection.md`](../contracts/vendor-sourcing-and-selection.md) (draft). No cross-domain contract: the rows that carry needs into Procurement and the supplier to Compliance for screening have no cross-domain contract yet.

## Open questions

1. Decided (Human Resources 4 and 18): the benefits provider is chosen in Organizational well-being; Procurement sources, contracts and holds the contract.
2. Whether every outside expert service another Management domain uses is sourced here (policy, open question 4). The journey maps propose it case by case; for insurers and brokers it is a recorded gap.
3. Decided (Shared Operations 6): sanctions screening, with the security, privacy and supplier-risk checks, runs during the vendor assessment and is a condition of signature. Still open: the law behind it is not in the RAG. The decision needs agreement from `bss-data-management-security`, `bss-procurement-advisory` and `bss-legal`.
4. Decided (Shared Operations 6): Business Support's vendor security requirements are checked during the vendor assessment, as a condition of signature. Where the assessment sits against this capability and supplier risk and exit planning is not recorded.
5. What a choice is measured against, how many quotes or proposals are needed, and whether a choice may be made from one supplier: nothing is recorded.
6. Whether the confirmation of need and budget (*Buying for the corporation*, stage 1) is required before sourcing starts, and whether the approval of the choice and the approval of the order (corporate purchasing) are one approval or two.
8. A supplier's contact is often a person. Whether quotes and proposals held here carry personal data is not recorded.
9. The Technical Team's journey *build or buy decision* uses this capability at stage 4, while the decision gives the selection of vendors every product depends on to the Technical Team: where a bought technical component that is not shared is sourced is not recorded. Shared Operations 7 now settles it by use: a component the corporation or more than one team uses is bought here, one team's own is bought by that team, and the build-or-buy outcome is a recommendation. Answered (conflict 22; open point 4): the Technical Team recommends it and its choice binds on technical fit; Procurement confirms that the vendor checks are met, holds the contract and signs, and Legal drafts.
10. "Supplier" and "vendor" are used for the same parties.
