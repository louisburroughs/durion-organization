---
id: mgmt:domain-model/review/open-register-2/confirm-apply/bss-procurement-advisory
status: draft
owner: Business Support Team (Procurement Advisory)
---

# Confirm-apply, step 2: bss-procurement-advisory

Carries The Board's confirmations of 10 December 2026 ([`../CONFIRMATIONS.md`](../CONFIRMATIONS.md)) into the files of Procurement Advisory (Sourcing & purchasing advice, Vendor management advice), following [`BRIEF.md`](BRIEF.md), step 2, and the worklist [`lists-business-support.md`](lists-business-support.md).

What reaches this domain:

- **Points 1, 2, 3, 5, 9, 10, 13, 14, 19, 20:** none touches a Procurement Advisory file (checked against `LEFT-OPEN.md`, "To confirm", and the four lists). Nothing changed for them.
- **Point 15:** none of its codes is a `bss.` code of this domain, and no Procurement Advisory file cites any of them (lists-business-support.md, list 2). Nothing changed.
- **Point 16:** 9 settled matches and 8 doubtful codes name `bss-procurement-advisory` as owner or co-owner. Applied below.
- **Point 23:** 10 warnings for this domain's tool designs, all "emitted, not consumed". One fixed in this domain's files; the other sides are named below.
- **Points 8 and 21:** not addressed to this agent.

No shell was available: `validate_catalog.py`, `validate_tools.py`, `generate_tools.py` and `generate_catalog_index.py` were not run. No file changed here calls Governance a team or names a person.

## Changed

Paths are under `ontologies/business-support/`.

