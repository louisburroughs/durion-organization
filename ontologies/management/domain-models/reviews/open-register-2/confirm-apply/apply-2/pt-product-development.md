---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/pt-product-development
status: draft
owner: Management Team (Governance)
---

# Second confirmation cycle, Step 1: notes of `pt-product-development`

Step 1 of [`../APPLY-2.md`](../APPLY-2.md), for the Product Team's Product Development domain only (Product design & UX, Product engineering, DevOps, SRE). Sources: [`../BOARD-ANSWERS.md`](../BOARD-ANSWERS.md), [`../ROUND-3-OUTCOME.md`](../ROUND-3-OUTCOME.md), [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md) (read with [`../CHOICES.md`](../CHOICES.md)).

Items that touch this domain: **C-25 / Q-135** (stage 7 of `pt:journey/production-release`), **C-26 / Q-059, Q-064, Q-065** and **Q-063** (vendor-exit edges around `customer-environment-and-data-migration` and `vendor-data-recovery`, both in DevOps), **Q-049** edge 3 (`product-handover` `requires` `on-call-and-operating-procedures`, SRE), **C-30 item 2 / Q-138** (stage 6 of `pt:journey/price-and-plan-change` no longer uses `billing-integration-operation`), **Q-122** (the billing-integration release event), **Q-078** (the DevOps delivery-risk row) and **Q-126** (the "pipeline tooling, CI checks" row label; validation in a Product Team sandbox). Read and found to need nothing in this domain's files: C-30 item 1 / Q-137 (no SRE capability changes), Q-057 (the citations are `pt-product-ontology`'s and already reworded), Q-130 (this domain's 14 doubtful codes all stay open), Q-032 (a context-map label only; `product-trade-classification` already consumes only the programme), C-06, C-14, C-15 (no new capability or command in this domain). No new capability is confirmed in this domain. No check was run.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| Q-049 | `ontologies/product-team/knowledge-catalog/contracts/on-call-and-operating-procedures.md` | Related capabilities: the stale row "`product-handover` precedes this" replaced by the `requires` row (approved runbooks and receiving members on call before a transfer's handover is confirmed; Product Evolution 14; `product-handover` precondition 3), with the condition that it holds for a transfer's handover (stage 7 of `pt:journey/product-transfer`) and is not widened to `pt:journey/product-cover-handover`. "Not reported" paragraph removed. Open question 1: "a `requires` edge ... is listed for the steward" removed. Source added. |
| C-26 items 2, 3; Q-063 | `ontologies/product-team/knowledge-catalog/contracts/customer-environment-and-data-migration.md` | Related capabilities rewritten: `outside-service-contracting` `precedes` this is redrawn onto Vendor data recovery (Q-063 A); `precedes` `supplier-risk-and-exit-planning` removed (C-26 item 2); the `parallel_with` `contract-ending-and-transfer-support` row kept and marked held until `bss-legal` agrees (C-26 item 3); the graph's existing `customer-integration-building` `requires` this capability named. Sources `pt:catalog/contract/outside-service-contracting` and `mgmt:catalog/contract/supplier-risk-and-exit-planning` dropped (no longer related); BOARD-ANSWERS (C-26) and ROUND-2-OUTCOME (Q-063) added. |
| C-26; Q-063 | `ontologies/product-team/knowledge-catalog/capabilities/customer-environment-and-data-migration.md` | Open question 1: the "for The Board (confirmation 8)" sentence replaced by what the cycle decided and what is held. |
| C-26 item 4; Q-063 | `ontologies/product-team/knowledge-catalog/contracts/vendor-data-recovery.md` | Related capabilities: table with `vendor-data-recovery` `requires` `team-vendor-exit-planning` (C-26 item 4) and `outside-service-contracting` `precedes` `vendor-data-recovery` (Q-063 A); the `requires` `bss:capability/contract-ending-and-transfer-support` marked held (C-26 item 3). Sources added. |
| (consistency) | `ontologies/product-team/knowledge-catalog/capabilities/vendor-data-recovery.md` | Exceptions: the stale "whether [customer environment migration] does anything at a vendor exit is its own open question 1" replaced by "does nothing at a vendor exit (settled, Product Development 11, pt2-051)". |
| C-25 | `ontologies/product-team/knowledge-catalog/capabilities/release-planning-and-rollback.md` | Used by: stage 7 of `pt:journey/production-release`, "Periodic delivery-risk input to the team's risk report", added. Source added. |
| C-25 | `ontologies/product-team/knowledge-catalog/contracts/release-planning-and-rollback.md` | Related capabilities: the `precedes` `team-risk-reporting` edge is now in the graph and is the edge behind stage 7 (roles and C-25 named). Open question 7 notes the stage. Source added. |
| C-25 | `ontologies/product-team/knowledge-catalog/capabilities/release-deployment.md` | Used by: `production-release` stage 7 removed (stage 4 stays). Open question 2: "listed for the steward" replaced by the confirmed stage change. Source added. |
| C-30 item 2 | `ontologies/product-team/knowledge-catalog/capabilities/billing-integration-operation.md` | Used by: the `price-and-plan-change` stage 6 row removed. Open question 3: the stage no longer uses this capability; `pt-go-to-market`'s role-and-rename Proposal stays open. Source added. |
| Q-122 | `ontologies/product-team/tools/operations/billing-integration-operation.yaml` | Consumed event id changed from `tech:event/standard-billing-integration/billing-integration-released` to `tech:event/component-maintenance-and-release/billing-integration-released` (the form `tech-architecture-standards` already emits in `component-maintenance-and-release.yaml`, line 278); fact, contract and counterpart (`tech:subdomain/reusable-frameworks-components`, the emitter's subdomain) unchanged. Events open question reworded. |

## Graph changes needed

All in `ontologies/product-team/knowledge-graph/graph.yaml`.

| Item | Change |
| --- | --- |
| C-25 (Q-135) | `pt:journey/production-release`, stage 7 (about line 4060): rename "Reporting of delivery risk" to **"Periodic delivery-risk input to the team's risk report"**; roles `["pt:role/delivery-engineer", "pt:role/work-coordinator"]` (drop `mgmt:role/enterprise-risk-officer`); gap reworded to "What the periodic delivery-risk input holds, and how often it is sent, is Enterprise risk's policy content (mgmt-103)". `props.hands_to`: add "Team risk reporting (pt-management)". |
| C-25 (Q-135) | Remove `pt:journey/production-release` `uses` `pt:capability/release-deployment` with `stage: 7` (about line 20062; the stage 4 use stays). Remove `uses` `mgmt:capability/enterprise-risk-register` `stage: 7` (about line 20067). Add `pt:journey/production-release` `uses` `pt:capability/release-planning-and-rollback`, `props.stage: 7`. The edge `release-planning-and-rollback` `precedes` `team-risk-reporting` (about line 31225) is already there. |
| C-26 item 2 (Q-059) | Remove `pt:capability/customer-environment-and-data-migration` `precedes` `mgmt:capability/supplier-risk-and-exit-planning` (about line 27191). No redraw. |
| Q-063 (option A) | Remove `pt:capability/outside-service-contracting` `precedes` `pt:capability/customer-environment-and-data-migration` (about line 27179). Add `pt:capability/outside-service-contracting` `precedes` `pt:capability/vendor-data-recovery`, `props.basis: "pt:journey/team-vendor-exit stages 3 and 4; open register 2, pt2-051; second confirmation cycle Q-063"`, `props.note: "Stage 3 (contracting of the replacement) before stage 4. Mere order: the recovery does not need the replacement's contract."` |
| C-26 item 4 (Q-065) | Add `pt:capability/vendor-data-recovery` `requires` `pt:capability/team-vendor-exit-planning`, `props.basis: "pt:catalog/contract/vendor-data-recovery precondition 2; second confirmation cycle C-26 item 4"`, `props.note: "A recovery starts only once the team is leaving the vendor."` |
| C-26 item 3 (Q-064) | **Not to apply:** `customer-environment-and-data-migration` `parallel_with` `bss:capability/contract-ending-and-transfer-support` (about line 27185) stays as it is until `bss-legal` agrees the redraw `vendor-data-recovery` `requires` `contract-ending-and-transfer-support`. |
| C-30 item 2 (Q-138) | Remove `pt:journey/price-and-plan-change` `uses` `pt:capability/billing-integration-operation` (stage 6). The stage's roles and name stay as they are (`pt-go-to-market`'s Proposal is open). |
| Q-049 | None: `pt:capability/product-handover` `requires` `pt:capability/on-call-and-operating-procedures` is already at about line 26242 and no `precedes` edge in that direction exists. |

