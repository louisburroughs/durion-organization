---
id: pt:catalog/capability/contract-signature-routing
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/contract-signature-routing]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; What the team decides, and what is reserved; open question 1)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - mgmt:catalog/policy/signing-authority-kept-in-governance
  - mgmt:catalog/contract/above-limit-contract-signature
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-021)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-017)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-026)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-027)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-007)
---

# Contract signature routing

Gets each customer contract signed under delegated authority when within limits, and by the Management Team when above them. (Graph description; candidate capability, `props.basis: map`.)

## Where it sits

Sales & customer contracts subdomain, Go-to-Market domain, Product Team: "contracts within delegated limits are signed under that authority, and the Management Team signs above them" (domain map). (A subdomain says where the responsibility lives; it does not act.) By decision (conflict 10, confirmed by The Board on 9 December 2026, which supersedes the part of steward survey Go-to-Market 1 that placed the limit check here), the one delegated-limit check is made in Business Support's Signature routing (`bss:capability/signature-routing`); this capability `requires` it, calls it and has no check of its own. Signature routing routes and never approves. Within the limit the contract is signed by a Contract support role named on Governance's list of delegated signatories; The signed result comes back to Sales & customer contracts. A contract with any term outside the published standard terms is sent by this capability to Governance, whatever its value (C-01); nobody signs it in the team. The graph relates it to Consensus decisions & escalation, the "route for limits and above-limit signature requests to the Management Team", and to the Management Team's Strategy & Governance, which sets the delegated signature limits.

## Roles

- Accountable: Account executive (`pt:role/account-executive`).
- Contributing: none recorded in the graph. In the journey *Getting an above-limit contract signed*, stage 2, the Team governance liaison (`pt:role/team-governance-liaison`) prepares the signature request with the Account executive.
- Within the limit the contract is signed by a Contract support role named on Governance's list of delegated signatories (decided, conflict 10); the Account executive receives the signed result. Above the limits a person on Governance's list of who may bind the company signs (Management Team).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with human-only as a secondary mode. Provider: in-house. Reason given in the graph: routing follows the delegated limits as rules; the signature itself is a person's act and may be required by law (jurisdiction to check). No source on that law is in the RAG, so none is stated here.

## Starts when

The customer and the team have agreed the terms, Business Support's Signature routing has checked the draft and returned it, and the final contract is ready for signature. In `bss:journey/contract-request-to-signature` it is stage 6, "Check against the delegated signature limits". By decision, the customer's trade-screening result must be clear before the contract is signed (steward survey, Go-to-Market 2).

## Ends when

The team knows the result: the contract is signed (under the delegated authority, or by the Management Team) or it is returned unsigned with reasons. A signed contract goes to the [Customer contract register](customer-contract-register.md).

## Exceptions

Settled by a recorded rule:

- **Fourth open register (The Board, C-01 and P-41, 11 December 2026; draft), which overrides the value-based wording below for a customer contract.** The value-based signature limit covers purchases only (K-17). For a customer contract, Signature routing checks that the team's own approval is on record and applies P-62's rule that a contract with any term outside the published standard terms goes to the Management Team; it checks no value. The approval inside Sales & customer contracts is P-41: the Account executive alone for standard terms at published prices or within the discount range the team set by consensus; the team's consensus first for a discount beyond that range within the team pricing limit, or a plan exception; the above-limit route (the CEO decides, R-31) for a price above the team pricing limit. Read "within the limit" below as "on standard terms, with the team's approval on record" and "above the limit" as "with non-standard terms" ([contract](../contracts/contract-signature-routing.md), guarantees 1 to 3 and 8).
- A contract above the delegated signature limit is never signed in the team; it goes to the Management Team, in Governance ([Management policy](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md), points 1 and 2; domain map, reserved column).
- A contract within the limit is not signed by the Management Team's above-limit signature; it is signed by the Contract support signatory on Governance's list, and Sales receives the signed result ([Above-limit contract signature contract](../../../management/knowledge-catalog/contracts/above-limit-contract-signature.md), error for a contract within the limit).
- The Management Team may return a contract unsigned with reasons; a returned contract binds nobody (same contract, guarantee 4).
- Routing signs nothing. Only a person signs, and above the limit only a person on the list of who may bind the company ([signing authority rule](../../../management/knowledge-catalog/policies/signing-authority-kept-in-governance.md)).
- The check against the delegated limit for a customer contract is the one check in Business Support's Signature routing; this capability calls it and makes no check of its own (conflict 10, replacing steward survey Go-to-Market 1 on this point).
- No contract is signed while the customer's trade-screening result is pending; a blocked result binds, and the contract is not signed (steward survey, Go-to-Market 2).
- A contract within the limit stays within delegated authority (open register 2 bss2-026): if the listed signer cannot sign, it passes to another holder of the Contract support signing role on Governance's list; if a listed signer declines on the merits, or no listed holder can sign, it returns to the team with the reason (`bss.declined.within-limit-signature-declined`), and the team may revise it and ask again. It never goes to Governance as above the limit.
- The signature record of a within-limit signing (who signed, when, under which entry of the signing authority register and which limit) is kept by Contract support in `bss:capability/delegated-contract-signing`; the team receives the signed contract and the [Customer contract register](customer-contract-register.md) keeps it with the fact that it was signed and under which authority (open register 2 bss2-027).
- The earlier `parallel_with` edge to Signature routing is removed; only the `requires` edge stands (open register 2 pt2-007; conflict 10).
- A customer contract with any term outside the published standard terms (liability, indemnity, extra credits, termination rights) goes to the Management Team whatever its value; no value is tested for a customer contract (fourth open register C-01). A discount counts as price against the team pricing limit (third open register P-62 and P-63, pt3-067; policy content set by The Board, 10 December 2026, draft).

