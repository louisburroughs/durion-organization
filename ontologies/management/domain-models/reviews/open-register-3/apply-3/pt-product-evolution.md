---
id: mgmt:review/open-register-3-apply-3/pt-product-evolution
status: draft
owner: Product Team
---

# Apply 3: pt-product-evolution (Product Team, Product Evolution domain)

Scope: Product roadmap & improvement, Local innovation, New product & ontology proposals, Product succession & continuity. Everything written is `status: draft`. No checks were run (no shell in this pass). The main session must run `generate_tools.py` (one new operation and new events), `generate_catalog_index.py` (one new contract file), `validate_tools.py`, `validate_catalog.py` and `validate_graphs.py`.

The escalation path (E-0 to E-3) is applied throughout: when a team cannot agree, Business Support's Coaching & Advice mediates, then the Management Team decides (binding except on hiring, where it is direction). The team never sends a matter to The Board. The Consensus facilitator sends the matter and records the decision.

## Changed

All paths under `ontologies/product-team/`.

| File | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/contracts/succession-case-preparation.md` | Precondition 3 trimmed. New precondition 4: the team agrees by consensus to submit (Product Evolution 11 where the team has few members). New guarantee 7: mediation, then the Management Team's binding decision, never The Board. Retired code replaced by `pt.declined.consensus-not-reached` and `pt.not-ready.consensus-facilitation-not-tried`. Open question 3 settled. | pt3-040, E-0 to E-3 |
| `tools/operations/succession-case-preparation.yaml` | Retired code removed. Hand-over op gets the team's consensus to submit as an input (from `pt:subdomain/consensus-decisions-escalation`), preconditions [3,4], guarantees [3,4,5,7] and the two replacement codes. | pt3-040 |
| `knowledge-catalog/capabilities/succession-case-preparation.md` | Exception for members who cannot agree follows the new path. Open question 3 settled. | pt3-040 |
| `knowledge-catalog/contracts/innovation-sharing.md` | New guarantee 13: recording the IP runs alongside sharing inside Durion and comes before any outside disclosure. `pt.undecided.innovation-sharing-prior-steps` row removed. Open question 2 settled. | P-65 |
| `tools/operations/innovation-sharing.yaml`, `knowledge-catalog/capabilities/innovation-sharing.md` | Code removed. Approve op adds guarantee 13. Exception and open question 3 settled. | P-65 |
| `knowledge-catalog/contracts/local-innovation-trials.md` | Precondition 5 widened: a sandbox, or production behind a switch for customers who consent, using only data the sandbox policy allows. New precondition 6 and guarantee 7: the trial stays small-scale. Guarantee 5 widened. The "outside sandbox" meaning widened. The "decision undefined" code replaced by the proposed new code `pt.not-permitted.local-innovation-trial-beyond-small-scale`. Open question 4 settled, with a collision note. | P-66 |
| `knowledge-catalog/specifications/local-innovation-trials.feature` | Header notes the collision. Sandbox scenario reworded. New scenario "A trial stays small-scale". | P-66 |
| `tools/operations/local-innovation-trials.yaml`, `knowledge-catalog/capabilities/local-innovation-trials.md` | Sandbox input is now `required: conditional`. Record op preconditions [1,2,4,5,6] and guarantees [3,4,5,7]. Errors: not-funded, outside-sandbox and the new beyond-small-scale code. `open: false`. Exceptions and open question 5 updated. | P-66 |
| `knowledge-catalog/contracts/product-retirement-execution.md` | The Portfolio steward gives the confirmation. New output: the report that the team's steps are done, as event `pt:event/product-retirement-execution/retirement-steps-done`. The `retirement-completion-report-not-agreed` row now covers only the end of billing. Open questions 1, 3 (notice 60 days; refunds pro rata within 30 days), 4 (disposal method and evidence) and 5 settled. | R-43, pt3-038 B, P-35, P-36, P-53 |
| **New** `knowledge-catalog/contracts/product-succession-continuity-to-product-portfolio-management-retirement-completion.md` | Cross-domain contract from Product succession & continuity to Product portfolio management. It exposes retirement-steps-done and needs Management's confirmation; Management names that event's id. | pt3-038 B, Q-139 |
| `tools/operations/product-retirement-execution.yaml`, `knowledge-catalog/capabilities/product-retirement-execution.md` | `record-retirement-step` emits retirement-steps-done and carries the narrowed code. `record-retirement-complete` set to `open: false`. Open questions updated. | pt3-038 B, R-43 |
| `knowledge-catalog/contracts/product-handover.md` | Sale or spin-off case added (signed transaction contracts and an approved IP assignment). The Portfolio steward confirms readiness. New output: the hand-back from cover, recorded; its contents are a *Proposed* list. Guarantee 7: the overlap ends after one full rotation, at most 30 days, then access is removed. New guarantees 10 (hand-back recorded) and 11 (a sale passes only what the transaction contracts list). The `product-receivers-readiness` row removed. `product-handover-not-decided` widened. | R-36, P-54, pt3-043 |
| `tools/operations/product-handover.yaml` | Propose and hand-over ops cover the sale case. `record-receivers-ready` is called only by `mgmt:role/portfolio-steward`. New op `pt:operation/product-handover/record-hand-back-from-cover` (caller `pt:role/continuity-steward`, `open: true`). | R-36, pt3-043 |
| `knowledge-catalog/specifications/product-handover.feature`, `knowledge-catalog/capabilities/product-handover.md` | The pt-059 scenario now says the Portfolio steward confirms. New scenarios: the overlap ends after one rotation and at most 30 days; the hand-back from cover is recorded; a sale to an outside buyer passes only what the transaction contracts list. | R-36, P-54, pt3-043 |
| `knowledge-catalog/contracts/roadmap-item-handoff.md`, `.feature`, `tools/operations/roadmap-item-handoff.yaml`, capability entry | The intended result states its five parts. New scenario. | P-55 |
| `knowledge-catalog/contracts/improvement-outcome-review.md`, `.feature`, `tools/operations/improvement-outcome-review.yaml`, capability entry | The five-part intended result is read against its baseline and target. Feedback arrives only as stated needs. `pt.undecided.intended-result-form-not-defined` removed. New scenario. | P-55, pt3-024 |
| `knowledge-catalog/contracts/product-roadmap-improvement-to-project-management-roadmap-items.md` | Open question 1 updated for P-55. | P-55 |
| `knowledge-catalog/contracts/product-results-reporting.md`, `tools/operations/product-results-reporting.yaml` | Funding-of-unprofitable-product row and code removed. New guarantee 6. | P-01 |
| `knowledge-catalog/contracts/product-business-model-outline.md`, `tools/operations/product-business-model-outline.yaml` | Pricing advice from Business Support is now an input and the request an output. It emits `pt:event/product-business-model-outline/proposed-product-pricing-advice-requested` and consumes `bss:event/pricing-advice/proposed-product-pricing-options-given`, both on the existing Business Support contract. New guarantee 6. Funding code removed. Incubation row narrowed to the figures. | P-01, P-56 |
| `knowledge-catalog/contracts/new-venture-proposal.md`, `knowledge-catalog/contracts/opportunity-assessment.md` | Incubation rows narrowed to the figures. | P-56 |
| `knowledge-catalog/contracts/product-continuity-planning.md`, `knowledge-catalog/capabilities/product-continuity-planning.md`, `knowledge-catalog/capabilities/roadmap-prioritization.md`, `knowledge-catalog/contracts/roadmap-prioritization.md` | Escalation wording follows the new path. Roadmap open question 8 settled. | E-0 to E-3, P-17 |

## Graph changes needed

All in `ontologies/product-team/knowledge-graph/graph.yaml` unless named.

- `pt:journey/local-innovation-sharing` stage 4: remove the gap (P-65).
- `pt:journey/improvement-outcome-review` stage 1 ("Statement of the intended result"): remove any gap (P-55). Stage 3: rename to "Collection of usage and support signals, and of feedback on the change as stated needs" (pt3-022; The Board to confirm).
- `pt:journey/roadmap-cycle` stage 2: rename to "Gathering of stated customer needs" (pt3-022). Stage 7: replace the gap "Escalation procedure and deadlock criteria are open..." with nothing, or with a note citing the new path (E-0 to E-3).
- `pt:journey/product-transfer`: remove the gap on the stage pt3-043.3 settles. Check which one: the stage 4 gap (customer contracts and notice) or the stage 6 gap (funding and profit participation).
- `pt:journey/product-cover-handover`: check the stage that hands the product back. The new hand-back operation fills it.
- `pt:journey/product-retirement` stage 9 ("Report of completion to the Management Team"): keep the gap about the team after retirement. The report is now carried by the new contract.
- New `Document` node `pt:contract/product-succession-continuity-to-product-portfolio-management-retirement-completion`, with `documented_by` from `pt:capability/product-retirement-execution`.
- `mgmt:role/portfolio-steward` `relates_to` `pt:capability/product-handover` (it confirms readiness, R-36) and `pt:capability/product-retirement-execution` (it confirms the retirement, R-43). `pt:role/retirement-coordinator` stays a contributor.
- A typed edge, if the steward agrees: `pt:capability/product-retirement-execution` `triggers` `mgmt:capability/product-succession-and-retirement` (the completion report).
- Operation and permission nodes are not in the graph. The new op `pt:operation/product-handover/record-hand-back-from-cover` needs only `generate_tools.py`.

## Error codes needed

In `ontologies/product-team/knowledge-catalog/contracts/errors.md` (steward):

| Action | Code | Meaning or replacement | Basis |
| --- | --- | --- | --- |
| Retire | `pt.undecided.succession-case-team-agreement` | Replaced by `pt.declined.consensus-not-reached` and `pt.not-ready.consensus-facilitation-not-tried`. Add succession-case-preparation to their "Used in". | pt3-040 |
| Retire | `pt.undecided.innovation-sharing-prior-steps` | No replacement. | P-65 |
| Retire | `pt.undecided.local-innovation-trial-decision-undefined` | Replaced by the new code below. | P-66 |
| Add | `pt.not-permitted.local-innovation-trial-beyond-small-scale` | The trial would change a contract, a price, a data rule or an approved standard, cannot be switched off at once, or has no set end date. Used in local-innovation-trials. | P-66 |
| Widen | `pt.not-permitted.local-innovation-trial-outside-sandbox` | Production is allowed behind a switch for customers who consent, using only data the sandbox policy allows. | P-66 |
| Retire | `pt.undecided.product-receivers-readiness` | No replacement. The Portfolio steward confirms. | R-36 |
| Narrow | `pt.undecided.retirement-completion-report-not-agreed` | Only the end of billing to the Management Team is still open. Still used in product-retirement-execution. | pt3-038 B |
| Widen | `pt.not-ready.product-handover-not-decided` | Also covers a sale or spin-off with no signed transaction contracts. | pt3-043 |
| Retire | `pt.undecided.intended-result-form-not-defined` | No replacement. | P-55 |
| Widen | `pt.not-ready.intended-result-not-stated` | Also covers an intended result that lacks any of the five parts. Add roadmap-item-handoff to "Used in". | P-55 |
| Retire | `pt.undecided.funding-of-unprofitable-product` | No replacement. First check that no other team cites it. | P-01 |
| Narrow | `pt.undecided.incubation-criteria-undefined` | Only the figures are open. | P-56 |
| Add to "Used in" | `pt.not-ready.transfer-handover-conditions-not-met`, `pt.not-permitted.local-innovation-trial-outside-sandbox`, `pt.not-ready.innovation-trial-not-funded` | Now also cited by tool designs. | — |
| Narrow | `pt.undecided.discovery-findings-handover` | This is Customer Experience's code; the steward narrows it. | pt3-046 (code 7) |
| Keep | `pt.undecided.roadmap-outcome-handover-not-agreed`, `pt.undecided.launch-handover-not-agreed` | Keep until their context-map rows are drawn. | pt3-046 (code 56), pt3-048 |

New contract codes used: `pt.not-ready.retirement-steps-not-complete` and `pt.not-found.product-retirement-not-found`. Check that both are defined; add them if not.

## Context-map links implied

- Inside the Product Team: Product roadmap & improvement → Customer feedback & discovery, "the roadmap outcome, for closing the loop" (pt3-046, code 56).
- Inside the Product Team: Product roadmap & improvement ⇄ Marketing, "what is released and when; the launch review back" (pt3-048, Proposal accepted). Widening row 112 belongs to the cartographer.
- Product Team ⇄ Business Support: New product & ontology proposals ⇄ Pricing, budgeting & expense advisory. The row already exists (Product Team context map, about line 354), and the contract now carries it out. Check the Business Support mirror.
- Product Team ⇄ Management: Product succession & continuity → Product portfolio management, "the report that the team's retirement steps are done; the confirmation back". The Product Team row exists (about line 287). Confirm the Management mirror and widen its label.
- Management → Product Team: Product portfolio management → Product succession & continuity, "the signed transaction contracts and IP assignment for a sale or spin-off". There is no row yet; this is open (see Open points).

## Other domains' files

- Management (`mgmt-strategy-governance`): in `ontologies/management/tools/operations/product-succession-and-retirement.yaml`, `record-succession-decision` (or the confirmation op) consumes `pt:event/product-retirement-execution/retirement-steps-done` on the new Product Team contract. It emits the confirmation with an event id Management names. The caller is `mgmt:role/portfolio-steward` (R-43).
- Business Support (`bss-financial-advisory`, pricing): in `ontologies/business-support/knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice.md`, name the request event `pt:event/product-business-model-outline/proposed-product-pricing-advice-requested` and the consuming op `propose-business-model-outline` (Required row and open question 1). `ontologies/business-support/tools/operations/pricing-advice.yaml` consumes that request event.
- pt-customer-experience: in `ontologies/product-team/tools/operations/feedback-collection-and-consolidation.yaml`, remove `pt:role/business-analyst` as a caller of the list-feedback op (pt3-024).
- pt-product-development: in `sandbox-environment-provisioning`, guarantee 7 must allow production behind a switch (pt3-034, P-66). `backup-and-restore-operation` and `customer-environment-closure` need the P-53 disposal method and evidence.
- pt-go-to-market: `subscription-order-handling` has a narrowed hand-over code. At retirement, row 100 and the widened row 112 carry the end of subscriptions, so the code covers only a hand-over or transfer to another team. If that reading is not accepted, park it in the Product Team domain map's open questions.
- Steward: in the Product Team glossary, update "Intended result (of a roadmap item)" to the five parts (P-55).
- Management journey `mgmt:journey/product-sale-or-spin-off` stage 5 uses product-handover. It is consistent with the sale case; no change.

## Collisions with points to confirm

1. **P-66 against Technical Experimentation & Innovation decision 14.** P-66 allows a trial in production behind a switch for customers who consent. Decision 14 says a trial never runs on the live product. P-66 is applied as given. Which governs a Product Team's own trial? Needs agreement from `tech-experimentation-innovation`.
2. **R-36 against pt-059.** R-36 has the Portfolio steward confirm that the receivers are ready. pt-059 said Product portfolio management only records a completed transfer. R-36 is applied, and the old scenario was reworded.
3. **P-35 and P-36.** Customer notice of 60 days and pro-rata refunds within 30 days are written into the retirement contract as Management decisions. Customer contracts and state law may require more. Confirm that the figures are floors.

## Open points

- Who in the cover hands the product back. No R answer names a role; `pt:role/continuity-steward` is a placeholder caller.
- Whether the receiving team must agree before a handover. R-36 is silent.
- What the hand-back from cover contains. Only a *Proposed* list is written.
- The id of Management's confirmation event for a retirement.
- The end of billing to the Management Team at retirement has no row.
- Q-140: the optional fallback event for an improvement outcome is not designed.
- The incubation criteria still have no figures (P-56).
- Evidence still needed: the law on disposing of records (pt3-088) and the law on IP assignment (pt3-069). Neither is in the RAG.
- R2-4.18 (a break-glass row may start from Product succession & continuity) is parked in the Product Team domain map's open questions.
- New guarantees in succession-case-preparation, product-retirement-execution, innovation-sharing, product-results-reporting and product-business-model-outline have no scenario yet.
- Competency questions were not retested. No checks were run.
