---
id: mgmt:catalog/contract/shared-vendor-contract-ownership
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/shared-vendor-contract-ownership
graph_nodes: [mgmt:capability/shared-vendor-contract-ownership]
sources:
  - mgmt:catalog/capability/shared-vendor-contract-ownership
  - mgmt:catalog/specification/shared-vendor-contract-ownership
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - bss:catalog/contract/contract-support-to-procurement-contract-drafting-for-shared-vendors
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 19)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 22)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 4)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-055)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-085)
  - ontologies/management/domain-models/reviews/open-register-2/register-management.md (mgmt2-051)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-19)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-018, mgmt3-037)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-16, bss4-070, C13)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-027, mgmt5-028)
---

# Shared vendor contract ownership: capability contract

Promises every Product Team, and the subdomains that work with a vendor every product depends on, that the signed contract with that vendor is held in Procurement and the relationship owned there, and that holding it selects no vendor, drafts and signs nothing, and takes over neither the running of the vendor's service nor a team's own vendors.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The selection of the vendor | Which vendor every product is to depend on | Component sourcing (build or buy), Technical Team (context map, "Selection of vendors every product depends on") | no | always |
| The signed contract | The contract with the vendor, signed by whoever holds the authority to sign it | *Proposed:* Open: signature sits in Business Support's Contract support within the delegated limits and in Governance above them (*Contract from request to signature*, stage 7); no context-map row carries the signed copy to Procurement (open question 1) | *Proposed:* Open: yes where a named signatory is a person (entry, open question 9) | always |
| The technical judgement on the vendor's fit | A judgement on the vendor's fit for every product | Chief technology officer (graph, contributing role) | no | *Proposed:* Open: when it is asked for is not recorded |
| Experience of the vendor's service | How the vendor's service runs day to day | For the billing provider, Revenue collection & billing operations, whose performance matters pass to Procurement (Shared Operations 8); *Proposed:* inside a product, the Product Team's DevOps (graph edges) | no | for the billing provider, when a performance matter arises, on the row Revenue collection & billing operations to Procurement, "Billing provider performance matters" |
| The vendor checks | That the security, privacy, supplier-risk and sanctions checks were made while vendors were assessed, and passed; the result only, not the underlying personal data | Supplier risk and exit planning (same subdomain); Business Support's vendor security and Compliance's sanctions screening | no | always, before signature (Shared Operations 6) |
| The exit decision | That the Management Team has decided by consensus to exit the vendor, after Enterprise risk checked the continuity plan (Shared Operations 5) | Consensus decisions & escalation (Team Management) | no | before the contract ends (guarantee 8) |
| That a second team uses a provider, or asks to use it, for the same kind of service | Use: a payment record that carries the vendor and the kind of service | Payables, on the existing row Payables to Procurement (Shared Operations 8); if the payment record does not carry the vendor and the kind of service, use is reported on the request row (fifth open register, mgmt5-027 (a)). A request to use a provider not yet paid for does not pass through Payables | no | to list a shared vendor (guarantee 16) |
| That every product has switched or has an agreed fallback | For a replacement: that each product has switched to the new vendor or has an agreed fallback (Architecture & Standards 15) | Shared services management (Mandatory cross-team change coordination, same domain), which tracks each team's progress | no | for a replacement, before the old contract ends (guarantee 12) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| That the contract is held | That a signed contract with the vendor is held in Procurement and the relationship owned there | Corporate buyer; the subdomains that work with the vendor | no |
| *Proposed.* The contract with a vendor every product depends on | Context-map wording. Open: what of the contract the teams receive (entry, open question 5) | Product Teams, Purchasing & outside services (context map, "Contracts with vendors every product depends on", out to the team) | no |
| Contract facts for a vendor claim | The contract, its terms and the record of the issue a claim against the vendor rests on, when a vendor issue becomes a claim (The Board, C-19) | Disputes & claims, on the context-map row Procurement to Disputes & claims, "Contract facts for a vendor claim", under [`procurement-to-disputes-claims-contract-facts-for-a-vendor-claim`](procurement-to-disputes-claims-contract-facts-for-a-vendor-claim.md) (mgmt3-018) | *Proposed:* Open, as for the signed contract; never a fact about an employee |
| That the contract is not held here | That the contract put to Procurement is a team's own, or is not signed | Whoever put it to Procurement | no |
| That the contract has ended | That the contract with a shared vendor has ended, after the exit decision and, for a replacement, once every product has switched or has an agreed fallback (guarantees 8 and 12) | Corporate buyer. *Proposed:* Open: whether the Product Teams are told on the row "Contracts with vendors every product depends on" | no |
| The list of shared vendors | Which vendors are shared, for teams to consider first; not binding on them (Finance 13). A provider is "used across teams" when it is on this list (The Board, P-16, fourth open register) | Product Teams, Purchasing & outside services, on the row "Contracts with vendors every product depends on, and the published list of shared vendors" (context map, Product Teams). Read by Business Support's Sourcing & purchasing advice, which decides nothing on it, on the row "Procurement's published list of shared vendors" (P-16). Each listing goes out as `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed`: the vendor and the kind of service, no personal data (fifth open register, mgmt5-028). Also to the Technical Team's Component sourcing, on the row "Procurement's published list of shared vendors" (fifth open register, mgmt5-028) | no |
| An account under a shared AI model provider contract | That a team has its own account under the shared contract (AI & Agent Engineering 7) | The team that uses the provider, the Technical Team included for its sandboxes. The Technical Team on the row "AI model provider selection in; the provider account under the shared contract out". *Proposed:* Open: no row carries it to the other teams | no |

