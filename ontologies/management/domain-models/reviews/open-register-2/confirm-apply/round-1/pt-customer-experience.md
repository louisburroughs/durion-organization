---
id: mgmt:review/open-register-2-confirm-round-1-pt-customer-experience
status: draft
owner: pt-customer-experience
---

# Round 1, pt-customer-experience

Answers to the T items in [`../QUESTIONS.md`](../QUESTIONS.md) that name `pt-customer-experience` (Q-093, Q-137, Q-141), and to Q-014, Q-047, Q-126 and Q-130 as far as they cover codes in the Customer Experience domain. Brief: [`../ROUND-1.md`](../ROUND-1.md). Recorded decisions checked: `ontologies/product-team/domain-models/decisions-steward-survey.md`, `ontologies/management/domain-models/decisions-steward-survey.md`, `../../CONFIRMATIONS.md`, `../../FINAL-SET.md` and `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md`. No policy content is given: no limit, figure or period.

## Q-093: credit or refund above the team pricing limit

**Already settled**, as to the route: yes, it takes the Go-to-Market 7 route (a request to Governance).

- `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md`, row pt-022: Governance's answer to a price request "approves that one price (or credit or refund) as a recorded exception and does not change the team pricing limit"; the capability that decides it is `mgmt:capability/above-limit-price-decision` in `mgmt:subdomain/governance`, whose graph description already reads "a team's request for a price, service credit or refund above the team pricing limit".
- `ontologies/product-team/domain-models/decisions-steward-survey.md`, Finance 11: above a limit the team may plan the item but the Management Team decides it.
- `ontologies/management/domain-models/decisions-steward-survey.md`, row mgmt2-010: the edge is conditional on "a price, credit or refund outside the team pricing limit".

What the settled answer leaves as work, on this domain's side (an **Answer**, not a new decision; needs agreement from `mgmt-strategy-governance` for the Management side):

1. Edge `pt:capability/service-credit-and-refund-decisions` `precedes` `mgmt:capability/above-limit-price-decision`, props `basis: "FINAL-SET pt-022; Finance 11"` and `condition: "only for a credit or refund above the team pricing limit"`. mgmt2-010 drew the edge from `pt:capability/price-setting` only, but credits and refunds are decided in `service-credit-and-refund-decisions` (Customer success & accounts), not in Price setting. `precedes`, not `requires`, for the reason mgmt2-010 gives.
2. In `ontologies/product-team/knowledge-catalog/contracts/service-credit-and-refund-decisions.md`: the input row "An above-limit credit or refund, for decision" names Governance (`mgmt:capability/above-limit-price-decision`) as where it goes; open question 1's "which Management subdomain receives it" is settled by pt-022. `pt.not-ready.above-limit-item-not-decided` stays as the error, next step "Sends it to Governance (Above-limit price decision) as a request".
3. `mgmt.undecided.credit-or-refund-above-pricing-limit` (lists-management 1b #71, cited in `customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided.md`) can be retired: what issuance does above the limit is answered (nothing is issued on the team's decision; Governance decides the one case). Replacement in that contract: `pt.not-ready.above-limit-item-not-decided`. The retirement itself is for `mgmt-finance-investor-relations` (Revenue collection & billing operations) and `mgmt-strategy-governance`, who own the code.
4. A context-map row "Customer success & accounts | Governance | above-limit credit or refund request; decision back" is missing in both the Product Team and the Management context maps (no row found). For `context-map-cartographer`, after the two Management agents agree.

What stays open and is not touched by this answer: the limit's value and measure (`pt.undecided.credit-or-refund-against-pricing-limit`, policy content; see Q-130).

## Q-137: stage 6 of `pt:journey/security-incident-product-side`

**Answer: change.** Stage 6 "Customer and regulator notice" `uses` `bss:capability/breach-notification` and `pt:capability/customer-breach-notice-delivery`; the `uses` edge from the journey to `pt:capability/incident-intake-and-reporting` at stage 6 is removed. Stage 6 roles add `pt:role/customer-success-partner` (owner of Customer breach notice delivery) beside `bss:role/privacy-officer` and `pt:role/support-specialist` (who delivers through Customer support). The stage's gap stays as it is.

Why: open register pt-056 and confirmation 16 put every breach notice to customers through Customer breach notice delivery; the incident intake contract now says, precondition 5 and guarantee 4, that no breach notice is given through it; and the graph already has `pt:capability/customer-breach-notice-delivery` `requires` `bss:capability/breach-notification` (basis pt2-001). Keeping incident intake at that stage would show a route the contract forbids.

Needs agreement from `pt-product-development`: the journey's home domain is Product Development. What would change my mind: if `pt-product-development` wants the stage also to cover an ordinary incident notice for a security incident that Privacy & data protection decides is not a notifiable breach. That is then a branch of the stage (`props.branches`, CONFIRMATIONS), with incident intake on the "not a breach" branch only, not a plain `uses` beside Breach notification.

## Q-141: which capability delivers the approved emergency message

**Answer: `pt:capability/incident-intake-and-reporting`.** `support-request-handling` stops delivering it.

Why:

- The graph's description of Incident intake and reporting already includes "in a declared emergency, by delivering the Management-approved messages to the team's own customers"; Support request handling's does not.
- Both journeys that have an emergency delivery stage use Incident intake and reporting: `pt:journey/incident-customer-communication` stage 4 and `mgmt:journey/emergency-communications` stage 5. No journey uses Support request handling for it.
- Its mode (`ai-led-human-approved`) fits delivering an approved text; Support request handling's primary mode is `ai-autonomous`.

Changes this implies, in this domain only:

1. `ontologies/product-team/tools/operations/incident-intake-and-reporting.yaml`, operation `issue-emergency-message`: `events` `consumes` the one Management `emergency-message-approved` event that Management names, on `mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages`, counterpart Brand & corporate communications.
2. `ontologies/product-team/tools/operations/support-request-handling.yaml`: operation `issue-emergency-message` removed, with its permission (reassembled by `generate_tools.py`).
3. `ontologies/product-team/knowledge-catalog/contracts/support-request-handling.md`: the "approved outside message" input row, precondition 3, guarantee 5 and the two emergency error rows (`mgmt.not-ready.emergency-not-declared`, `mgmt.not-ready.communication-not-approved`) removed; a "Not an input" note says the emergency message is delivered by Incident intake and reporting, and customers' replies to it come in as ordinary support requests. The capability entry and specification follow (the scenario on delivering the approved message moves to, or already sits in, Incident intake and reporting's specification). Incident intake and reporting open question 4 is settled.
4. `mgmt:catalog/contract/brand-corporate-communications-to-customer-support-emergency-messages` keeps ending in Customer support, which is where Incident intake and reporting sits; no context-map row changes.

