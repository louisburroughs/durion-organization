---
id: bss:catalog/capability/signature-routing
status: accepted
steward: bss:role/delegated-contract-signatory
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/signature-routing]
sources: [ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/business-support/knowledge-graph/graph.yaml, ontologies/management/domain-models/domain-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/knowledge-graph/graph.yaml, ontologies/product-team/domain-models/domain-map.md, ontologies/product-team/knowledge-graph/graph.yaml, bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team, mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance, mgmt:catalog/contract/above-limit-contract-signature, "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 1)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Legal 2)", "ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 7)", "ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 12)", "ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 12)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-013)", "ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-017)", "ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-050, pt4-054, C-01, C-02, P-13)", "ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-044, bss5-045, bss5-046)", "ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-32)"]
---

# Signature routing

Checks a contract once before signature. A purchase contract is checked against the delegated signature limit, and one above it goes to the Management Team. A customer contract is checked only for the team's own approval and for standard terms, and non-standard terms go to the Management Team. A partner or other contract with no purchase goes to the Management Team for signature.

## Where it sits

Contract support, in the Legal domain of the Business Support Team. (A subdomain says where the responsibility lives; it does not act.) The graph relates it to Service catalog & service levels ("publication of the delegated signature limits") and to the Management Team's Governance ("the list of who may sign for the corporation; the signer above the limits named in the maps only as 'the Management Team'").

## Roles

- Accountable: Delegated contract signatory (`bss:role/delegated-contract-signatory`), "signing external contracts that fall within delegated limits, and ... passing those above the limits to the Management Team for signature".
- Contributing: Contract counsel (`bss:role/contract-counsel`), "Preparation of the final contract for signature".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: **deterministic**, **in-house**. "Not legal advice: comparing a contract's value and type with the delegated limits is a rule check once the limits are defined." The limits have no values yet (`CLAUDE.md`, Known gaps), so the check cannot be carried out today.

## Starts when

A final contract has been prepared for signature (`bss:journey/contract-request-to-signature`, stage 6, "Check against the delegated signature limits", after negotiation in stage 5).

## Ends when

- The contract is above the delegated signature limit: it has been sent to the Management Team (Governance) for signature (context maps, "contracts above delegated limits"). What then comes back, by the Management Team's own contract, is the signed contract or a return with reasons ([Above-limit contract signature](../../../management/knowledge-catalog/contracts/above-limit-contract-signature.md), guarantee 1).
- The contract is within the limit: the team that asked knows that it is, and the result of the check is handed to [Delegated contract signing](delegated-contract-signing.md), the separate human-only step in Contract support in which a Contract support role on Governance's list of signatories signs under the delegated authority (decided 7 December 2026, Legal 1; the step is its own capability by the open register, bss-013, confirmed 9 December 2026). This capability stays deterministic and only routes: it signs nothing.

## Decided by the steward survey (7 December 2026)

- **One check, here** (Legal 1). The one check against the delegated signature limit sits in this capability. Sales & customer contracts and Purchasing & outside services (Product Team) call it rather than keep their own; it reads the limit Governance sets and the service catalog publishes. Contract signature routing and Outside service contracting (Product Team) `require` this capability for the one delegated-limit check and keep none of their own; the Product Team keeps the request, the customer relationship and the hand-over of an above-limit contract to Governance. Within the limit, a Contract support role on Governance's list of signatories signs (The Board, 9 December 2026, conflict 10); Sales & customer contracts receives the signed result. Nobody signs above the limit: that goes to Governance. A sale's terminations and assignments do not pass this check: they go straight to Management Team signature.
- **Required results on record** (Legal 2). Only legal obligations and Business Support's published security and privacy policies are conditions of signature, applied by contract type; vendor security applies to vendors only; sanctions screening follows Compliance's programme; trade advice is used only where Contract support sees a trade question. This capability checks only that each result the contract's type requires is on record; it does not judge the result.
- **Routing is not an approval** (Service Management 7, amended to the same answer as Legal 1). The check reads the one limit Governance sets and Service catalog & service levels publishes; sending a contract above it to Management Team signature approves or refuses nothing.
- **The Management Team's own purchases** (Shared Operations 6). The vendor security, privacy and sanctions checks run during vendor assessment and are conditions of signature, so their results are on record before routing; a failed check returns the purchase to selection. For a vendor contract, supplier risk is among the results Procurement records, and this capability checks only that it is on record; it does not judge it (conflict 12). The supplier risk condition covers the corporation's own purchases and the vendors every product depends on, and its result is produced in Procurement (`mgmt:capability/supplier-risk-and-exit-planning`). A Product Team's own vendor contract, within the team's limits, needs no Procurement result: this capability checks only that the results that apply to that route are on record, without judging them, and neither asks for a supplier risk result nor stops on one for a team vendor. On request, Procurement Advisory gives the team supplier-risk guidance and a checklist; the team makes and keeps its own result, and nobody outside the team, Legal included, approves it. A team vendor's risk reaches Enterprise risk through the team's own risk report (The Board, 9 December 2026, open point 2).
- **A vendor contract's outcome returns to the team's contracting** (Finance 12, Product Team). The signature result for a Product Team's vendor contract, signed or returned with reasons, goes to Outside service contracting in Purchasing & outside services.