## Preconditions

1. The vendor is one every product depends on, was recommended by the Technical Team's Component sourcing, whose choice binds on technical fit; confirming the vendor checks, holding the contract and signing sit in Procurement, and drafting sits in Business Support's Legal (conflict 22; open point 4; the supplier risk assessment and exit plan stay conditions of signing; "A signed contract with a vendor every product depends on is held in Procurement"). Open: what makes a vendor one every product depends on (entry, open question 2).
2. The contract has been signed by whoever holds the authority to sign it ("A signed contract with a vendor every product depends on is held in Procurement"; "A contract that is not signed is not held as a signed contract"; outcome of *Contract from request to signature*).
3. The vendor's security, privacy, supplier-risk and sanctions checks passed before signature (Shared Operations 6; "A vendor whose checks failed is not contracted").

## Guarantees

1. A signed contract with a vendor every product depends on is held in Procurement, and the relationship with the vendor is owned there ("A signed contract with a vendor every product depends on is held in Procurement").
2. A contract that is not signed by whoever holds the authority is never held as a signed contract ("A contract that is not signed is not held as a signed contract").
3. *Proposed.* Holding the contract selects no vendor, drafts no contract and signs nothing: the recommendation and technical evaluation stay in the Technical Team's Component sourcing, Procurement's confirmation of the vendor checks, which is not a confirmation of the Technical Team's choice, is made in vendor sourcing and selection (conflict 22; open point 4), and drafting is in Business Support's Contract support ("Holding the contract selects no vendor and drafts no contract").
4. For the billing provider, the configuration and data of the standard billing service stay in Revenue collection & billing operations and staff accounts and access to the provider's console stay in Workplace technology & support; only the vendor relationship and the contract are here ("The billing provider's contract is held apart from the running of the billing service").
5. A Product Team's own vendor contract is never held here ("A Product Team's own vendor contract is not held in Procurement").
6. The contract is made known to the Product Teams on the row "Contracts with vendors every product depends on" (context map; no scenario, because what they receive is open).
7. A vendor whose checks failed, or whose contract is unsigned, is not held as contracted; the matter returns to the Technical Team, with the failed check and why, nothing being contracted meanwhile (leftover L4; "A vendor whose checks failed is not contracted"; Shared Operations 6).
8. The contract stays held until the Management Team has decided an exit by consensus, after Enterprise risk has checked the continuity plan ("The contract stays held until an exit is decided"; Shared Operations 5).
9. The contract for anything used across teams is bought and held in Procurement; a provider account or vendor one Product Team uses alone stays that team's own (Procurement Advisory 4; Shared Operations 7).
10. For an AI model provider used across teams, one shared contract is held here and each team has its own account under it; the Technical Team selects the provider, and which products depend on which model is recorded in the Technical Team's recommendation and adoption register, not here (AI & Agent Engineering 7; Coaching & Advice 19; "An AI model provider is held under one shared contract with an account per team").
11. Which vendors are shared is published from Procurement; a team considers them first but is not bound to them; a product's end leaves a shared vendor's contract untouched (Finance 13; "A product's end leaves a shared vendor's contract untouched").
12. When a shared vendor is replaced, the new contract is signed before any switch-over, and the old contract ends only when every product has switched or has an agreed fallback (Architecture & Standards 15; "The old contract ends only when every product has switched").
13. A vendor that passes the checks but will not sign on acceptable terms is not a failed check: "returned: terms not agreed" is recorded in Procurement, nothing is contracted meanwhile, the return goes to the Technical Team on the same existing row as a failed check, and the recommendation stands as "returned" until Build-or-buy evaluation confirms or changes it (mgmt-055; "A vendor that will not sign on acceptable terms is returned to the Technical Team").
14. A team holds no separate contract with a shared vendor for what the shared contract covers and orders under it through Procurement; a team's purchase from another vendor, or of what the shared contract does not cover, stays its own within its limits; ordering under the shared contract adds no approval gate on the team's purchase; a team's own purchase of a recommended component is recorded as an adoption in the Technical Team's register (pt-085; "A team orders under the shared contract").
15. When an issue with a shared vendor becomes a claim, the Corporate buyer hands the contract facts (the contract, its terms and the record of the issue) to Disputes & claims; nothing about the claim is decided in Procurement (The Board, C-19, 10 December 2026; Risk & Compliance 13 and 14; "Contract facts for a shared vendor's claim go to Disputes & claims").
16. A provider is "used across teams" when it is on Procurement's published list of shared vendors. A provider is added to the list in Procurement once a second team (of any Durion team) uses it or asks to use it for the same kind of service. Until then the first team's account stays its own, bought within its outside-buying limit (P-07) (The Board, P-16, bss4-070, fourth open register, draft; closes conflict C13; "A provider joins the list of shared vendors when a second team uses it or asks to").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A contract is to be held and no vendor has been selected in the Technical Team's Component sourcing | `mgmt.not-ready.shared-vendor-not-selected` | Nothing is held | Has the vendor selected in Component sourcing |
| A contract is filed as signed and nobody holding the authority has signed it | `mgmt.not-ready.shared-vendor-contract-not-signed` | It is not held as a signed contract (guarantee 2) | Takes the contract to signature under the signature rule |
| The contract is a Product Team's own vendor's | `mgmt.not-permitted.team-own-vendor-contract` | It is not held in Procurement (guarantee 5) | The Product Team keeps it in its own vendor management |
| *Proposed.* The capability is asked to select a vendor, draft or sign a contract, configure the billing service or give access to the provider's console | `mgmt.not-permitted.contract-ownership-does-not-select-draft-or-run` | Nothing is selected, drafted, signed, configured or granted here (guarantees 3 and 4) | Takes the request to the subdomain where it sits |
| A contract with a shared vendor is asked for and none is held | `mgmt.not-found.shared-vendor-contract-not-held` | Nothing is returned as a contract in force | Checks whether the vendor is a shared vendor and whether its contract was signed |
| *Proposed.* It is needed whether a vendor is one every product depends on, and no rule says | `mgmt.undecided.shared-vendor-not-defined` | Open | Stops and raises the open question (entry, open question 2) |
| *Proposed.* It is needed which register holds the signed copy, or whether it is also a corporate record | `mgmt.undecided.shared-vendor-contract-register` | The contract stays held in Procurement (guarantee 1) | Stops and raises the open question (entry, open question 3) |
| *Proposed.* It is needed who signs a contract Procurement holds, or whether the delegated limits apply | `mgmt.undecided.purchase-contract-and-signature` | Open | Stops and raises the open question |
| *Proposed.* It is needed what of the contract the Product Teams receive | `mgmt.undecided.shared-vendor-contract-content-for-teams` | Open | Stops and raises the open question (entry, open question 5) |
| The vendor is to be exited and the Management Team has not decided the exit | `mgmt.not-ready.vendor-exit-not-decided` | The contract stays held (guarantee 8) | Takes the exit to the Management Team's consensus, after Enterprise risk checks the continuity plan |
| The old contract of a replaced shared vendor is to end while a product has neither switched to the new vendor nor an agreed fallback | `mgmt.not-ready.products-not-switched-to-replacement` (new; mgmt2-051) | The old contract stays held (guarantee 12) | Waits until every product has switched or has an agreed fallback |
| *Proposed.* The vendor is to be exited and it is needed how Durion's data comes back | `mgmt.undecided.vendor-exit-data-return` (existing) | The contract stays held | Stops and raises the open question |
| A contract is to be held for a vendor whose checks failed or were not made | `mgmt.not-ready.vendor-checks-not-passed` | Nothing is held as contracted (guarantee 7) | Returns the vendor to the Technical Team, naming the failed check and why |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement` (points 1 and 2): guarantees 1 and 5 and the first not-permitted error.
- Management domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?" (no catalog entry): precondition 1, guarantees 1 and 3.
- Management domain map, Decisions from review, "Is the standard billing service part of the finance system?" (no catalog entry): guarantee 4.
- `mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance`, `mgmt:catalog/policy/signing-authority-kept-in-governance` and `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`: precondition 2 and guarantee 2 (this capability signs nothing).

## Related capabilities

Edges to other capabilities of `bss:journey/contract-request-to-signature` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Signature routing (`bss:capability/signature-routing`) | precedes | Shared vendor contract ownership | Stage 7 (signature) before stage 8 (filing). Precondition 2 holds because one of two capabilities produced the signature, so `precedes` and not `requires` is reported for each |
| Above-limit contract signature (`mgmt:capability/above-limit-contract-signature`) | precedes | Shared vendor contract ownership | The same, for a contract above the delegated limits |

Both edges start at the other capability; they are reported in this run's notes so that they are not lost. Corporate records keeping (`mgmt:capability/corporate-records-keeping`) is in the same stage; no source shows whether one contract is filed in both, so no edge is reported (entry, open question 3). Contract drafting (`bss:capability/contract-drafting`) relates to this capability through the cross-domain contract below, not through an order of this journey that a source states.

## Links

- Capability entry: [`../capabilities/shared-vendor-contract-ownership.md`](../capabilities/shared-vendor-contract-ownership.md)
- Specification: [`../specifications/shared-vendor-contract-ownership.feature`](../specifications/shared-vendor-contract-ownership.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md), [`../policies/contracts-above-delegated-limits-signed-in-governance.md`](../policies/contracts-above-delegated-limits-signed-in-governance.md), [`../policies/signing-authority-kept-in-governance.md`](../policies/signing-authority-kept-in-governance.md)
- Decisions: Management domain map, Decisions from review: "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"; "Is the standard billing service part of the finance system?"; "Who runs workplace technology and buys for the corporation?"
- Cross-domain contracts it relies on: [`procurement-to-purchasing-outside-services-contracts-with-shared-vendors`](procurement-to-purchasing-outside-services-contracts-with-shared-vendors.md) (this side owns what is exposed); Business Support's [`contract-support-to-procurement-contract-drafting-for-shared-vendors`](../../../business-support/knowledge-catalog/contracts/contract-support-to-procurement-contract-drafting-for-shared-vendors.md). The Technical Team's row "Selection of vendors every product depends on" has no contract yet; the Technical Team owns what it exposes.

## Open questions

1. No context-map row carries the signed copy from signature (Contract support, or Governance above the limits) to Procurement. The only Business Support row into Procurement carries drafting.
2. The contract facts reach Disputes & claims on the row Procurement to Disputes & claims (The Board, C-19, 10 December 2026; guarantee 15), under [`procurement-to-disputes-claims-contract-facts-for-a-vendor-claim`](procurement-to-disputes-claims-contract-facts-for-a-vendor-claim.md) (third open register, mgmt3-018). The point at which a vendor issue becomes a claim is not recorded.
3. Guarantee 6 says only that the contract is made known: what the Product Teams receive is open, and so is whether the receiving subdomain is Purchasing & outside services (Product Team context map) or DevOps (graph edge).
4. Which register holds the signed copy, and how this capability relates to Corporate records keeping in the same stage (entry, open question 3).
5. How the work on one shared vendor is divided between this capability, corporate vendor management and supplier risk and exit planning (entry, open question 8).
6. The contract covers the filing, the standing ownership and the hand-over of contract facts for a claim (guarantee 15). Escalation with a shared vendor is decided by Management Team consensus, prepared by the Corporate buyer with the CTO taking part (C-18 extended by the third open register, mgmt3-037; the CTO's part awaits `durion-cto`'s consent); it is recorded in corporate vendor management (`record-vendor-escalation`). A shared vendor's exit stays with Shared Operations 5. For termination, only the order on a replacement is decided (guarantee 12); the end of the contract is recorded by the operation `record-shared-vendor-contract-end`, and `mgmt.not-ready.products-not-switched-to-replacement` names an end asked for while a product has neither switched nor an agreed fallback (open register 2, mgmt2-051).
7. What makes a provider "used across teams", and when it joins the list, is decided (The Board, P-16, fourth open register; guarantee 16). The list goes to Product Teams on the row "Contracts with vendors every product depends on, and the published list of shared vendors". Decided since (fifth open register): use reaches Procurement from Payables on the existing row, only where the payment record carries the vendor and the kind of service, otherwise on the request row (mgmt5-027 (a)); the listing emits `shared-vendor-listed` to the Product Teams and to Sourcing & purchasing advice (mgmt5-028). The list also goes to the Technical Team's Component sourcing, on the row "Procurement's published list of shared vendors" (fifth open register, mgmt5-028). Still open: the row for a non-Product team's request to use a provider not yet paid for (X15: no row until a decision names team, subdomain and pattern); whether the payment record carries the kind of service (`mgmt-finance-investor-relations` to confirm); and the row for the per-team AI model provider accounts (guarantee 10).
