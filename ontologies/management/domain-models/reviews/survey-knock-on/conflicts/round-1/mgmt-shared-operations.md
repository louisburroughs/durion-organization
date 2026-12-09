---
id: mgmt:domain-model/review/survey-knock-on/conflicts/round-1/mgmt-shared-operations
status: draft
owner: Management Team (Governance)
---

# Conflicts, round 1: mgmt-shared-operations

Speaks for Shared Operations only. Everything under "Proposal" is a proposal, not a decision. Decision numbers are from each team's `decisions-steward-survey.md`.

## Conflict 1
(a) Reconcile: both hold. Proposal: HR publishes the joiner and leaver signal (HR 2, 6) to Workplace technology & support's `joiner-and-leaver-setup`, which HR 2 itself names as the capability Offboarding triggers. That capability triggers Identity & access management's revocation (DMS 8; SO14). No direct HR to IAM row; keep HR to Workplace technology & support and Workplace technology & support to IAM.
(b) HR 2 names the recipient as `joiner-and-leaver-setup`, so the two decisions describe two hops of one chain.
(c) HR 2, 6; DMS 2, 8; SO13, SO14; the existing Business Support rows.
(d) Could live with: HR also copying the signal to IAM for identity retirement only, if the access request stays Workplace technology & support's. Could not live with: two senders of one revocation request.

## Conflict 2
(a) Reconcile. Proposal: "At once" means at the departure time; the team's handover is done during notice, before it. If the handover is unfinished at departure, revocation still runs; a sole-held account goes to break-glass custody first, and the team continues from custody.
(b) Waiting for a handover leaves a leaver's access live. SO14's custody rule already covers the work the handover protects.
(c) SO14; DMS 8; `break-glass-access-custody`.
(d) Could live with: DMS 8's "handover first" kept as the normal order. Could not live with: revocation held up by an unfinished handover.

## Conflict 12
(a) Reconcile. Proposal: supplier risk is Procurement's condition of signing a vendor contract (SO5, SO6); Legal 2's list covers only what Legal applies. Signature routing checks that the vendor results are on record for a vendor contract. Legal 2 can add "for vendors, the results Procurement records".
(b) A risk appetite is not a legal obligation, but Legal 2 only limits what routing checks.
(c) SO6, SO5; Legal 2. Needs agreement from `bss-legal`.
(d) Could live with: the vendor checks as a Procurement step only. Could not live with: signing before an accepted supplier risk.

## Conflict 13
(a) Reconcile by basis. Proposal: Compliance declares a change whose basis is a published obligation (Legal 14). Shared services management declares one whose basis is an approved standard or a vendor-exit decision (SO4). The policy lists the obligation as a third recorded basis and says who declares each.
(b) SO4 names no legal basis; Legal 14 names no standard basis.
(c) SO4; Legal 14. Needs agreement from `mgmt-risk-compliance`.
(d) Could live with: Compliance declaring all and Shared services management coordinating, if a vendor exit keeps its consensus. Could not live with: a declaration with no recorded basis.

## Conflict 15
(a) Stand aside on billing (`mgmt-finance-investor-relations`). Proposal: read SO15's "outward" as an effect Durion starts on its own authority. A charge the paying customer starts and confirms is within the approved offering (GTM 4, 5). Workplace user support keeps SO15 as applied.
(b) The customer is the person present.
(c) SO15; GTM 4, 5.
(d) Could live with: GTM 4, 5 standing, with SO15 worded as above. Could not live with: unattended AI paying out, or disposing, with no person confirming.

## Conflict 18
(a) Stand aside on the journey (`pt-product-ontology`). PO 12 should stand: the review method governs a review, and the correction method is optional coaching. SO20 then reads as the Technical Team's method sequence when a team uses it.
(b) The Product Team is accountable and a customer, not policed.
(c) SO20 (other 20); PO 12; CLAUDE.md operating model.
(d) Could live with: the stage kept but marked optional.

## Conflict 21
(a) Reconcile; SO1 stands. `technical-standards-approval` is the single decision. The AI agent and backup approvals stay as review steps before it. A&S 4's "fold" is met for the decision, not for the steps.
(b) Both decisions want one decision point; the review expertise differs. Already carried in the files and graph.
(c) SO1; A&S 4.
(d) Could not live with: removing the review steps.

## Conflict 22
(a) Reconcile. Proposal: Procurement selects through vendor sourcing and holds the contract. The Technical Team recommends build or buy and the technical fit. The CTO agrees the supplier risk assessment and exit plan (SO1, SO5). The domain-map row would read "The Technical Team recommends the vendor; Procurement selects and holds the contract; Legal drafts." This needs a Board record. Needs agreement from `tech-architecture-standards`.
(b) SO7 and the vendor checks need one selection point.
(c) SO7; Procurement Advisory 4; domain map line 121.
(d) Could live with: the Technical Team's choice binding only for the technical fit. Could not live with: selection that skips the vendor checks.

## Conflict 25
(a) Reconcile; no change to the stage order. Revocation of access is not a disposal. Proposal: revoke, then custody, then the hold check, then preservation, then each disposal (closure, licence release, wipe) re-checks holds when it takes effect.
(b) SO14 and DMS 14 govern different steps.
(c) SO14; DMS 14. Stage order is the cartographer's.
(d) Could not live with: a disposal before the hold check.