What I need from Management (`mgmt-strategy-governance`, `mgmt-risk-compliance`): which of `mgmt:event/corporate-communications/emergency-message-approved` and `mgmt:event/emergency-communications-coordination/emergency-message-approved` is the one emitted to the team; the other emitter drops it or stops naming the Product Team as consumer. I do not choose: it is their side. (For their information only: `pt:journey/incident-customer-communication` stage 4 uses `mgmt:capability/emergency-communications-coordination`.) What would change my mind: Management showing that the emergency message reaches customers through the support channel as a reply to their requests rather than as a notice sent out.

## Q-014

**Stand aside.** `mgmt.undecided.personal-stake-in-decision` is not cited in this domain.

## Q-047

**Stand aside** on the six named codes: none is in this domain. One code on the Management doubtful lists names this domain, `mgmt.undecided.credit-or-refund-above-pricing-limit` (lists-management 1b #71): see Q-093, point 3.

## Q-126

**Stand aside.** No Technical code listed is cited in this domain.

## Q-130: this domain's 17 doubtful codes (lists-product-team 1b)

**Answer: all 17 stay open this round.** None is retired by a recorded decision. Q-093 above does not retire #43. By kind:

| Kind | Codes | Why |
| --- | --- | --- |
| Policy content (P) | #43 `pt.undecided.credit-or-refund-against-pricing-limit`; #87 `pt.undecided.support-measures-undefined` | The limit's value and measure, and the support measures, are policy content. Neither is a team design choice. |
| Needs another domain's policy (P) | #51 `pt.undecided.customer-feedback-personal-data` | What happens to a feedback item that names a person rests on Business Support's privacy policy (`bss-data-management-security`); this domain applies it, it does not write it. |
| Missing context-map row (T, later) | #7 `discovery-findings-handover`, #39 `expansion-handover-not-agreed`, #40 `off-boarding-handover-not-agreed`, #44 `credit-or-refund-handover-not-agreed`, #50 `account-health-handover-not-agreed`, #56 `roadmap-outcome-handover-not-agreed`, #71 `launch-readiness-handover-not-agreed`, #82 `support-patterns-to-catalog-handover-not-agreed`, #88 `account-review-handover-not-agreed`, #90 `training-route-to-customers`, #91 `support-design-to-team-decision-handover-not-agreed` (all `pt.undecided.`) | Each waits for a named row and message with another domain. They are team design choices, but each needs the other domain's agent, so they belong in a later consent round with those agents, not in a retirement now. |
| Content not stated (T, later) | #38 `pt.undecided.expansion-beyond-set-plans`; #52 `pt.undecided.feedback-reply-content`; #83 `pt.undecided.customers-told-of-corrected-content` | #38 needs `pt-go-to-market` (an offer no set plan covers is pricing). #52 is this domain's own design and can be answered in a later round. #83 needs `pt-product-ontology` (Product Ontology 13 covers answers, not help content). |

## Proposals

None beyond the exact answers above. The edge in Q-093 point 1 and the removal in Q-141 come from recorded decisions and the existing graph. They are not invented.