| Point | File | What changed |
| --- | --- | --- |
| 16 (`renewal-advice-for-customer-contract`, Legal 8) | `knowledge-catalog/contracts/renewal-and-exit-advice.md` | New guarantee 11: a customer contract renewal is not advised here; the team is pointed to Contract support, where contract obligation advice is widened to customer renewals. Error row removed; "No longer an error" paragraph added naming the retired code. Open question 1 marked settled (the steward's question now only whether stage 2 also `uses` contract obligation advice). "Related capabilities" note on `pt:capability/renewal-management` cites guarantee 11. Source line Legal 8 |
| 16 (same) | `knowledge-catalog/specifications/renewal-and-exit-advice.feature` | Scenario added: "A customer contract renewal is pointed to Contract support" (states only Legal 8). Header source and "not covered" comment updated |
| 16 (same) | `knowledge-catalog/capabilities/renewal-and-exit-advice.md` | Exception added (customer contract, Legal 8); the "Not settled" bullet removed; open question 1 marked settled (the graph no longer records the stage 2 gap). Source line Legal 8 |
| 16 (same) | `tools/operations/renewal-and-exit-advice.yaml` | `propose-renewal-and-exit-advice`: `when_not_to_use` points a customer contract to Contract support; guarantee 11 added; code removed from `errors`; `open_note` and the `open_questions` line on customer contracts reworded |
| 16 (`dependency-advice-after-vendor-loss`, Finance 15, bss-086) | `knowledge-catalog/contracts/vendor-dependency-advice.md` | Error row removed; "No longer an error" paragraph: the team is pointed to Renewal and exit advice for the way out (guarantee 8), code retired; whether this capability leaves the failure stages stays a graph question (open question 3). Source line bss-086 |
| 16 (same) | `tools/operations/vendor-dependency-advice.yaml` | `propose-vendor-dependency-advice`: code removed from `errors`; guarantee 8 added; input note on "What brings the request" says the team is pointed to Renewal and exit advice |
| 16 (`vendor-non-conformance-handling`, Legal 3) | `knowledge-catalog/contracts/vendor-security-requirements-guidance.md` | New guarantee 10: for any vendor, a "not met" is a risk the owning team handles by an exception in Security policy & risk, a compensating control, or not buying; nobody accepts it above appetite; the result is signed off, not the purchase; this capability chooses none. Error row removed; "No longer errors" list; open question 4 marked settled in part. Sources Legal 3 and bss-041 |
| 16 (same) | `knowledge-catalog/specifications/vendor-security-requirements-guidance.feature` | Scenario added: "A vendor that does not meet a requirement is a risk the owning team handles" (states only Legal 3 and guarantee 5's "chooses nothing"). Header updated |
| 16 (same) | `knowledge-catalog/capabilities/vendor-security-requirements-guidance.md` | Exception added (any vendor, Legal 3); "Not settled" bullet on "not met" removed; open question 4 marked settled, the journey's stage 4 gap left for the graph |
| 16 (same) | `tools/operations/vendor-security-requirements-guidance.yaml` | `propose-vendor-check-result` and `approve-vendor-check-result`: `when_not_to_use` states the Legal 3 route; code removed from `errors`; guarantee 10 added to `approve-`; `open_note` and `open_questions` reworded |
| 16 (`vendor-check-holder`, Legal 3, bss-041) | `knowledge-catalog/contracts/vendor-security-requirements-guidance.md` | Error row removed; "No longer errors" states the check is held in Security policy & risk by Vendor security requirements, which signs off the result; open question 1 rewritten: settled where the check sits; what it leaves for this capability is listed for the steward (see Open points) |
| 16 (same) | `knowledge-catalog/capabilities/vendor-security-requirements-guidance.md` | "Where it sits" paragraph and open question 1 rewritten to the decision; code named retired |
| 16 (same) | `knowledge-catalog/specifications/vendor-security-requirements-guidance.feature` | Header comment: the check is held in Security policy & risk; the second scenario still names the Vendor security liaison as approver pending the steward's answer. No scenario changed |
| 16 (same) | `tools/operations/vendor-security-requirements-guidance.yaml` | `propose-vendor-check-result` and `approve-vendor-check-result`: code removed from `errors`; `open_note` says the check is held in Security policy & risk and whether these operations go is for the steward; `open_questions` line rewritten |
| 16 (`build-or-buy-routing-of-buying-request`, Procurement Advisory 4) | `knowledge-catalog/contracts/sourcing-options-advice.md`, `knowledge-catalog/contracts/purchase-requirements-definition.md` | The sentence that already said the code is not used here now says it is retired. No table or tool design cited it |
| 16 (`quote-not-comparable`, `quote-comparison-against-budget-and-limits`, `quote-comparison-found-wrong-at-review`, Procurement Advisory 1 to 3) | `knowledge-catalog/contracts/quote-comparison.md` | The "No longer errors" paragraph now says the three codes are retired. No table or tool design cited them |
| 16 (`vendor-check-before-choice`, Data Management & Security 12) | none | No contract or tool design cites it; `vendor-selection-guidance` already carries the decision (guarantee 6). Retirement is `errors.md` only |
| 23 | `tools/operations/vendor-security-requirements-guidance.yaml` | Event `bss:event/vendor-security-requirements-guidance/vendor-check-result`: `cross_domain_contract` changed from the "sourcing and vendor advice" contract (whose row names Sourcing & purchasing advice) to `bss:catalog/contract/vendor-management-to-purchasing-outside-services-vendor-management-advice`, the contract of the row "Vendor management advice" that names this subdomain and exposes the approved check result (bss-022, bss2-051). The `open_questions` line says so. The warning stays until a Product Team tool design consumes the event |

### Point 16: confirmation of the steward's matches

Settled list (owner `bss-procurement-advisory`):

| # | Code | Steward's match | Verdict |
| --- | --- | --- | --- |
| 44 | `bss.undecided.build-or-buy-routing-of-buying-request` | Procurement Advisory 4 | Confirmed |
| 47 | `bss.undecided.vendor-non-conformance-handling` (with `bss-data-management-security`) | Legal 3 | Confirmed; this domain's citations removed. The code is also cited by `bss-data-management-security`'s files (Other domains' files) |
| 50 | `bss.undecided.vendor-check-before-choice` | Data Management & Security 12 | Confirmed |
| 54 | `bss.undecided.vendor-check-holder` | open register bss-041 | Confirmed, read with Legal 3 ("Security policy & risk assesses a vendor ... and signs off the result"), which settles it beyond recruiting partners. The role half of the code ("which role approves") is a role question, not an `undecided` condition, and is parked with Management open question 13 |
| 56 | `bss.undecided.quote-comparison-against-budget-and-limits` | Procurement Advisory 2 | Confirmed |
| 57 | `bss.undecided.quote-comparison-found-wrong-at-review` | Procurement Advisory 3 | Confirmed |
| 58 | `bss.undecided.quote-not-comparable` | Procurement Advisory 1 | Confirmed |
| 67 | `bss.undecided.renewal-advice-for-customer-contract` | Legal 8 | Confirmed |
| 70 | `bss.undecided.dependency-advice-after-vendor-loss` | bss-086; Procurement Advisory 8 | Confirmed (the deciding text is Product Team Finance 15, confirmed by bss-086) |

Doubtful list (owner or co-owner `bss-procurement-advisory`), all kept open:

| # | Code | Why kept |
| --- | --- | --- |
| 22 | `bss.undecided.team-budget-handover-to-sourcing` (with `bss-financial-advisory`) | Financial Advisory 7 says the team shares with its advisor and Financial Advisory reads nothing directly; Procurement Advisory 2 records a missing budget as "not given, values missing". Neither says what passes over the row "team budgets" from Pricing, budgeting & expense advisory to Sourcing & purchasing advice, when, or with whose agreement. This domain's files already act on Procurement Advisory 2 meanwhile |
| 35 | `bss.undecided.purchase-requirements-found-wrong-at-review` | Procurement Advisory 3 names a wrong comparison and renewal advice, not wrong requirements |
| 36 | `bss.undecided.request-without-vendor-security-requirements` | Data Management & Security 12 says classification sets which requirements apply; the case of none published is not named |
| 39 | `bss.undecided.vendor-security-requirements-handover-message` (with `bss-data-management-security`) | bss-041 draws rows into Procurement only; no row carries a request, evidence or result between a Product Team and Vendor management advice |
| 43 | `bss.undecided.vendor-sanctions-screening-route` | Legal 2 says screening follows Compliance's programme; the route a team's vendor takes is not stated |
| 45 | `bss.undecided.shared-vendor-pointer-source` | Legal other 19: the rule that determines "shared" does not exist yet, and no row carries the list |
| 46 | `bss.undecided.vendor-check-required` (with `bss-people-enablement`) | People Enablement 10 starts a re-check on a changed requirement for recruiting partners; a re-check before a renewal is not named |
| 61 | `bss.undecided.critical-vendor-not-defined` | "Critical" is not defined by any decision |

## Graph changes needed

For the Business Support steward (`ontologies/business-support/knowledge-graph/graph.yaml`):

1. `bss:journey/vendor-security-check`, stage 4 ("Handling of a vendor that does not conform"): remove the gap "What follows when a vendor cannot meet a requirement (exception, compensating control, or not buying) is not decided." Basis: Legal 3 (steward survey).
2. `bss:journey/contract-renewal-renegotiation-termination`, stage 2: the gap on customer renewals is already gone. Whether the stage should also `uses` `bss:capability/contract-obligation-advice` (for a customer contract, Legal 8) is for `bss-legal` to say; no edge is proposed here.
3. Not to apply until the steward answers Open point 1: if the vendor check leaves `bss:capability/vendor-security-requirements-guidance`, stage 3 of `bss:journey/recruiting-partner-engagement` (and the check stages of `bss:journey/vendor-security-check`, `vendor-selection-advice`, `vendor-renewal-or-exit-advice`, `recruiting-partner-sourcing-advice`, `external-training-programme-adoption`) would `uses` `bss:capability/vendor-security-requirements`; the `precedes` edges from `vendor-security-requirements-guidance` to `vendor-selection-guidance` and `pt:capability/team-vendor-management` would follow.

## Error codes needed

For the Business Support steward (`knowledge-catalog/contracts/errors.md`), in the row style already used for retired codes ("Settled and retired: ..."):

- retire `bss.undecided.build-or-buy-routing-of-buying-request` (Procurement Advisory 4)
- retire `bss.undecided.vendor-check-before-choice` (Data Management & Security 12)
- retire `bss.undecided.vendor-check-holder` (Legal 3; open register bss-041)
- retire `bss.undecided.quote-comparison-against-budget-and-limits` (Procurement Advisory 2)
- retire `bss.undecided.quote-comparison-found-wrong-at-review` (Procurement Advisory 3)
- retire `bss.undecided.quote-not-comparable` (Procurement Advisory 1)
- retire `bss.undecided.renewal-advice-for-customer-contract` (Legal 8)
- retire `bss.undecided.dependency-advice-after-vendor-loss` (Product Team Finance 15; open register bss-086)
- retire `bss.undecided.vendor-non-conformance-handling` (Legal 3), once `bss-data-management-security` confirms and removes its own citations (Other domains' files)

No new code is needed: each settled case is now a guarantee, or a pointer to the capability that holds it, as Procurement Advisory 4 was carried before.

## Context-map links implied

None. The event fix uses the existing row "Vendor management advice" (Business Support map section 4; Product Team map, Business Support table). Legal 8 implies no new row from Vendor management advice: the team goes to Contract support itself.

## Domain map

No change.

## Other domains' files

| Agent | File | What is needed |
| --- | --- | --- |
| `bss-data-management-security` | `knowledge-catalog/contracts/vendor-security-requirements.md` (and open question 6), `knowledge-catalog/contracts/security-policy-risk-to-vendor-management-vendor-security-requirements.md`, `knowledge-catalog/contracts/policy-non-conformance-handling.md`, `tools/operations/vendor-security-requirements.yaml`, `tools/operations/policy-non-conformance-handling.yaml` | Confirm `bss.undecided.vendor-non-conformance-handling` (Legal 3) and remove its citations; its own contract's open question 3 already says Legal 3 decides it. Its open question 6 (which capability holds the assessment) is answered by Legal 3 and bss-041 as confirmed here; needs agreement from `bss-data-management-security` on Open point 1 |
| `bss-legal` | `tools/operations/contract-drafting.yaml` | Point 23: `bss:event/purchase-requirements-definition/vendor-contract-facts` (emitted by `hand-over-vendor-contract-facts`, cross-domain contract `sourcing-purchasing-to-contract-support-vendor-contracts`, counterpart `bss:subdomain/contract-support`) has no consumer. The other side is Contract support's `contract-drafting`, which reads the vendor contract facts before drafting; it needs an `events` entry with `direction: consumes` for that id |
| `bss-legal` | `knowledge-catalog/contracts/contract-obligation-advice.md` | Legal 8 widens contract obligation advice to customer renewals; this domain now points teams there (renewal-and-exit-advice guarantee 11). Whether that contract states the widening is for `bss-legal` |
| `pt-finance` | Product Team tool designs in Purchasing & outside services | Point 23: eight Procurement Advisory events cross to `pt:subdomain/purchasing-outside-services` and no Product Team tool design consumes them. The receiving capabilities named by this domain's contracts ("Related capabilities") and by the cross-domain contracts: `bss:event/budget-and-limit-guidance/budget-and-limit-guidance` to `pt:capability/operating-budget-planning`; `bss:event/quote-comparison/quote-comparison` to `pt:capability/product-purchasing`; `bss:event/sourcing-options-advice/sourcing-options` and `bss:event/purchase-requirements-definition/purchase-requirements-drafts` to `pt:capability/product-purchasing` or `pt:capability/outside-service-contracting` (the contracts name no receiving capability; `pt-finance` to choose); `bss:event/vendor-selection-guidance/vendor-selection-guidance` to `pt:capability/outside-service-contracting` or `team-vendor-management`; `bss:event/vendor-performance-review-guidance/vendor-performance-review-guidance` and `bss:event/renewal-and-exit-advice/renewal-and-exit-advice` to `pt:capability/team-vendor-management`; `bss:event/vendor-dependency-advice/vendor-dependency-advice` to `pt:capability/team-vendor-exit-planning`; `bss:event/vendor-security-requirements-guidance/vendor-check-result` to `pt:capability/team-vendor-management` (the receiving side named in `vendor-management-to-purchasing-outside-services-vendor-management-advice`). Each needs a `consumes` entry on the receiving tool design; whether the team's own tools take the advice in as an event at all, or the team reads it, is `pt-finance`'s choice |
| `bss-financial-advisory` | `knowledge-catalog/contracts/expense-advice.md`, `pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets.md`, `tools/operations/expense-advice.yaml` | `bss.undecided.team-budget-handover-to-sourcing` kept open by this agent (doubtful 22); no change unless `bss-financial-advisory` finds a decision that settles it |
| `bss-people-enablement` | `knowledge-catalog/contracts/external-training-programme-sourcing.md`, its capability entry and tool design | `bss.undecided.vendor-check-required` kept open by this agent (doubtful 46) |
| Business Support steward | `domain-models/competency-questions.md` | Competency questions that cite the nine retired codes (lists-business-support.md, "also: competency-questions") keep the old citations; to be updated when the questions are next retested (not this agent's file) |
| Business Support steward | `knowledge-catalog/index.md` and folder indexes; `tools/permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml` | Run `generate_catalog_index.py` and `generate_tools.py` (two scenarios added; tool-design `errors` and guarantees changed; one event's contract changed) |

## Open points

1. **What the settlement of `vendor-check-holder` leaves for Vendor security requirements guidance** (for the steward; would change a capability's owner at stage 3 of `bss:journey/recruiting-partner-engagement` and other stages, and a specification outcome). Legal 3 and bss-041 put the vendor check in Security policy & risk, signed off there by Vendor security requirements. This capability's contract, specification (second scenario, approver the Vendor security liaison) and tool design (`propose-`, `approve-`, `decline-`, `read-vendor-check-result`, event `vendor-check-result`) still describe a check prepared and approved here. Options: (a) remove the check parts, leaving this capability the explanation of the published requirements and the vendor security checklist, with the team receiving the result signed off in Security policy & risk; (b) keep them as the team-facing side of that check (taking the team's request and evidence to it and explaining the signed-off result), with the approval here replaced by the sign-off there. No confirmation names the exact change, so none was chosen. Needs agreement from `bss-data-management-security`. The candidate role holding either side is a role question (Management open question 13).
2. **Point 23, events still without a consumer:** all ten warnings for this domain stay until the receiving tool designs add `consumes` entries (Other domains' files). Nine are Product Team receivers; one (`vendor-contract-facts`) is Contract support's.
3. **Event `bss:event/vendor-dependency-advice/vendor-dependency-advice`** keeps the "sourcing and vendor advice" contract: it carries the main advice (fallback, data return, way out), which the new contract says still travels on that row (its open question 1, bss2-051). Supplier-risk guidance and the checklist (guarantee 9) have no event of their own; none was invented.
4. **Doubtful codes kept open** (eight, table above), and the competency questions that cite retired codes (Other domains' files).
5. Carried from the earlier apply and unchanged: `bss2-051` (whether vendor selection, performance review and renewal and exit advice move to the row "Vendor management advice"; needs `pt-finance`), `bss2-052` (how long before a notice date the warning goes; P), `bss2-048` and `bss2-049` (values and quote elements; P).

## Proposals for The Board

None. Points 8 and 21 are not addressed to `bss-procurement-advisory`.