## Error codes needed

None added, retired or widened for this domain. `pt.undecided.delivery-risk-content` stays (raised by `release-planning-and-rollback`; its meaning is Enterprise risk's policy content, now also named in the stage 7 gap). This domain's 14 doubtful codes stay open (Q-130).

## Context-map links implied

| Item | Map(s) | Row |
| --- | --- | --- |
| Q-078 (W-07) | Product Team `context-map.md` line 237, and Management row 290 | **Remove** "DevOps \| delivery risk; risk insight back \| Two-way" and its Management mirror "Product Teams \| Enterprise risk \| Delivery risk; risk insight back". The row 141 "DevOps \| Project management \| Periodic delivery risk ..." stays. The SRE AI-agent rows (Product Team line 257, Management line 310) stay; they are for a later round. |
| Q-126 | Product Team `context-map.md` line 372, and its Technical mirror | **Widen** the label "pipeline tooling, CI checks; lessons from release incidents back ..." to carry "and release practice" (the Technical side's wording, `tech-delivery-practices-tooling`); then `tech.undecided.release-practice-route-to-devops` retires (Technical steward). Both subdomains: DevOps (Product Team) and CI/CD practices & pipeline tooling (Technical Team). |
| Q-032 (W-04) | Product Team line 250, and the Management mirror | Narrow the label "Trade-compliance programme and screening from the Management Team; the product's classification back" so that it carries only the trade-compliance programme and the product's classification back (ROUND-2-OUTCOME Q-032: label "Trade-compliance programme", agreed by `mgmt-risk-compliance`); the screening goes on the Compliance to Sales & customer contracts row. No file of this domain changes. |
| Q-063, C-26 | none | The new edges are inside the Product Team (DevOps and Purchasing & outside services, different domains): stage order only and a precondition already met by the existing Purchasing & outside services hand-over of the decision to leave; no new row is asked for. Whether "the decision to leave the vendor" from Purchasing & outside services to DevOps has a row is checked by the cartographer (I found none by its words in the Product Team map). |

## Other domains' files

| Item | Owner | File | Change |
| --- | --- | --- | --- |
| C-26 item 4; Q-063 | `pt-finance` | `ontologies/product-team/knowledge-catalog/contracts/team-vendor-exit-planning.md` and `.../contracts/outside-service-contracting.md`, Related capabilities | Mirror rows: `vendor-data-recovery` `requires` `team-vendor-exit-planning`; `outside-service-contracting` `precedes` `vendor-data-recovery` (and remove any row naming `customer-environment-and-data-migration` at stage 4; none found by search). |
| C-26 item 3 | `bss-legal` | `ontologies/business-support/knowledge-catalog/contracts/contract-ending-and-transfer-support.md` | Nothing until it agrees the `requires` redraw; its agreement is what C-26 item 3 waits for. |
| C-25 | `pt-management` | `ontologies/product-team/knowledge-catalog/contracts/team-risk-reporting.md` (and its entry) | If it lists journeys or inputs by stage: stage 7 of `pt:journey/production-release` now feeds it, received by the Work coordinator. Not checked line by line. |
| C-30 item 2 | `pt-go-to-market` | its `price-and-plan-change` journey files, if any cite `billing-integration-operation` at stage 6 | Remove the citation. |

## Open points

1. **C-26 item 3** stays held until `bss-legal` agrees; the contract tables of this domain mark it held.
2. **Q-057 optional input row** for `architecture-and-framework-selection` (ADR links from Domain modeling & context mapping): not written; both agents can live without it and no source requires it.
3. **Q-126, validation in a Product Team sandbox** (Experimentation & Innovation 14, Proposal confirmed with the round-2 consent): at a willing team's choice, no gate, data governed by Product Development 15. No source names a change to `sandbox-environment-provisioning`; its guarantee 4 (the team's sandboxes are its own) already fits. Listed, not applied.
4. **When the transfer overlap ends** (on-call and access) is still not stated anywhere.
5. **What the periodic delivery-risk input holds and how often** stays Enterprise risk's policy content (mgmt-103, P).
6. **Checks not run.** `generate_tools.py` and `validate_tools.py` should run after the event-id change in `billing-integration-operation.yaml`; the warning on the old `tech:event/standard-billing-integration/billing-integration-released` should clear once the Technical side no longer emits it.