Not settled; each is an open question:

- The customer withdraws before signature.
- What the team may do with a contract the Management Team returned.

## Rules it depends on

- [Contract support prepares; a contract is signed under delegated authority within the limits, and by the Management Team above them](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft).
- [Contracts above a delegated signature limit are signed in Governance](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md) (Management Team, draft).
- [The list of who may bind the company is kept in Governance](../../../management/knowledge-catalog/policies/signing-authority-kept-in-governance.md) (Management Team, draft).

## Used by

- `bss:journey/contract-request-to-signature`, stage 6, "Check against the delegated signature limits".
- Product Team journey map: *Winning a customer* (stage 5); *Amending a customer contract for renewal or expansion* (stage 3); *Getting an above-limit contract signed* (stage 2); the renewal and account-expansion journeys of Customer Experience.

## Specification

[`../specifications/contract-signature-routing.feature`](../specifications/contract-signature-routing.feature)

## Contract

[`../contracts/contract-signature-routing.md`](../contracts/contract-signature-routing.md) (draft)

## Open questions

1. Settled for the measure (third open register P-62, The Board, 10 December 2026): total value over the committed term after discounts, and non-standard terms go higher whatever the value (Exceptions). The Board set the limit's form (P-31, mgmt3-075, draft): within the outside-buying limit (one purchase up to 10% of the team's approved yearly budget), 12 months or less, on standard terms, with an upper dollar cap the Management Team sets at the first operating budget (K-18). The Board confirmed on 10 December 2026 (K-17) that P-31's signature limit applies to purchases only; a customer contract follows Sales & customer contracts' own approval, so that form is not the test for a customer contract. Settled (fourth open register, The Board, 11 December 2026): that approval is P-41 ("by terms, not value"), and Signature routing checks it is on record and applies P-62's non-standard-terms rule, with no value test (C-01; Exceptions, first item). A value measure stays only for purchase contracts (bss4-050 item 1, `bss-legal`'s).
2. Settled (conflict 10, The Board, 9 December 2026): the within-limit signer is a Contract support role on Governance's list of delegated signatories, and Sales receives the signed result; this replaces steward survey Go-to-Market 1 on where the delegated authority sits. Whether a signing capability exists is Governance's call.
3. Settled (conflict 10): the one delegated-limit check is in Business Support's Signature routing (`bss:capability/signature-routing`), which this capability `requires`; this capability sends an above-limit contract to Governance.
4. Settled (open register pt-021 and bss-017): the above-limit contract row exists in the Product Team context map (Product Team context map, Management Team section: "Sales & customer contracts | Above-limit customer contracts for signature; the signed contract or reasons back | Two-way"), so none is added. No consensus is needed to send the request as such; it is needed only where the contract already needs it (a price or plan outside what the team agreed; a commitment of capacity). The undecided code for the route of an above-limit request is retired (open register pt-021).
5. What makes a signature bind the corporation, and whether an electronic signature is enough for a customer contract (Delaware and US federal law, the customers' states, then Canada), is not in the RAG. The graph's mode reason flags it "jurisdiction to check".
6. Whether amendments, renewals, notices and terminations follow the same limits as new contracts (also open in the Business Support policy).
7. How a customer's own signature is obtained and recorded, and whether a self-service sign-up on standard terms is routed at all (*Self-service sign-up* has no signature stage).