## Decided in the third open register (10 December 2026)

Policy answers The Board gave, recommended options accepted; draft, in the [policy](../policies/contract-signature-by-delegated-authority-or-the-management-team.md), points 5 to 7.

- **Results on a team's own vendor contract within its limits** (P-11, bss3-058; screening rests on `mgmt:rag/research-note-sanctions-reporting-dealing-and-compliance-programmes`, finding 4, and `bss:rag/research-note-vendor-contracts-sanctions-screening-and-processor-terms`, finding 1; still marked "needs evidence" for the security check, the privacy check and the obligations-register result). Four results on record: Compliance's screening of the vendor, always; the vendor security check, where the vendor will receive personal or restricted data; the privacy check, where the contract involves personal data; any legal obligation the obligations register lists for that kind of contract. Trade advice only where Contract support raised a trade question. Each is checked for being on record, never judged.
- **Form of the delegated signature limit** (P-31). Within the outside-buying limit (one purchase up to 10% of the team's approved yearly budget), 12 months or less, on standard terms. The Management Team sets an upper dollar cap at the first operating budget. Applies to purchases only (The Board, K-17, 10 December 2026): a customer contract follows Sales & customer contracts' own approval, not this limit. Reconciled in the fourth open register (bss4-050, C-01 A): one check, with one rule per contract type.
- **How a customer contract is measured** (P-62, P-63, pt3-067). Total value over the committed term after discounts; terms outside the published standard terms (liability, indemnity, extra credits, termination rights) go higher whatever the value. A discount counts against the team pricing limit; a non-standard term sends the contract to the Management Team whatever its value (as narrowed by K-17 and C-01 A).
- **Who signs within the limit** (R-02, bss3-070). The Delegated contract signatory signs, in [Delegated contract signing](delegated-contract-signing.md); this capability still signs nothing.

## Decided in the fourth open register (11 December 2026)

Draft; in the [policy](../policies/contract-signature-by-delegated-authority-or-the-management-team.md), points 5, 8 and 9, and the [contract](../contracts/signature-routing.md), guarantees 15 to 17.

- **One check, one rule per contract type** (bss4-050, by consent; confirmed by The Board as C-01 A and C-02 A). *Purchase contracts* (vendor, and partner where Durion pays): the delegated signature limit applies (P-31); value is the total payable over the committed term, one-off and recurring fees, after discounts, and with no fixed term 12 months of fees; non-standard terms go to the Management Team whatever the value (P-31: a purchase not on standard terms is outside the delegated limit). *Customer contracts:* no value is checked (K-17); the check confirms that Sales & customer contracts' own approval is on record (its content is the Product Team's, P-41) and applies P-62's rule that non-standard terms go to the Management Team. *Partner contracts with no purchase, and others* (NDAs, research agreements, settlements): Management Team signature; until a rule says otherwise, the delegated signatory signs none of them.
- **Results on record for customer, partner and other contracts** (The Board, P-13, bss4-067). Each type has a short list (contract, guarantee 16); each result is checked only for being on record.
- **A changed contract passes the check again** (pt4-054, by consent; The Board, P-32 A, 11 December 2026). A renegotiation or amendment that changes price, term, scope or terms passes routing again, measured as it will stand after the change; a renewal on unchanged terms is not re-measured (R-37).

## Exceptions

Settled by a recorded source:

- **The limits are the Management Team's.** The Management Team sets the limit for delegated signature and Business Support publishes it in the service catalog (domain map, Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?").
- **Within the limits, delegated authority; above them, the Management Team** ([policy](../policies/contract-signature-by-delegated-authority-or-the-management-team.md), points 2 and 3; domain map, Scope decisions, "Contract signature").
- **The check is not legal advice** and is done in-house (graph, mode reason).
- **The check binds nobody.** Drafting, negotiating or preparing a document binds nobody (same policy, point 1); above the limits a contract is signed only by a person on the list kept in Governance ([Management policy](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md), point 4).
- **The deal stays with the team that asked.** Product Teams are customers and the interface is a service, never an approval gate (context map, design principles). The limit is a published constraint, not this capability's judgement.

Not settled; each is an open question:

- The limit's dollar cap and each team's budget figure are not set yet, so no contract can be tested against one.
- Who states a contract's value and type.
- The Management Team returns a contract with reasons.
- The contract comes from a team with no context-map row to Contract support.

## Rules it depends on

