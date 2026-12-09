---
id: mgmt:domain-model/review/open-register/apply/pt-customer-experience
status: draft
owner: Management Team (Governance)
---

# Open register apply: pt-customer-experience

Items carried: pt-056, pt-096, pt-108, pt-109 (final set); pt-079, pt-092, pt-106, pt-126 (W rows). pt-107 is a duplicate of bss-096 and pt-114 is settled with nothing to carry; neither was touched. Files are under `ontologies/product-team/`. Every file changed stays `status: draft` and cites `open-register/FINAL-SET.md (<item>)` (for W rows `register-product-team.md (<item>)`); tool designs carry the source as a comment, not a key. No shell was available: the checks were not run.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| pt-056 | `knowledge-catalog/capabilities/customer-breach-notice-delivery.md`, `specifications/customer-breach-notice-delivery.feature`, `contracts/customer-breach-notice-delivery.md`, `tools/operations/customer-breach-notice-delivery.yaml` (all new) | New candidate capability: delivers the approved notice only through the Customer success partner and Customer support, adds no wording, `requires` the new row from Privacy & data protection, `triggers` support-request-handling. Mode ai-led-human-approved; 5 scenarios; 5 guarantees; 2 operations (`issue-breach-notice` with approval before effect, `read-breach-notice-delivery`); realization not decided |
| pt-056 | `capabilities/`, `specifications/`, `contracts/`, `tools/operations/` of `service-credit-and-refund-decisions` | Credit after a breach (including in a settlement) is decided here within the team pricing limit, above it by the Management Team; no new capability. Entry exception, 1 scenario, guarantee 11, tool guarantee 11 on the approve operation |
| pt-056 | `capabilities/`, `contracts/`, `tools/operations/` of `support-request-handling` | Open question 1 closed: the capability that tells customers of a breach is `customer-breach-notice-delivery`; the graph's use at stage 3 is to be moved (see Graph changes) |
| pt-109 | `capabilities/support-launch-readiness-confirmation.md`, `specifications/support-launch-readiness-confirmation.feature`, `contracts/support-launch-readiness-confirmation.md`, `tools/operations/support-launch-readiness-confirmation.yaml` (all new) | New candidate capability in Customer support: confirms the support service design is agreed, help content is published and the limits for AI are set; reached only through release education readiness; the team, not this capability, decides to wait or go. Mode ai-led-human-approved (secondary deterministic); 6 scenarios; 3 guarantees; 2 operations (`record-support-readiness-checks`, `approve-support-launch-readiness`, both approved before effect); realization not decided |
| pt-108 | `capabilities/`, `specifications/`, `contracts/`, `tools/operations/` of `customer-training-delivery` | The accessibility check of training is made at the approval of the course material, before launch readiness, with the Technical Team's guidance: precondition 5, guarantee 6, 1 scenario, error row now `pt.not-ready.help-content-accessibility-not-checked`, tool input and approval errors, open question 1 narrowed to the legal standard |
| pt-096 | `capabilities/account-health-monitoring.md`, `contracts/account-health-monitoring.md` | "Needs agreement from pt-product-evolution" replaced by the row being agreed |
| pt-079 | `capabilities/account-expansion.md`, `contracts/account-expansion.md`, `contracts/customer-onboarding.md`, `capabilities/customer-training-delivery.md`, `contracts/customer-training-delivery.md` | Stage order of `pt:journey/account-expansion` stated as setup (4), change of the subscription (5), training (6); the edge between onboarding and subscription order handling reversed in the contract's related-capabilities table; open questions on order closed |
| pt-092 | `capabilities/support-service-design.md`, `contracts/support-service-design.md`, `capabilities/support-request-handling.md`, `contracts/support-request-handling.md` | The read link for promised service levels is stated as a context-map row to be drawn; the missing agreement of `pt-go-to-market` is stated, with the fall-back that the row becomes a question again |
| pt-106 | `contracts/catalog-stewardship-change-control-to-customer-support-grounded-answers.md` | Exposes the correction notice (what was wrong, since when, which answers were wrong; approved by the Catalog steward); permitted interactions say Customer support tells the customers given a wrong answer |
| pt-126 | none | Nothing in my catalog uses the six codes; they are retired in `errors.md` (see Error codes needed) |

