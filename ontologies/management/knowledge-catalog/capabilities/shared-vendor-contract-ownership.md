---
id: mgmt:catalog/capability/shared-vendor-contract-ownership
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/shared-vendor-contract-ownership]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Procurement; Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"; "Is the standard billing service part of the finance system?"; "Who runs workplace technology and buys for the corporation?")
  - ontologies/management/domain-models/context-map.md (Product Teams and Procurement; Business Support Team and Procurement; Technical Team and Procurement; Suppliers and Procurement)
  - ontologies/management/domain-models/journey-map.md (Contracting a vendor every product depends on; Exiting or replacing a critical vendor; Resolving a vendor performance issue)
  - ontologies/business-support/domain-models/journey-map.md (Contract from request to signature, stage 8)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - bss:catalog/contract/contract-support-to-procurement-contract-drafting-for-shared-vendors
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 19)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 15)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 13)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 4)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-055)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-085)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-073)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-16, bss4-070)
---

# Shared vendor contract ownership

Holds the contract and owns the relationship with each vendor that every product depends on, such as the billing provider.

## Where it sits

Procurement subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) Recorded decision: Procurement holds the contract and owns the relationship with a vendor every product depends on, including supplier risk and exit planning; the Technical Team keeps selecting the vendor and Business Support's Legal drafts (Management domain map, Decisions from review).

Procurement buys and holds the contract for anything the corporation or more than one team uses, such as shared components, AI model accounts and security tests; the Technical Team's build-or-buy outcome is a recommendation, and a single team buys its own within its limits (decisions-steward-survey.md, Shared Operations 7; Business Support decisions, Procurement Advisory 4). Billing provider performance matters pass to Procurement (Shared Operations 8).

Procurement publishes which vendors are shared and holds their contracts; a team considers shared vendors first but is not bound to them, and a product's end leaves shared vendors untouched (Product Team decisions, Finance 13). A provider is "used across teams" when it is on Procurement's published list of shared vendors; Procurement adds a provider once a second team (of any Durion team) uses it or asks to use it for the same kind of service, and until then the first team's account stays its own, within its outside-buying limit (The Board, P-16, fourth open register, draft).

