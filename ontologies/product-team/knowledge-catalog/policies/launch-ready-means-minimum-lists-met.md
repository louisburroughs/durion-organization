---
id: pt:catalog/policy/launch-ready-means-minimum-lists-met
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:capability/sales-readiness-confirmation, pt:capability/product-launch-coordination, pt:capability/support-launch-readiness-confirmation]
rule_kind: application-policy
sources:
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-51, pt3-056)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-047)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 10)
  - pt:catalog/contract/sales-readiness-confirmation
  - pt:catalog/contract/product-launch-coordination
---

# A launch is ready when each area's minimum list is met

## Statement

1. **Two minimum lists.** An area confirms its readiness for a product launch only when its minimum list is met.
   - **Sales:** the billing hand-over is accepted; standard terms are available; the sales roles are briefed; and, for new markets abroad, the trade-screening route is in place.
   - **Support:** help content is published; support is briefed; known issues are listed; the escalation route is named.
2. **Teams may add items.** A team may add items to either list for a launch. The lists are minimums.
3. **Each area confirms its own list.** Sales confirms the sales list and support confirms the support list. Launch coordination tracks both lists and confirms no item for another area.
4. **No new gate.** Nothing on either list makes another area a gate on the launch. Whether a launch goes, waits or goes without an area that is not ready stays the team's decision, by consensus (Go-to-Market 10).

## Where it comes from

- The Board's answer P-51 to pt3-056, 10 December 2026, option A ("Minimum lists"), recorded in `ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md`. It is policy content set by The Board as draft.
- The decision to write P-51 as one policy entry instead of copies in three contracts: fourth open register pt4-047, option (a), settled by consent of `pt-go-to-market` and `pt-customer-experience` (`ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md`).
- Each area confirms its own readiness, and the team decides by consensus: steward survey decision Go-to-Market 10 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).

## Standing of this entry

A policy, not an invariant: Durion's choice of what "ready" means for a launch. Points 2 to 4 restate P-51 ("minimum lists"; "teams may add items") and Go-to-Market 10 (each area confirms its own readiness; the team decides by consensus); they add no new rule.

## What this entry does not say

- Which role confirms each list. The capability entries name candidate roles only; none is agreed.
- What "briefed" or "known issues listed" requires in detail. P-51 does not say.
- Which markets count as "new markets abroad". P-51 does not define them. Durion's customers are in the US to start, possibly Canada next.
- Any law. Trade-screening rules belong to the Management Team's Compliance; no US or Canadian rule is stated here.

## Governs

- [`../capabilities/sales-readiness-confirmation.md`](../capabilities/sales-readiness-confirmation.md): the sales list (contract guarantee 4).
- [`../capabilities/product-launch-coordination.md`](../capabilities/product-launch-coordination.md): tracking both lists (contract guarantee 9).
- [`../capabilities/support-launch-readiness-confirmation.md`](../capabilities/support-launch-readiness-confirmation.md): the support list (Customer Experience; its contract is `pt-customer-experience`'s to change).
