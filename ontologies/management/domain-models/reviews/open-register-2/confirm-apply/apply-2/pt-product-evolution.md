---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/pt-product-evolution
status: draft
owner: Product Team (Product Evolution)
---

# Apply 2, Step 1: `pt-product-evolution` (10 December 2026)

Items read for this domain: C-08 (Q-007), C-31 item 1 and ROUND-3 Q-049 (edge 3), Q-052, Q-089 (a), Q-126, Q-130, Q-139, Q-140 and W-20. No new capability or command is confirmed in this domain (C-06, C-14 and C-15 are other domains').

## Changed

| Source | File | Change |
| --- | --- | --- |
| C-08 B (Q-007) | `ontologies/product-team/knowledge-catalog/contracts/proposed-ontology-drafting.md` | Error row "asked for and no outline has been approved" (`pt.not-ready.proposed-ontology-not-approved`) replaced by a row "asked for and the only outline was declined" with `pt.declined.ontology-outline-not-approved`; a sentence added saying an outline not yet reviewed has no code (guarantee 2 still holds). |
| C-08 B | `ontologies/product-team/knowledge-catalog/contracts/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology.md` | Error row now cites `pt.declined.ontology-outline-not-approved` (declined outline); same sentence on "not yet approved" having no code. |
| C-08 B | `ontologies/product-team/tools/operations/proposed-ontology-drafting.yaml` | `read-proposed-ontology` errors: `pt.not-ready.proposed-ontology-not-approved` replaced by `pt.declined.ontology-outline-not-approved`. `when_not_to_use` says an outline not yet reviewed returns nothing and has no code. |
| Q-052 | `ontologies/product-team/tools/operations/new-venture-proposal.yaml` | `consumes` `mgmt:event/new-venture-authorization/venture-decision-returned` on `record-venture-decision` (contract `mgmt:catalog/contract/product-portfolio-management-to-new-product-ontology-proposals-venture-decisions`); open question reworded. |
| Q-052 | `ontologies/product-team/knowledge-catalog/contracts/new-venture-proposal.md` | Links: the Management venture-decisions cross-domain contract added. |
| Q-052, Q-140 | `ontologies/product-team/tools/operations/roadmap-prioritization.yaml` | `consumes` `mgmt:event/strategic-theme-setting/strategic-themes-published` on `record-prioritization-proposal` (conditional input "Strategic themes"; counterpart `mgmt:subdomain/strategy`). Open question reworded: feedback reaches the roadmap only through stated needs (Q-140); `feedback-consolidated` is not consumed. The contract already says this; unchanged. |
| Q-052 | `ontologies/product-team/tools/operations/product-handover.yaml` | `consumes` `mgmt:event/product-cover-arrangement/cover-arranged` and `.../product-returned-to-team`, both on `propose-product-handover-material`. New conditional input "The return of the product to a team" from `mgmt:subdomain/product-portfolio-management`, `personal_data: false` (the round-2 Proposal, confirmed with the consent). Open questions reworded; a line records the Q-049 edge as transfer only. |
| Q-052, Q-049 | `ontologies/product-team/knowledge-catalog/contracts/product-handover.md` | Input row "The return of the product to a team" added; the cover input names its event. Links: the Management cover contract now named (it exists). Open question 6 settled in part (the return is an input; the content and sender of a hand-back from cover, and a handover to a buyer, stay open). The reported `requires` row to `on-call-and-operating-procedures` marked "in the graph; transfer only, not cover (Q-049)". |
| Q-089 (a) | `ontologies/product-team/knowledge-catalog/contracts/product-business-model-outline.md` | Conditional input "Pricing advice for the proposed product" from Pricing, budgeting & expense advisory (never a precondition; `bss:catalog/policy/financial-advice-is-advisory`, added to `sources`); output "A request for pricing advice" (the team's choice, never a gate); open question 4 settled in part. |
| Q-089 (a) | `ontologies/product-team/tools/operations/product-business-model-outline.yaml` | Same input (`required: conditional`) and request output on `propose-business-model-outline`; open question added on the missing event and contract. |
| Q-139 | `ontologies/product-team/knowledge-catalog/contracts/product-retirement-execution.md` | Precondition 4: data kept under a legal hold or the retention schedule counts as done; Product portfolio management confirms completion; the order (team reports, PPM confirms, then the record). Retirement coordinator input narrowed to the plan, a notice and the report that the team's steps are done; new input "Product portfolio management's confirmation" (from `record-succession-decision`). Output "That the retirement is complete" no longer goes to the Portfolio steward. Error row of `pt.not-ready.retirement-steps-not-complete` widened to "or Product portfolio management has not yet confirmed completion". Open questions 2 and 5 updated; `pt.undecided.retirement-completion-report-not-agreed` stays. |
| Q-139 | `ontologies/product-team/tools/operations/product-retirement-execution.yaml` | `record-retirement-complete`: new required input from `mgmt:subdomain/product-portfolio-management`; the coordinator input renamed to the report that the team's steps are done; output to `mgmt:role/portfolio-steward` dropped; `when_to_use`, `when_not_to_use` and `open_note` updated. |
| Q-139 | `ontologies/product-team/knowledge-catalog/capabilities/product-retirement-execution.md` | Open questions 2 and 5 updated to match. The specification's scenarios are unchanged (none states who confirms completion). |

Not changed, as the sources say: Q-130 (all of this domain's doubtful codes stay open; `succession-case-team-agreement`, the narrowing of `innovation-sharing-prior-steps` and of `local-innovation-trial-decision-undefined` stay Proposals, not settlements); Q-126 (`validation-in-product-team-sandbox`: no step is added before `innovation-sharing` and the run does not pass through `local-innovation-trials`; no file here cites the code); Q-140 (no consumer added in Product roadmap & improvement).

## Q-049: the handover edge

- **Transfer: confirmed.** `pt:capability/product-handover` `requires` `pt:capability/on-call-and-operating-procedures` is right for confirming a **transfer's** handover (stage 7 of `pt:journey/product-transfer`): it is one of the four conditions of Product Evolution 14 and precondition 3 of the `product-handover` contract (error `pt.not-ready.transfer-handover-conditions-not-met`). This domain owns `product-handover` and confirms the edge as `pt-product-development` read it.
- **Cover: not needed, and not widened.** `pt:journey/product-cover-handover` (stage 3, "Handover to the cover") does not need the same dependency. Product Evolution 14 sets the four conditions for a transfer only; for cover, precondition 3 asks only that a person confirm readiness, and what readiness means for cover is not recorded (`pt.undecided.product-receivers-readiness`). Cover is arranged because the team cannot run the product; making approved runbooks a hard condition would put a gate before the product is kept running, which no decision supports. The running procedures already reach the cover as an "always" input of `propose-product-handover-material` (from the Site reliability engineer), which is not the same as a `requires` on approved runbooks.
- The edge in the graph (line 26242) has no `condition`, so it reads as holding for every handover. A condition is needed (below).

## Graph changes needed

All in `ontologies/product-team/knowledge-graph/graph.yaml` (Product Team steward):

1. Edge `pt:capability/product-handover` `requires` `pt:capability/on-call-and-operating-procedures` (line 26242): add `condition: "Only to confirm a transfer's handover (pt:journey/product-transfer stage 7); not the handover to cover (pt:journey/product-cover-handover)"` and add to `basis` "; open register 2, ROUND-3-OUTCOME Q-049". No new edge.
2. No new node, no journey stage change and no removal for this domain.

## Error codes needed

Product Team `contracts/errors.md`:

- **Retire** `pt.not-ready.proposed-ontology-not-approved` (C-08 B). Replacement `pt.declined.ontology-outline-not-approved`; "not yet approved" has no code. After this apply no Product Team contract or tool design cites it (grep `ontologies/product-team/knowledge-catalog/contracts` and `tools/operations`); review notes still do.
- **Widen** `pt.declined.ontology-outline-not-approved`: "Used in" adds `pt:catalog/contract/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology`; meaning unchanged.
- **Widen** `pt.not-ready.retirement-steps-not-complete`: meaning adds "or Product portfolio management has not yet confirmed that the retirement is complete" (Q-139).
- Keep `pt.undecided.retirement-completion-report-not-agreed` (Q-139 says it stays).
- No code added.

## Context-map links implied

| From subdomain (team) | To subdomain (team) | Label | Rests on |
| --- | --- | --- | --- |
| New product & ontology proposals (Product Team) | Pricing, budgeting & expense advisory (Business Support) | Pricing advice for a proposed product, on request, from New product & ontology proposals, and the advice back (two-way) | Q-089 (a), W-12 |
| Product succession & continuity (Product Team) | Product portfolio management (Management) | The report that a retirement's steps are done, and Product portfolio management's confirmation that the retirement is complete (two-way; exact wording is the cartographer's) | Q-139, W-20 |

The cover row ("Cover for a product whose team cannot run it") already exists; the return of the product to a team travels on it (Q-052).

## Other domains' files

| Domain (agent) | File | Change |
| --- | --- | --- |
| Product Development (`pt-product-development`) | `ontologies/product-team/knowledge-catalog/contracts/on-call-and-operating-procedures.md` | As ROUND-3-OUTCOME Q-049 "Leaves for the apply": replace the row "`product-handover` precedes `on-call-and-operating-procedures`" (about line 93) with the `requires` row "Approved runbooks and receiving members on call, before a transfer's handover is confirmed (Product Evolution 14; `product-handover` precondition 3)"; remove the "Not reported" paragraph (about line 98); in open question 1 (about line 112) remove the words listing the `requires` edge for the steward. `pt-product-evolution` agrees to the wording. |
| Business Support (`bss-financial-advisory`) | `ontologies/business-support/tools/operations/pricing-advice.yaml` and a new cross-domain contract for the Q-089 (a) row | The advice for a proposed product needs an event with counterpart `pt:subdomain/new-product-ontology-proposals` (the existing `pricing-options-given` has one counterpart, which Q-053 moves to Pricing & subscriptions) and a cross-domain contract; then this domain adds a `consumes` on `propose-business-model-outline`. The request's `from` in `propose-pricing-options` may then name `pt:subdomain/new-product-ontology-proposals` for this case. |
| Management (`mgmt-strategy-governance`) | `ontologies/management/tools/operations/product-succession-and-retirement.yaml`, `ontologies/management/knowledge-catalog/contracts/product-succession-and-retirement.md` | As Q-139: new output of `record-succession-decision`, "Product portfolio management's confirmation that the retirement is complete (data kept under a legal hold or the retention schedule counted as complete)", to `pt:subdomain/product-succession-continuity`, with the matching output row in the contract. This domain's side now takes it as a required input of `record-retirement-complete`. |

## Open points

- Q-139: until the Product succession & continuity to Product portfolio management row is drawn, the team's report that its steps are done reaches Product portfolio management only through `read-product-retirement` (the Portfolio steward is a caller); no operation or event sends it. Which role confirms completion is R (open question 13); whether the team also agrees completion by consensus stays contract open question 5.
- Q-089 (a): no `consumes` entry until Business Support gives the advice an event and contract for this subdomain (above).
- Q-052: what is handed back from cover and by whom, and a handover to a buyer outside Durion, stay open (`product-handover` contract open question 6).
- Q-130: the three Proposals of this domain (`succession-case-team-agreement`, `innovation-sharing-prior-steps` narrowed, `local-innovation-trial-decision-undefined` narrowed) stay Proposals; their P parts stay with Product portfolio management (whether IP recording must come before sharing) and this domain ("small scale").
- Checks were not run from this pass (no shell here): `validate_catalog.py`, `generate_catalog_index.py --check`, `validate_tools.py` and `generate_tools.py` (the tool designs changed, so `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` may need reassembling) are for the main session.