For an AI model provider, Procurement holds a shared contract with the provider for the corporation, and each team, the Technical Team included for its sandboxes, has its own account under it; the Technical Team keeps selecting the provider (Technical decisions, AI & Agent Engineering 7; Business Support decisions, Coaching & Advice 19). A provider account one Product Team uses alone is that team's own, within its limits (Procurement Advisory 4). Which products depend on which model is recorded in the Technical Team's recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`), not here (Coaching & Advice 19).

What sits elsewhere, by the graph edges of the capability and the same decisions:

- Selection of the vendor: Component sourcing (build or buy), Technical Team.
- Drafting of the vendor contract: Contract support, Business Support Team.
- For the billing provider: the configuration and data of the standard billing service, and day-to-day work with the provider, sit in Revenue collection & billing operations; staff accounts and access to the provider's console sit in Workplace technology & support (decision "Is the standard billing service part of the finance system?"). The provider's performance matters pass from Revenue collection & billing operations to Procurement (Shared Operations 8).
- Running of the vendor's service inside a product: the Product Team's DevOps.
- A claim against a shared vendor: Disputes & claims, with the contract facts supplied from here.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Corporate buyer (`mgmt:role/corporate-buyer`).
- Contributing: Chief technology officer (`mgmt:role/chief-technology-officer`; technical judgement on the shared vendor's fit for every product); Workplace technology administrator (`mgmt:role/workplace-technology-administrator`; staff accounts and access to the billing provider's console).

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: every product depends on these vendors, so a person must hold the relationship and answer for the contract, with AI support.

## Starts when

A contract with a vendor every product depends on has been signed by whoever holds the authority to sign it, and the signed copy is to be filed (`bss:journey/contract-request-to-signature`, stage 8, "Filing of the signed contract"; *Contracting a vendor every product depends on*, stage 5, after the signature in stage 4).

## Ends when

Open as a whole. For the filing: the signed contract is held in Procurement and the relationship with the vendor is owned there (outcome of *Contracting a vendor every product depends on*: "A signed contract held by Procurement, with relationship, billing-console access and day-to-day work assigned"). The relationship itself continues until the vendor is exited (*Exiting or replacing a critical vendor*, stage 6, "Contract termination and data return"); what ends the holding of a closed contract is not recorded.

## Exceptions

Settled by a recorded decision:

- The vendor is a Product Team's own. Its contract is not held here: Product Teams manage their own vendors within their limits ([buying for the corporation sits in Procurement](../policies/corporate-buying-sits-in-procurement.md), point 2).
- The capability is asked to choose the vendor on technical fit or to draft the contract. Neither is done here: the Technical Team recommends the vendor and its choice binds on technical fit, and Business Support's Legal drafts. Procurement confirms that the vendor checks are met, holds the contract and signs; its confirmation is of the checks, not of the Technical Team's choice, and a vendor that fails them returns to the Technical Team with the failed check and why, nothing being contracted meanwhile; its recommendation stands as "returned: checks failed" until Build-or-buy evaluation confirms it or approves a changed one (open point 4; leftover L4).
- The capability is asked to configure the standard billing service, to hold its data, or to give staff access to the provider's console. None is done here (decision on the standard billing service).

- The vendor's security, privacy, supplier-risk or sanctions check has failed, or the contract is unsigned: for a vendor every product depends on the matter returns to the Technical Team (a failed check, with the check and why; leftover L4), and nothing is integrated or added to the reusable set before signature (Shared Operations 6).
- The vendor passes the checks but will not sign on terms the corporation can accept (decided 9 December 2026, mgmt-055): this is not a failed check. Procurement records "returned: terms not agreed" (through `record-vendor-return` of supplier risk and exit planning), the return goes to the Technical Team on the same existing row as a failed check, nothing is contracted meanwhile, and the Technical Team's recommendation stands as "returned" until Build-or-buy evaluation confirms or changes it (`tech:capability/shared-vendor-selection` re-recommends).
- A team asks to hold a separate contract with, or order outside, a shared vendor's contract (decided 9 December 2026, pt-085): a team holds no separate contract with the shared vendor for what the shared contract covers and orders under it through Procurement; a team's purchase from another vendor, or of what the shared contract does not cover, stays its own within its limits; a team's own purchase of a component Durion has recommended is recorded as an adoption in `recommendation-and-adoption-register`. Ordering under the shared contract adds no approval gate on the team's purchase.
- The vendor is to be exited: the Management Team decides by consensus, after Enterprise risk has checked the continuity plan; the contract stays held until that decision (Shared Operations 5).
- A shared vendor is being replaced: the new contract is signed before any switch-over, and the old one ends only when every product has switched or has an agreed fallback; each team approves its own release by consensus (Technical decisions, Architecture & Standards 15).
- A product ends: its end leaves the shared vendors' contracts untouched (Finance 13).

Following from the journey's outcome (not a decision of its own):

- The contract is not signed by the authorised signer. It is not held as a signed contract.

Not settled; each is an open question:

- What makes a vendor one "every product depends on".
- The vendor fails to perform, and the point at which that becomes a claim. Once it is one, the Corporate buyer hands the contract facts to Disputes & claims (The Board, C-19, 10 December 2026).
- A contract with a vendor the corporation itself uses (not every product): it sits with corporate vendor management, and where its signed copy is held is not recorded.

## Rules it depends on

- [Buying for the corporation sits in Procurement and is paid through Payables](../policies/corporate-buying-sits-in-procurement.md) (Management Team, draft): points 1 and 2.
- [Contracts above the delegated limits are signed in Governance](../policies/contracts-above-delegated-limits-signed-in-governance.md) and [signing authority is kept in Governance](../policies/signing-authority-kept-in-governance.md) (Management Team, draft): who may sign the contract that is then held here.
- [Contract signature by delegated authority or the Management Team](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft).
- The decision that Procurement holds the contract and owns the relationship with a vendor every product depends on (Management domain map, Decisions from review). Recorded there, with no catalog entry of its own: see open question 1.
- The limits for delegated contract signature (Governance; Management glossary, "Delegated limits"). Not yet defined, so no rule can be linked.

## Used by

- `bss:journey/contract-request-to-signature`, stage 8, "Filing of the signed contract".
- Management journey map: *Contracting a vendor every product depends on*, stage 5, "Contract ownership and relationship"; *Exiting or replacing a critical vendor*, stage 6, "Contract termination and data return"; *Resolving a vendor performance issue*, stage 3, "Escalation with the vendor".
- Also, per the other teams' graphs: `bss:journey/purchase-advice` (4), `bss:journey/vendor-dependency-preparation` (2), `pt:journey/outside-service-contracting` (1), `tech:journey/billing-service-sourcing-and-integration` (4), `tech:journey/shared-vendor-reselection` (3, becoming 4 when the new exit-decision stage 3 is added to that journey: tech-073), `tech:journey/mandatory-change-method-supply` (2).

## Specification

[`../specifications/shared-vendor-contract-ownership.feature`](../specifications/shared-vendor-contract-ownership.feature)

## Contract

[`../contracts/shared-vendor-contract-ownership.md`](../contracts/shared-vendor-contract-ownership.md) (draft). Cross-domain: [`../contracts/procurement-to-purchasing-outside-services-contracts-with-shared-vendors.md`](../contracts/procurement-to-purchasing-outside-services-contracts-with-shared-vendors.md) (draft); Business Support's [`contract-support-to-procurement-contract-drafting-for-shared-vendors`](../../../business-support/knowledge-catalog/contracts/contract-support-to-procurement-contract-drafting-for-shared-vendors.md) (draft).

## Open questions

1. The decision that Procurement holds these contracts has no policy entry in the catalog. *Proposed:* a policy "Contracts with vendors every product depends on are held in Procurement", from the two decisions cited above; not written in this run because the decision is clear on where things sit and silent on everything else a policy would need (questions 2 to 6).
2. What makes a vendor one "every product depends on". The only example recorded is the billing provider. Nothing says who determines it, or what happens when a vendor becomes shared after a Product Team contracted it alone.
3. Which register holds the signed copy. Stage 8 of *Contract from request to signature* names this capability beside Corporate records keeping (Governance), Customer contract register and Team vendor management (Product Team); whether a shared vendor contract is also a corporate record, and which copy is the one relied on, is not recorded.
4. Who signs a contract Procurement holds, and whether the delegated signature limits apply to it. The limits are not defined (the same question as `mgmt.undecided.purchase-contract-and-signature`).
5. What the Product Teams receive on the context-map row "Contracts with vendors every product depends on" (out to the team): the whole contract, its terms of use, or only that it is in force. The Product Team map receives it in Purchasing & outside services; the graph relates this capability to the Product Team's DevOps instead.
6. The contract facts go from Procurement to Disputes & claims on a row decided by The Board (C-19, 10 December 2026; "Contract facts for a vendor claim"). No context-map row carries the billing provider's performance matters from Revenue collection & billing operations to Procurement (decided to pass there: Shared Operations 8); the graph has it as an edge. The point at which a vendor issue becomes a claim is a recorded gap.
7. Who decides to exit a shared vendor: decided (Shared Operations 5), the Management Team by consensus after Enterprise risk checks the continuity plan. Getting Durion's data back or destroyed at exit has no Procurement-side capability (gap, *Managing a corporate vendor from selection to exit*, stage 5).
8. How this capability, corporate vendor management and supplier risk and exit planning divide the work on one shared vendor: *Resolving a vendor performance issue* uses the first two in the same stage.
9. Whether a signed contract names a person as signatory, so that the contract held carries personal data. Business Support's cross-domain contract leaves the same point open.
10. "Supplier" and "vendor" are used for the same parties; only "Supplier" is in the Management glossary, as an open point.
11. Shared Operations 7 and Procurement Advisory 4 bring anything more than one team uses (shared components, AI model accounts, security tests) into Procurement, and Finance 13 has Procurement publish which vendors are shared. Whether those contracts are held in this capability or in corporate vendor management, where the published list of shared vendors is kept, and whether licence records merge (the survey's note, needing agreement from `tech-architecture-standards`, `pt-product-development` and `bss-procurement-advisory`), is not decided. The decision also calls the Technical Team's build-or-buy outcome a recommendation, while the domain map's earlier decision has the Technical Team selecting a vendor every product depends on; how the two fit is for the steward.