- [Contract support prepares; signature is under delegated authority or by the Management Team](../policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft). The graph already records this capability as `governed_by` it.
- [Contracts above a delegated signature limit are signed in Governance](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md) (Management Team, draft).
- "Enable, don't gate" (context map, design principles). Recorded, but no catalog entry states it as a rule.

## Used by

- Business Support: `bss:journey/contract-request-to-signature` (stages 6 and 7), `bss:journey/contract-renewal-renegotiation-termination` (5), `bss:journey/contract-ending-on-product-retirement-or-sale` (5), `bss:journey/external-programme-adoption` (2), `bss:journey/external-training-programme-adoption` (4), `bss:journey/recruiting-partner-engagement` (5), `bss:journey/delegated-limits-publication` (4)
- Management: `mgmt:journey/above-limit-contract-signature` (2), `mgmt:journey/corporate-purchase` (3), `mgmt:journey/corporate-vendor-lifecycle` (3), `mgmt:journey/vendor-renewal` (4), `mgmt:journey/shared-vendor-contracting` (4), `mgmt:journey/signing-authority-change` (4)
- Product Team: `pt:journey/lead-to-signed-contract` (5), `pt:journey/contract-amendment` (3), `pt:journey/above-limit-contract-signature` (1), `pt:journey/outside-service-contracting` (4), `pt:journey/team-vendor-review-and-renewal` (4)

## Related capability

[Delegated contract signing](delegated-contract-signing.md) (candidate, human-only) takes the result of this check for a contract within the limit and records the signature under the delegated authority.

## Specification

[`../specifications/signature-routing.feature`](../specifications/signature-routing.feature)

## Contract

[`../contracts/signature-routing.md`](../contracts/signature-routing.md) (draft). The hand-over to Governance that a context-map row carries is in a cross-domain contract, draft, written with this entry: [`contract-support-to-governance-contracts-above-delegated-limits.md`](../contracts/contract-support-to-governance-contracts-above-delegated-limits.md).

## Evidence

The RAG holds no source on what makes a signature bind the corporation (Delaware, US, and the corporate documents), on electronic signature, or on the same points in Canada. This entry states no law.

## Open questions

1. *Closed by Legal 1 (7 December 2026):* within the limits a Contract support role on Governance's list of signatories signs. *Answered by The Board (R-02, bss3-070, 10 December 2026):* the Delegated contract signatory signs. The Management policy's "A team signs within its limit" now states an old position (listed for the Management Team).
2. *Closed by Legal 1 and conflict 10:* there is one check, in this capability; the Product Team's Contract signature routing (`pt:capability/contract-signature-routing`) and Outside service contracting (`pt:capability/outside-service-contracting`) `require` it. *Closed by bss-013 (9 December 2026):* the signing step within the limit is its own capability, `bss:capability/delegated-contract-signing` in Contract support (human-only, in-house), which requires the result of this check; Governance's part is the list in `mgmt:capability/signing-authority-register`, and Governance adds no capability. *Closed by bss-017 (9 December 2026):* the Product Team's row from Sales & customer contracts to Governance for a contract above the delegated limit stays; nobody in Business Support signs above the limit, and the Business Support row to Contract support keeps only the check and the within-limit signature (its words "above the limit, routed to Management Team signature" are read as the check's result, not a second route).
3. *Narrowed by P-31 and P-62 (third open register):* the limit is within the outside-buying limit, 12 months or less, on standard terms, and a customer contract is measured by its total value over the committed term after discounts. *Narrowed further (fourth open register, bss4-050, C-01, C-02):* a purchase contract's value is the total payable over the committed term (12 months of fees with no fixed term); a customer contract is not measured against the limit; a contract with no purchase goes to Management Team signature. Still open: the dollar cap (the Management Team, at the first operating budget), each team's figure, who states value and type. P-62's non-standard-terms rule is not extended to purchases (P-31: a purchase not on standard terms is outside the delegated limit; fifth open register, bss5-044 B).
4. *Narrowed (fourth open register, pt4-054):* a renegotiation or amendment that changes price, term, scope or terms passes the check again; a renewal on unchanged terms does not. *Closed (fifth open register, bss5-045, 11 December 2026):* notices, and terminations and assignments other than a sale's, follow contract guarantee 18; a sale's go straight to Management Team signature (Legal 1).
5. The signer above the limits is named only as "the Management Team"; which role signs is an open role question (journey gap, stage 7).
6. What a team may do when the Management Team returns a contract with reasons (Management contract, error behaviour: open).
7. Whether a contract held in the Management Team's Procurement is tested against a delegated limit at all (Management error vocabulary, `mgmt.undecided.purchase-contract-and-signature`).
8. Whether the result of the check is kept, where and for how long. No register is named for signed partner contracts (journey gap, stage 8).
9. A final contract may hold personal data (the identity of a counterparty who is a person, or named signatories). Which subdomain holds it during routing is not recorded.
10. What happens to a contract checked against a limit that changes before signature (`bss:journey/delegated-limits-publication` uses this capability at stage 4).