## Graph changes needed

Team graph: `ontologies/product-team/knowledge-graph/graph.yaml` unless stated.

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| pt-056 | product-team | Add node `pt:capability/customer-breach-notice-delivery`, type `Capability`, label "Customer breach notice delivery", description "Delivering to the team's customers the breach notice that Privacy & data protection has approved, through the Customer success partner and Customer support, with no wording of its own.", `props.status: candidate`, `props.basis: proposal`, `props.mode: ai-led-human-approved`, `props.provider: in-house`, `props.mode_reason: "AI can prepare the delivery to each affected customer; a person approves that the approved notice goes out as approved, because a wrong or altered notice has legal and customer consequences."`, `sources: ["pt:catalog/capability/customer-breach-notice-delivery", "pt:catalog/contract/customer-breach-notice-delivery"]` |
| pt-056 | product-team | Add edge `pt:capability/customer-breach-notice-delivery` `part_of` `pt:subdomain/customer-success-accounts` |
| pt-056 | product-team | Add edge `pt:capability/customer-breach-notice-delivery` `owned_by` `pt:role/customer-success-partner`; add `pt:role/support-specialist` `relates_to` `pt:capability/customer-breach-notice-delivery` (contributing; "Delivers through Customer support and handles customers' replies") |
| pt-056 | product-team | Add edge `pt:capability/customer-breach-notice-delivery` `triggers` `pt:capability/support-request-handling` (customers' replies) |
| pt-056 | product-team | Add edge `bss:capability/breach-notification` `precedes` `pt:capability/customer-breach-notice-delivery` (implied: the notice is approved before it is delivered; the final answer states the `requires` on the new row and the `triggers`, not this edge, so the steward may leave it out) |
| pt-056 | product-team | Add `documented_by` edges from `pt:capability/customer-breach-notice-delivery` to `pt:specification/customer-breach-notice-delivery` and `pt:contract/customer-breach-notice-delivery` (new `Document` nodes, as for other capabilities); add `relates_to` edge to `pt:domain/customer-experience` as the other capabilities do |
| pt-056 | business-support | In `bss:journey/personal-data-breach-notification`, stage 3 "Notification of customers whose data it is": replace the `uses` edge to `pt:capability/support-request-handling` by a `uses` edge to `pt:capability/customer-breach-notice-delivery` (needs agreement from `bss-data-management-security`; Data Management & Security 7 already puts the telling in Customer success & accounts) |
| pt-109 | product-team | Add node `pt:capability/support-launch-readiness-confirmation`, type `Capability`, label "Support launch readiness confirmation", description "Confirming explicitly, for a launch or major release, that support is ready: the support service design is agreed, help content is published and the limits for AI answering are set.", `props.status: candidate`, `props.basis: proposal`, `props.mode: ai-led-human-approved`, `props.mode_secondary: [deterministic]`, `props.provider: in-house`, `props.mode_reason: "The checks run from records; a person confirms readiness, because the launch depends on it."`, `sources: ["pt:catalog/capability/support-launch-readiness-confirmation", "pt:catalog/contract/support-launch-readiness-confirmation"]` |
| pt-109 | product-team | Add edge `pt:capability/support-launch-readiness-confirmation` `part_of` `pt:subdomain/customer-support`; `owned_by` `pt:role/support-specialist`; `relates_to` `pt:domain/customer-experience`; `documented_by` `pt:specification/support-launch-readiness-confirmation` and `pt:contract/support-launch-readiness-confirmation` |
| pt-109 | product-team | Add edge `pt:journey/release-education-readiness` `uses` `pt:capability/support-launch-readiness-confirmation` with `props.stage: 3` ("Readiness of support"); stages 1, 2 and 4 unchanged. Add edge `pt:capability/support-service-design` `precedes` `pt:capability/support-launch-readiness-confirmation` (implied: the design is agreed before readiness is confirmed) |
| pt-079 | product-team | `pt:journey/account-expansion`: swap stages 4 and 5 so the stages read 4 "Additional setup" (roles `pt:role/onboarding-specialist`) and 5 "Change of the subscription" (roles `pt:role/pricing-steward`, `pt:role/customer-success-partner`), stage 6 "Additional training" unchanged; set the `uses` edge to `pt:capability/customer-onboarding` to `props.stage: 4` and the `uses` edge to `pt:capability/subscription-order-handling` to `props.stage: 5` |
| pt-079 | product-team | Remove edge `pt:capability/subscription-order-handling` `precedes` `pt:capability/customer-onboarding`; add edge `pt:capability/customer-onboarding` `precedes` `pt:capability/subscription-order-handling` (implied by the reorder; mere order, not `requires`). The edge `subscription-order-handling` `precedes` `customer-training-delivery` stays |

## Error codes needed

Team: product-team (`contracts/errors.md`).

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| pt-056 | product-team | `pt.not-ready.breach-notice-row-not-recorded` (new) | A breach notice is to be delivered and the row from Privacy & data protection to Customer success & accounts is not recorded; nothing is delivered on an unrecorded route. Used by `pt:catalog/contract/customer-breach-notice-delivery` |
| pt-056 | product-team | `pt.not-permitted.breach-notice-wording-added-in-delivery` (new) | The notice text is to be written or altered in Customer success & accounts; the approved notice is unchanged and the wording goes to Privacy & data protection. Used by the same contract |
| pt-109 | product-team | `pt.not-ready.support-limits-not-set` (new) | Support readiness is to be confirmed and the limits for AI answering are not set; readiness is not confirmed. Used by `pt:catalog/contract/support-launch-readiness-confirmation` |
| pt-108 | product-team | `pt.not-ready.help-content-accessibility-not-checked` (widen) | Meaning widened to training material: course material approved without the accessibility check is not approved or released; add `pt:catalog/contract/customer-training-delivery` to the contracts that use it |
| pt-108 | product-team | `pt.undecided.training-accessibility-check` (retire) | No contract or tool design uses it now (grep of 9 December 2026: only `errors.md` remains). Keep the row, mark retired; replacement `pt.not-ready.help-content-accessibility-not-checked` |
| pt-126 | product-team | `pt.undecided.currency-and-authoring-boundary` (retire) | Not cited outside `errors.md`; settled by Product Ontology 14 (Help content currency finds, authoring rewrites). Keep the row, mark retired; no replacement code |
| pt-126 | product-team | `pt.undecided.content-update-timing-against-release` (retire) | No contract or tool design uses it; settled by Product Ontology 14 (published at release, reverts on a rollback). Mark retired; no replacement; flag competency-questions.md line 2563 for retest (mgmt-099 rule) |
| pt-126 | product-team | `pt.undecided.alignment-without-agreed-customer-experience-design` (retire) | No contract or tool design uses it; settled by Product Development 13 (no agreed design: alignment recorded as not applicable). Mark retired; no replacement; flag competency-questions.md line 2851 for retest |
| pt-126 | product-team | `pt.undecided.customer-experience-misalignment` (retire) | No contract or tool design uses it; settled by Product Development 13 (a clash is settled by the team's consensus). Mark retired; no replacement; flag competency-questions.md line 2878 for retest |
| pt-126 | product-team | `pt.undecided.customer-integration-approval-before-handback` (retire) | No contract or tool design uses it; settled by Product Development 9 and 10 (approved by the Product engineer role, deployed by DevOps through Release deployment). Mark retired; no replacement; flag competency-questions.md line 2901 and `domain-models/reviews/customer-environment-setup.md` line 20 for retest |
| pt-126 | product-team | `pt.undecided.customer-reply-channel-not-agreed` | Already marked retired in `errors.md`; nothing to do |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| pt-056 | Business Support, Privacy & data protection (Data Management & Security) | Product Team, Customer success & accounts | The decision whether a breach is notified and the approved notice, with the scope as known (the new row Data Management & Security 7 carries; `customer-breach-notice-delivery` `requires` it). Both teams' maps | Customer-supplier service; the cartographer confirms the pattern |
| pt-096 | Product Team, Customer success & accounts | Product Team, Product roadmap & improvement | Account health (`account-health-monitoring`), aggregated and without personal data | Published aggregate; one team, two domains |
| pt-096 | Product Team, Customer success & accounts and Customer support | Customers (external party) | Feedback outcomes (`feedback-loop-closure`), told to customers through these two subdomains, never from Product roadmap & improvement directly | Through the existing anti-corruption-layer rows to customers |
| pt-092 | Product Team, Sales & customer contracts | Product Team, Customer support | Service levels promised (read) from the contract register; agreement of `pt-go-to-market` not recorded (if it objects the row is a question again). Rows from the register to SRE and to Pricing & subscriptions exist | Read-only link; one team, two domains |
| pt-108 | Technical Team, Design systems & UX practices (accessibility practice guidance) | Product Team, Customer onboarding & education | Accessibility guidance covering help content and training; Customer Experience 11 asked for this row in both maps. I did not find it in the Product Team context map when I searched for the wording; the cartographer checks first and draws it once if absent | Published guidance, no approval gate |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| pt-056, pt-092, pt-096, pt-108, pt-109, pt-079 | product-team | None found in `domain-map.md` for Customer Experience: the points were open only in catalog entries and contracts, which are changed above |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| pt-056 | `bss-data-management-security` | Business Support graph (`bss:journey/personal-data-breach-notification` stage 3) and any Business Support entry or contract that names Support request handling at that stage | Use `pt:capability/customer-breach-notice-delivery` at stage 3 instead; needs your agreement |
| pt-056 | `pt-go-to-market` | none | Nothing: the credit decision stays in Service credit and refund decisions |
| pt-092 | `pt-go-to-market` | `contracts/sales-customer-contracts-to-sre-service-levels-promised-to-each-customer.md` and the contract register's entry | Agreement to the read row to Customer support, or an objection (then pt-092 becomes a question) |
| pt-106 | `pt-product-ontology` | `contracts/ontology-grounded-answering.md` (open question 2, input row for the correction notice, error row), `tools/operations/ontology-grounded-answering.yaml`, `contracts/catalog-error-correction.md` | The shared contract now exposes the correction notice: close open question 2 and drop `pt.undecided.correction-notice-on-grounded-answers-row`; after that the steward can retire the code |
| pt-109 | `pt-go-to-market` | `capabilities/product-launch-coordination.md` and contract | Reach support readiness only through `pt:journey/release-education-readiness`; sales readiness in `pt:capability/sales-readiness-confirmation` is your side |
| pt-108 | `pt-product-development` | Accessibility design (Product design & UX) entries | Training material uses the same point and guidance as help content |
| pt-128 | `pt-management`, `pt-product-development` | `domain-models/competency-questions.md` lines 2563, 2851, 2878, 2901 | Retest questions citing the four retired codes (pt-126) |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| pt-056 | Which law governs telling customers of a breach, who tells individuals under a business customer's contract, and the channel and record of delivery are not decided; they stay open in the new entry. The new capability's mode (ai-led-human-approved) and the owner role are the final answer's mode and my proposal for the role; no sourcing proposal was made, so realization is `not_decided` |
| pt-109 | The final answer gives no mode or provider for `support-launch-readiness-confirmation`; ai-led-human-approved with secondary deterministic is my proposal. What "ready" means in full is policy content and stays open. The sales readiness capability (`pt:capability/sales-readiness-confirmation`) does not exist yet; it is `pt-go-to-market`'s |
| pt-108 | Which accessibility standard binds in law (US federal and state, then Canada) stays an evidence question (E) |
| pt-092 | Agreement of `pt-go-to-market` is not recorded; `pt.undecided.promised-service-levels-to-customer-support-not-agreed` stays in `support-service-design` until the row is drawn and agreed (no decision settles it) |
| pt-079 | The reversed edge `customer-onboarding` `precedes` `subscription-order-handling` is my reading of "setup is agreed before the subscription changes"; the steward may keep only the stage reorder |
| pt-126 | The five competency questions citing retired codes need retest by their owners (pt-128) before the rows' "retest" flag can be cleared; the retirement follows the mgmt-099 rule (no contract or tool design uses them) |
| pt-107, pt-114 | Duplicate (bss-096) and nothing to carry: not touched |
