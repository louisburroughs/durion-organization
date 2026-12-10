---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/pt-customer-experience
status: draft
owner: Product Team (Customer Experience)
---

# Second confirmation cycle, Step 1: pt-customer-experience

Step 1 of [`../APPLY-2.md`](../APPLY-2.md), for the Customer Experience domain only (Customer support, Customer success & accounts, Customer feedback & discovery, Customer onboarding & education). Sources: [`../BOARD-ANSWERS.md`](../BOARD-ANSWERS.md), [`../ROUND-3-OUTCOME.md`](../ROUND-3-OUTCOME.md), [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md).

What touches this domain: C-24 (Q-141, ROUND-2-OUTCOME C4 and W-62), C-30 item 1 (Q-137, J2), Q-140 (W-70, consent confirmed by The Board), Q-093 (W-47, consent confirmed by The Board), Q-090 (no file of this domain cites the code). Q-052, Q-126 and the other round-3 items: this domain stood aside; nothing lands here. Q-130: this domain's 17 doubtful codes stay open (consent); nothing to change. No new capability (C-14, C-15) and no new command (C-06) is in this domain.

No check was run (no shell in this pass). The main session should run `generate_tools.py` (one operation and its permission removed, one event removed, one event consumed), then `validate_tools.py`, `validate_catalog.py` and `generate_catalog_index.py`.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| C-24 / Q-141 | `ontologies/product-team/tools/operations/incident-intake-and-reporting.yaml` | `events` now `consumes` `mgmt:event/emergency-communications-coordination/emergency-message-approved` on `mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages`, counterpart `mgmt:subdomain/brand-corporate-communications`, operation `issue-emergency-message`. Its `open_note` and the tool-design open question say this capability alone delivers the message. |
| C-24 / Q-141 | `ontologies/product-team/knowledge-catalog/contracts/incident-intake-and-reporting.md` | Input "The approved outside message" names Emergency communications coordination as the only source; open question 4 settled; sources add BOARD-ANSWERS (C-24, C-30) and ROUND-2-OUTCOME (Q-137, Q-141). |
| C-24 / Q-141; C-30 item 1 / Q-137 | `ontologies/product-team/knowledge-catalog/capabilities/incident-intake-and-reporting.md` | Exceptions: the delivery is held here alone. Open question 4 settled (C-24); open question 5: stage 6 of `pt:journey/security-incident-product-side` no longer uses this capability (C-30 item 1). "Used by" drops that stage. Source added. |
| C-24 / Q-141 | `ontologies/product-team/knowledge-catalog/specifications/incident-intake-and-reporting.feature` | Header: C-24 recorded under decisions; "adapting an approved emergency message" and "how customers are told of a breach" removed from "Not covered" (both settled). The emergency scenario now says the message comes from Emergency communications coordination and is delivered, unchanged, through this capability. |
| C-24 / Q-141 | `ontologies/product-team/tools/operations/support-request-handling.yaml` | Operation `pt:operation/support-request-handling/issue-emergency-message` removed (with it, permission `pt:permission/support-request-handling/issue-emergency-message`, which `generate_tools.py` drops from `permissions.yaml` and `access-capabilities.yaml`). Header comment and a new open question say why. |
| C-24 / Q-141 | `ontologies/product-team/knowledge-catalog/contracts/support-request-handling.md` | Input row "The approved outside message" and output row "The approved outside message, delivered" removed; a "Not an input either" note added. Precondition 3 and guarantee 5 rewritten (kept by number, so the tool design's references hold): no emergency message is delivered through this capability. The two emergency error rows (`mgmt.not-ready.emergency-not-declared`, `mgmt.not-ready.communication-not-approved`) removed and the Error behaviour prose says so; Rules enforced, intro, Links and open question 7 updated; source added. |
| C-24 / Q-141 | `ontologies/product-team/knowledge-catalog/capabilities/support-request-handling.md` | "Starts when" drops the emergency case; the Exception now says the emergency message is not delivered here; Where it sits, Contract and open question 7 updated (open question 7 also lists the `pt:journey/emergency-referral` stage 4 point below); source added. |
| C-24 / Q-141 | `ontologies/product-team/knowledge-catalog/specifications/support-request-handling.feature` | Scenario "In a declared emergency the team delivers the approved outside message to its own customers" replaced by "In a declared emergency the approved outside message is not delivered through support request handling" (outcome changed by The Board's answer C-24); header updated. |
| C-30 item 1 / Q-137 | `ontologies/product-team/knowledge-catalog/capabilities/customer-breach-notice-delivery.md` | "Used by" adds `pt:journey/security-incident-product-side` stage 6, with the Customer success partner added to the stage's roles. |
| Q-140 | `ontologies/product-team/tools/operations/feedback-collection-and-consolidation.yaml` | Event `pt:event/feedback-collection-and-consolidation/feedback-consolidated` dropped; output "The body of feedback, for the roadmap" dropped from `record-feedback`. Also, because the agreed wording says consolidated feedback crosses only through stated needs, `list-feedback` no longer outputs "The body of feedback, for the roadmap" to `pt:role/roadmap-steward` and no longer lists that role as a caller (see Open points: this second change is derived from the wording, not named in it). New open question records the fallback (a `consumes` on Improvement outcome review only), not applied. |
| Q-140 | `ontologies/product-team/knowledge-catalog/contracts/feedback-collection-and-consolidation.md` | Output row "The body of feedback, for the roadmap" replaced by a "Not an output" note; intro no longer promises the Roadmap steward; Links name Q-140; new open question 7 (settled, with the fallback and the Business analyst point left open); source added. |
| Q-140 | `ontologies/product-team/knowledge-catalog/contracts/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md` (owned by Customer feedback & discovery) | Exposed row "The body of feedback" removed with a "Not exposed" note; intro, Permitted interactions and open questions 2 and 3 narrowed to stated needs; the error row `pt.not-found.consolidated-feedback-not-found` removed (nothing of the body of feedback crosses); open question 4 settled; source added. |
| Q-140 | `ontologies/product-team/knowledge-catalog/capabilities/feedback-collection-and-consolidation.md` | "Ends when": the body of feedback reaches the roadmap only through stated needs; source added. |
| Q-093 (W-47) | `ontologies/product-team/knowledge-catalog/contracts/service-credit-and-refund-decisions.md` | New input row "Governance's answer on an above-limit credit or refund" (from Governance, Above-limit price decision; conditional). Output "An above-limit credit or refund, for decision" now goes to Governance, `mgmt:capability/above-limit-price-decision`, as a request (Go-to-Market 7 route). Guarantee 8 reworded (recorded exception, limit unchanged, applied once the exception exists). Error row `pt.not-ready.above-limit-item-not-decided`: next step is a request to Governance. Related capabilities gains the `precedes` edge. Open question 1 settled as to where; open question 3 names the missing row. Sources add pt-022 and ROUND-2-OUTCOME (Q-090, Q-093). |
| Q-093 | `ontologies/product-team/tools/operations/service-credit-and-refund-decisions.yaml` | `approve-credit-or-refund-decision` gains the conditional input "Governance's answer on an above-limit credit or refund" from `mgmt:subdomain/governance`; `open_note` updated; new tool-design open question: no operation sends the above-limit request yet. |
| Q-093 | `ontologies/product-team/knowledge-catalog/contracts/customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided.md` | The combined limit row split: the "no value or measure" case keeps `pt.undecided.credit-or-refund-against-pricing-limit`; the "above the limit" case now gives `pt.not-ready.above-limit-item-not-decided` (with the Management code named until its owners retire it). Open question 3 settled as to what happens above the limit; source added. |
| Q-093 | `ontologies/product-team/knowledge-catalog/capabilities/service-credit-and-refund-decisions.md` | Exception "The limit is checked once" names the request to Governance and Above-limit price decision. |

## Graph changes needed

Product Team graph (`ontologies/product-team/knowledge-graph/graph.yaml`) unless said.

| Item | Change (exact ids) |
| --- | --- |
| C-30 item 1 / Q-137 | `pt:journey/security-incident-product-side`, stage 6 "Customer and regulator notice": remove the edge `pt:journey/security-incident-product-side` `uses` `pt:capability/incident-intake-and-reporting` (props `stage: 6`); add `pt:journey/security-incident-product-side` `uses` `pt:capability/customer-breach-notice-delivery` (props `stage: 6`); keep `uses` `bss:capability/breach-notification` (stage 6); add `pt:role/customer-success-partner` to the stage's `roles` (now `bss:role/privacy-officer`, `pt:role/support-specialist`). Gap unchanged. |
| Q-093 (W-47) | New edge `pt:capability/service-credit-and-refund-decisions` `precedes` `mgmt:capability/above-limit-price-decision`, props `basis: "open register pt-022; Finance 11; open register 2, Q-093"`, `condition: "Only for a credit or refund above the team pricing limit"`, `note: "precedes, not requires, as for price-setting (mgmt2-010): the team's request comes before Governance's recorded exception."` |
| C-24 / Q-141 (implied, not named by the source) | `pt:journey/emergency-referral`, stage 4 "Delivery of approved messages to the team's customers", uses `pt:capability/support-request-handling` (graph line about 19747). C-24 says Support request handling stops delivering the message, so that `uses` contradicts the decision. The source names no stage change: listed for the Product Team steward, who may replace it with `uses` `pt:capability/incident-intake-and-reporting` (stage 4) or list it. This domain's round-1 file said no journey used Support request handling for the delivery; that was wrong for this journey. |
| Q-140 (implied, not named) | The journeys that put `pt:role/roadmap-steward` beside the gathering of feedback (`pt:journey/roadmap-agreement` or the journey labelled *Agreeing the product roadmap*, stage 2; *Reviewing whether an improvement achieved its aim*, stage 3): no `uses` edge changes; listed only, in case the steward rewords a stage. |

No node is added or removed.

## Error codes needed

| Team | Code | Action |
| --- | --- | --- |
| management | `mgmt.undecided.emergency-message-adaptation` | Retire (W-62, Q-141). No Product Team contract table or tool design cites it (only prose saying it is no longer raised). Management citations are `mgmt-strategy-governance`'s. Replacement: `mgmt.not-ready.communication-not-approved`. |
| management | `mgmt.not-ready.emergency-not-declared`, `mgmt.not-ready.communication-not-approved` | Narrow "Raised by" / users if errors.md lists `pt:catalog/contract/support-request-handling`: it no longer raises them; `pt:catalog/contract/incident-intake-and-reporting` still does. |
| product-team | `pt.not-found.consolidated-feedback-not-found` | Narrow "Raised by" in `ontologies/product-team/knowledge-catalog/contracts/errors.md` (line about 601): remove `pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs` (Q-140); it stays raised by `feedback-collection-and-consolidation` and `feedback-loop-closure`. |
| product-team | `pt.not-ready.above-limit-item-not-decided` | Widen "Raised by" to add `pt:catalog/contract/customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided`, and the meaning to name the request to Governance (Above-limit price decision) for a credit or refund (Q-093). |
| business-support | `bss.undecided.credit-or-refund-outside-pricing-limit` | Retire (W-47, Q-093); no Product Team file cites it. |
| business-support | `bss.undecided.no-product-results-baseline` | Retire (W-45, Q-090); no Product Team file cites it. |
| management | `mgmt.undecided.credit-or-refund-above-pricing-limit` | Not this domain's to retire. `mgmt-strategy-governance` agreed in round 1 to retire it, replaced by `pt.not-ready.above-limit-item-not-decided`; it needs `mgmt-finance-investor-relations` (owner of `refund-and-credit-issuance`). Still cited in this domain's cross-domain contract only as "on the Management side ... until its owners retire it"; remove that mention when it retires. |

No code added.

## Context-map links implied

| From | To | Teams | Label | Source |
| --- | --- | --- | --- | --- |
| Customer success & accounts (`pt:subdomain/customer-success-accounts`) | Governance (`mgmt:subdomain/governance`) | Product Team and Management Team (both maps) | "Above-limit credit or refund: the team's request; Governance's recorded exception or decline back" (two-way) | ROUND-2-OUTCOME Q-093 ("a context-map row for the cartographer"); W-47; pt-022. Needs no further agreement: `mgmt-strategy-governance` consented under Q-093. |

No row changes for C-24 (the emergency-message row ends in Customer support, where Incident intake and reporting sits), Q-137 (Privacy & data protection to Customer success & accounts is already drawn, pt-056) or Q-140 (the row "feedback & needs" stays; it carries stated needs).

## Other domains' files

| Item | Agent | File | Change |
| --- | --- | --- | --- |
| C-24 / Q-141 | `mgmt-strategy-governance` | `ontologies/management/tools/operations/corporate-communications.yaml` (event at line 214) and `ontologies/management/knowledge-catalog/contracts/brand-corporate-communications-to-customer-support-emergency-messages.md` | Remove `mgmt:event/corporate-communications/emergency-message-approved`; in the cross-domain contract, name `pt:capability/incident-intake-and-reporting` (operation `issue-emergency-message`) as the receiver in Customer support and Emergency communications coordination as the one emitter. |
| C-24 / Q-141 | `mgmt-strategy-governance` | `ontologies/management/tools/operations/emergency-communications-coordination.yaml` (open question at line 223) | Mark settled: one emitter, consumed by `pt:operation/incident-intake-and-reporting/issue-emergency-message`. |
| Q-140 | `pt-product-evolution` | `ontologies/product-team/tools/operations/roadmap-prioritization.yaml` | Nothing to add: no consumer of the body of feedback. Its first open question already explains why; it may now cite Q-140 as settled. |
| Q-093 | `mgmt-strategy-governance` | `ontologies/management/tools/operations/above-limit-price-decision.yaml` and its contract | Name Customer success & accounts (`pt:capability/service-credit-and-refund-decisions`) as a source of requests for a credit or refund, beside Price setting, if not already; the decision back goes to `pt:subdomain/customer-success-accounts`. |
| Q-093 | `mgmt-finance-investor-relations` | `ontologies/management/knowledge-catalog/contracts/refund-and-credit-issuance.md` (line 73) and `tools/operations/refund-and-credit-issuance.yaml` (line 66) | Retire `mgmt.undecided.credit-or-refund-above-pricing-limit` with `mgmt-strategy-governance`; state that a credit or refund above the limit is applied once Governance's recorded exception exists. |

## Open points

| Item | Why it is open |
| --- | --- |
| Q-140, `list-feedback` | The agreed wording names the event and the `record-feedback` output only. This pass also removed the Roadmap steward's read in `list-feedback`, because "consolidated feedback crosses only through stated needs" leaves no ground for it. If the steward reads Q-140 more narrowly, restore the output and the caller in `feedback-collection-and-consolidation.yaml`. |
| Q-140, Business analyst | `list-feedback` still lets `pt:role/business-analyst` (Business analytics, Go-to-Market) read the body of feedback for an improvement review. Q-140 does not name it; with `bss-data-management-security`'s condition (no person named without a privacy check), it is for `pt-go-to-market` and `pt-product-evolution`. Not chosen. |
| Q-093, the sending operation | No operation sends the above-limit request, and no event carries it or Governance's answer. Q-093 names an edge, an input row and a row, not a command (C-06 has none for this domain). A command would be a Proposal of this domain for The Board. |
| C-24, `pt:journey/emergency-referral` stage 4 | See Graph changes needed: implied, not named. |
| C-24, competency questions and journey map | `ontologies/product-team/domain-models/competency-questions.md` and the generated journey map may still describe Support request handling delivering the emergency message; not this pass's files. |
| Q-130 | This domain's 17 doubtful codes stay open (policy content, evidence and rows for other agents), as consented. |
| Checks | Not run in this pass. |
