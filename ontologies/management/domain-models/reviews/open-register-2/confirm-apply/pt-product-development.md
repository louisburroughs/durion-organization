---
id: mgmt:domain-model/review/open-register-2/confirm-apply/pt-product-development
status: draft
owner: Management Team (Governance)
---

# Carrying through The Board's confirmations of 10 December 2026: notes of `pt-product-development`

Step 2 of [`BRIEF.md`](BRIEF.md), for the Product Team's Product Development domain only (Product design & UX, Product engineering, DevOps, SRE). Sources: [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md), [`../LEFT-OPEN.md`](../LEFT-OPEN.md), [`lists-product-team.md`](lists-product-team.md), [`lists-technical.md`](lists-technical.md), [`lists-business-support.md`](lists-business-support.md), [`lists-management.md`](lists-management.md).

Of the confirmations listed in the brief, only **10** (delivery risk), **15** (codes still cited), **16** (settled codes), **23** (events with no other side) and **8** (proposals) touch this domain. Confirmations 1, 2, 3, 5, 9, 13, 14, 19 and 20 change nothing in this domain's files (checked: none of them names a capability that is `part_of` DevOps, SRE, Product engineering or Product design & UX). I have no shell, so **no check was run**; `generate_tools.py` must be run (an operation was removed and many events were added) before `validate_tools.py`.

## Changed

| Point | File | What changed |
| --- | --- | --- |
| 10 | `ontologies/product-team/knowledge-catalog/contracts/devops-to-enterprise-risk-delivery-risk.md` | `status: retired`; a "Retired on 10 December 2026" notice under the title; two source lines (pt-029, confirmation 10). Body kept as history. |
| 10 | `ontologies/product-team/knowledge-catalog/contracts/release-deployment.md` | Output row "Delivery risk" removed and replaced by a sentence: no delivery risk leaves this capability; the periodic input comes from Release planning and rollback. Error row `pt.undecided.delivery-risk-content` removed. Links: no cross-domain contract; the old one retired. Open question 2 settled. The "promises nothing" line reworded. Sources added. |
| 10 | `ontologies/product-team/knowledge-catalog/capabilities/release-deployment.md` | The Enterprise risk relation is described as removed; new Exceptions bullet "Delivery risk is not reported here"; the "not settled" delivery-risk line removed; open question 2 settled for this capability, with stage 7 of `pt:journey/production-release` listed for the steward. Source added. |
| 10, 23 | `ontologies/product-team/tools/operations/release-deployment.yaml` | Operation `pt:operation/release-deployment/issue-delivery-risk-report` and event `pt:event/release-deployment/delivery-risk-reported` removed (`events: []`); `notify-deployment` `when_not_to_use` points delivery risk to Release planning and rollback; open questions reworded. This clears the point 23 warning on that event. |
| 16 | `ontologies/product-team/knowledge-catalog/contracts/billing-integration-operation.md` | New guarantee 5 (prices and plans are configured by Revenue collection & billing operations from the team's hand-over, without re-checking the price; Go-to-Market 5). The `pt.undecided.billing-service-configuration-split` row is replaced by a `not-permitted` row with a new code. Open question 2 settled. Sources added. |
| 16 | `ontologies/product-team/knowledge-catalog/capabilities/billing-integration-operation.md` | New Exceptions bullet (prices and plans not configured here); the "not settled" line on configuration removed; open question 3 settled, with stage 6 of `pt:journey/price-and-plan-change` listed for the steward. Source added. |
| 16, 23 | `ontologies/product-team/tools/operations/billing-integration-operation.yaml` | `propose-integration-change`: `when_to_use` and `when_not_to_use` reworded to Go-to-Market 5; guarantees `[4, 5]`; error replaced by the new `not-permitted` code; `open_note` names only open question 6. Consumes `tech:event/standard-billing-integration/billing-integration-released` (on `propose-integration-change`). Open question on events reworded. |
| 16 | `ontologies/product-team/knowledge-catalog/contracts/customer-environment-and-data-migration.md` | Input row "Data returned from a leaving vendor" removed. New guarantee 7 (no data held with a leaving vendor is recovered or moved here; Vendor data recovery does). The `pt.undecided.data-migration-at-vendor-exit` row replaced by a `not-permitted` row with a new code. Intro, "promises nothing" line, Related capabilities note (the three edges are for The Board under point 8), Links (the cross-domain contract for the onboarding row now exists) and open question 1 (settled) updated. Sources added. |
| 16 | `ontologies/product-team/knowledge-catalog/capabilities/customer-environment-and-data-migration.md` | Intro, Roles, Starts when, Exceptions, Used by (the `team-vendor-exit` row removed: the graph edge was moved on 10 December 2026) and open questions 1 and 6 brought into line with Product Development 11 and pt2-051. Sources added. |
| 16 | `ontologies/product-team/knowledge-catalog/specifications/customer-environment-and-data-migration.feature` | Header: the vendor exit is no longer "undecided"; it is settled elsewhere (Vendor data recovery). No scenario added. |
| 16, 23 | `ontologies/product-team/tools/operations/customer-environment-and-data-migration.yaml` | `propose-migration-result`: `when_not_to_use` points to Vendor data recovery; guarantees add 7; error list drops `pt.undecided.data-migration-at-vendor-exit` and adds the new `not-permitted` code; `open_note` updated. Consumes `pt:event/customer-onboarding/setup-request`. Header and open questions updated. |
| 16 | `ontologies/product-team/knowledge-catalog/contracts/on-call-and-operating-procedures.md` | New guarantee 6 (both teams hold on-call for an overlap during a transfer; the handover requires receiving members on call; Product Evolution 14 and 15). Error row `pt.undecided.on-call-cover-during-product-transfer` removed. Open question 1 settled (when the overlap ends is not stated). Sources added. |
| 16 | `ontologies/product-team/tools/operations/on-call-and-operating-procedures.yaml` | `record-on-call-duty`: guarantees add 6; error dropped; `open_note` updated. |
| 16 (rejected) | `ontologies/product-team/knowledge-catalog/contracts/production-infrastructure-operation.md` | New guarantee 9 (both teams hold access for an overlap; Identity & access management grants and revokes; Product Evolution 14 and 15). The `pt.undecided.production-access-and-accounts-on-product-transfer` row is **kept**, narrowed to what stays open. Open question 1 marked partly settled. Sources added. |
| 16 (rejected) | `ontologies/product-team/tools/operations/production-infrastructure-operation.yaml` | `request-production-access`: guarantees add 9; `open_note` narrowed. Error kept. |
| 16 (rejected) | `ontologies/product-team/knowledge-catalog/contracts/release-planning-and-rollback.md` | The `pt.undecided.release-approval-not-defined` row and open question 2 narrowed to how a higher-risk release is agreed (who approves is settled, Product Development 7 and 9; conflict 14). Code **kept**. |
| 16 | `ontologies/product-team/knowledge-catalog/contracts/usability-testing.md` | Error row `pt.undecided.usability-session-privacy-safeguards` removed; open question 4 settled (Product Development 15; conflict 24). Source added. |
| 16 | `ontologies/product-team/tools/operations/usability-testing.yaml` | `record-usability-findings`: error dropped; safeguards input note and `open_note` updated. |
| 16 (Business Support code) | `ontologies/product-team/knowledge-catalog/contracts/secure-coding.md` | Error row `bss.undecided.security-policy-exception-route` removed; open question 3 settled (Data Management & Security 11; Product Development 15). |
| 16 (Business Support code) | `ontologies/product-team/tools/operations/secure-coding.yaml` | `check-security-change`: `bss.undecided.security-policy-exception-route` dropped; `open_note` updated. Consumes `bss:event/security-policy-and-standards/security-policy-published` and `.../security-policy-retired` (on `check-security-change`). |
| 16 (Business Support code) | `ontologies/product-team/knowledge-catalog/contracts/production-ai-agent-oversight.md` | Error row narrowed to the retention schedule; `bss.undecided.legal-hold-notice-handover-message` no longer cited; open question 4 says hold notices reach every holder (Data Management & Security 14; bss-059). |
| 16 (Business Support code), 23 | `ontologies/product-team/tools/operations/production-ai-agent-oversight.yaml` | `dispose-agent-action-trail`: `bss.undecided.legal-hold-notice-handover-message` dropped; `open_note` updated. Consumes `tech:event/agent-action-observability/agent-observability-tooling-offered` (on `propose-agent-control-change`). |
| 8 | `ontologies/product-team/knowledge-catalog/contracts/vendor-data-recovery.md`, `../capabilities/vendor-data-recovery.md` | "The `uses` edge is not yet in the graph" corrected (it is); Related capabilities names the two preconditions' sources and points to the point 8 proposals below. |
| 23 | `ontologies/product-team/tools/operations/incident-response.yaml` | Consumes `pt:event/incident-intake-and-reporting/reported-incident` (on `record-incident`), `bss:event/security-incident-response/joint-incident-handling` and `bss:event/out-of-hours-security-response/product-team-reached` (on `record-incident-handling`). |
| 23 | `ontologies/product-team/tools/operations/customer-integration-building.yaml` | Consumes `pt:event/customer-onboarding/integration-request` (on `propose-customer-integration`). |
| 23 | `ontologies/product-team/tools/operations/reliability-monitoring.yaml` | Consumes `pt:event/customer-contract-register/promised-service-levels`, `tech:event/monitoring-tooling-provision/monitoring-tooling-version-offered` and `tech:event/observability-pattern-adoption/observability-practice-offered` (on `record-reliability-review`). |
| 23 | `ontologies/product-team/tools/operations/feature-implementation.yaml` | Consumes `pt:event/work-planning/planned-work`, `pt:event/contract-definition/contract-approved`, `pt:event/mcp-catalog-generation/mcp-tool-catalog-generated` and `tech:event/adoption-support/adoption-help-given` (on `propose-feature-change`). |
| 23 | `ontologies/product-team/tools/operations/delivery-pipeline-operation.yaml` | Consumes seven Technical events on the row "pipeline tooling, CI checks" (pipeline tooling, component inventory tooling, dependency watch tooling, documentation and permissions checks, MCP catalog refresh step, ontology pipeline steps, release and roll-back tooling), all on `propose-pipeline-change` (Product Development 3 and 8: offered tooling is taken into the pipeline as a pipeline change). |
| 23 | `ontologies/product-team/tools/operations/architecture-and-framework-selection.yaml` | Consumes Management's `approved-standard-published` and `standard-retired` (on `propose-architecture-decision`), `exception-granted` and `exception-refused` (on `record-exception-decision`), and Technical `reference-architecture-published`, `standard-guidance-published` and `proposal-shown-as-advice` (on `propose-architecture-decision`). |
| 23 | `ontologies/product-team/tools/operations/live-product-maintenance.yaml` | Consumes `tech:event/component-maintenance-and-release/component-release-published` and `tech:event/technology-transfer-support/transfer-guidance-given` (on `propose-live-product-change`). |
| 23 | `ontologies/product-team/tools/operations/product-trade-classification.yaml` | New `events:` block: consumes `mgmt:event/trade-compliance-programme/programme-version-published` (on `propose-classification`). Open question reworded. |
| 23 | `ontologies/product-team/tools/operations/accessibility-design.yaml`, `product-design-system-upkeep.yaml`, `user-experience-design.yaml` | Consume `tech:event/accessibility-practice-guidance/accessibility-practice-offered` (on `check-design-accessibility`), `tech:event/component-maintenance-and-release/design-system-released` (on `propose-design-system-change`) and `tech:event/design-method-guidance/design-method-offered` (on `propose-design`). |

The consuming operations named for point 23 are this agent's choice where no row named one (kept as draft names under confirmation 17). Each consumed event copies the emitter's `fact`, `personal_data` and `cross_domain_contract`; the `counterpart` is the emitter's subdomain as the contract names it.

## Graph changes needed

All in `ontologies/product-team/knowledge-graph/graph.yaml` unless stated.

| Point | Change |
| --- | --- |
| 10 | Remove edge `pt:capability/release-deployment` `relates_to` `mgmt:subdomain/enterprise-risk` (props `role: "destination of delivery risk"`, about line 12251). |
| 10 | Node `pt:contract/devops-to-enterprise-risk-delivery-risk` (about line 9346): set `props.status: retired` (the catalog entry is `status: retired`). Whether its edges stay as history or go: `pt:subdomain/devops` `documented_by` it (about line 27857) and it `relates_to` `pt:term/delivery-risk` (about line 27883); I recommend removing the `documented_by` edge and keeping the node and its term edge as history; the steward decides. |
| 10 | Management graph (`ontologies/management/knowledge-graph/graph.yaml`, about line 35019): `mgmt:subdomain/enterprise-risk` `documented_by` `pt:contract/devops-to-enterprise-risk-delivery-risk`: remove (Management steward). |
| 10 | **Not named by the decision (for The Board or the steward, not applied):** stage 7 of `pt:journey/production-release`, "Reporting of delivery risk" (roles Delivery engineer and `mgmt:role/enterprise-risk-officer`), still uses `release-deployment` and carries the gap "What delivery risk is reported to Enterprise risk, and when, is not defined". Options: (a) the stage uses `pt:capability/release-planning-and-rollback` with the Delivery engineer and the Work coordinator, and the gap is reworded to "what the periodic delivery-risk input holds is Enterprise risk's policy content (mgmt-103)"; (b) the stage is removed and the journey's `hands_to` names Team risk reporting. I recommend (a). This changes a journey's stages. |
| 8 | See Proposals for The Board. Nothing applied. |
| 16 | **Implied by Product Evolution 14, not applied:** `pt:capability/product-handover` `requires` `pt:capability/on-call-and-operating-procedures` ("handover requires ... approved runbooks, and receiving members on call"). `product-handover` is `pt-product-evolution`'s; needs its agreement. |
| 16 | **Not named, for the steward:** stage 6 of `pt:journey/price-and-plan-change` ("Configuration in the billing service") still uses `pt:capability/billing-integration-operation`; after Go-to-Market 5 the configuration is Revenue collection & billing operations' (`mgmt:capability/billing-service-configuration`). Whether the stage changes its capability is not named by the decision; `pt-go-to-market` owns the journey. |

## Error codes needed

In `ontologies/product-team/knowledge-catalog/contracts/errors.md` (Product Team steward), unless stated.

**New codes:**

| Code | Meaning | Retry | Used by |
| --- | --- | --- | --- |
| `pt.not-permitted.price-and-plan-configuration-sits-in-central-billing` | A drafted change to the billing integration would configure a price or plan in the billing service. Prices and plans are handed over from Pricing & subscriptions and configured by Revenue collection & billing operations, without re-checking the price; nothing is configured here. Caller next: have Pricing & subscriptions hand the agreed price or plan over (Go-to-Market 5). | no | `pt:catalog/contract/billing-integration-operation`; `billing-integration-operation.yaml` (`propose-integration-change`) |
| `pt.not-permitted.vendor-exit-data-recovered-in-vendor-data-recovery` | Customer environment and data migration is called at a vendor exit, to recover, return or move data held with a leaving vendor. Nothing is moved, returned or deleted under it; that is Vendor data recovery, in DevOps (Product Development 11; open register 2, pt2-051). | no | `pt:catalog/contract/customer-environment-and-data-migration`; `customer-environment-and-data-migration.yaml` (`propose-migration-result`) |

**Point 16, my codes from list 1a, confirmed and to retire** (no replacement unless stated; history files that cite them are left as they are):

| Code | Confirmed on | Citations removed from |
| --- | --- | --- |
| `pt.undecided.billing-service-configuration-split` | Go-to-Market 5; pt-071 | `billing-integration-operation` contract and tool design; replaced by the new `not-permitted` code above |
| `pt.undecided.data-migration-at-vendor-exit` | Product Development 11; pt2-051 | `customer-environment-and-data-migration` contract and tool design; replaced by the new `not-permitted` code above |
| `pt.undecided.on-call-cover-during-product-transfer` | Product Evolution 14 and 15 | `on-call-and-operating-procedures` contract and tool design |
| `pt.undecided.usability-session-privacy-safeguards` | Product Development 15; conflict 24 | `usability-testing` contract and tool design |
| `pt.undecided.capacity-plan-budget-commitment` | Finance 7 | none of this domain's files; still cited by three Technical files (see Other domains' files): retire once they drop it |
| `pt.undecided.vendor-failure-notice-not-agreed` | Product Development 11 | no contract or tool design cites it |
| `pt.undecided.architecture-choice-decision-scope` | Product Development 16 | none |
| `pt.undecided.hardening-confirmation-by-security-operations` | Product Development 2 | none |
| `pt.undecided.roll-back-decision-in-incident` | Product Development 1 | none |
| `pt.undecided.release-over-failed-test` | Product Development 7 | none |
| `pt.undecided.design-with-standing-accessibility-barrier` | Product Development 14 | none |
| `pt.undecided.production-or-customer-data-in-sandbox` | Product Development 15; pt-014 | none |
| `pt.undecided.usability-test-before-build` | Product Development 14 | none |
| `pt.undecided.customer-technical-contact-route` | Product Development 10 | none |
| `pt.undecided.design-system-change-approver` | Product Development 13 | none |

**Point 16, matches rejected (kept open, meaning narrowed):**

| Code | Why kept | New meaning (narrowed) |
| --- | --- | --- |
| `pt.undecided.production-access-and-accounts-on-product-transfer` | Product Evolution 14 and 15 settle only that both teams hold access for an overlap and that Identity & access management grants and revokes. When the overlap ends, which team's Delivery engineer approves the receiving members' requests, and whether provider accounts pass are not stated. | "It must be said when the transfer overlap ends and the handing-over members' access is removed, which team's Delivery engineer approves the receiving members' requests, or whether provider accounts pass with the product; that both teams hold access for an overlap is settled (Product Evolution 15)." |
| `pt.undecided.release-approval-not-defined` | Product Development 7 and 9 settle who approves (the Product engineer) and conflict 14 the switch-over; how a higher-risk release is agreed (gap on stage 1 of `pt:journey/production-release`) is not stated. | "It must be said how a higher-risk release is agreed; who approves a release is settled (the Product engineer, Product Development 7 and 9)." Users unchanged (`release-deployment`, `release-planning-and-rollback`, `tech:release-and-roll-back-practice`). |

**Point 16, doubtful codes (list 1b) owned here: all 14 kept open.** None is settled by its decision on my reading: `capacity-cost-tracking-source-undefined`, `production-change-approval-scope`, `failed-migration-or-unaccepted-setup`, `customer-access-closure-scope`, `delivery-risk-content`, `licence-advice-before-shipping`, `shipped-component-inventory-handover-not-agreed`, `agent-return-to-service-approver`, `agent-risk-report-content`, `containment-decision-side`, `incident-referral-handover-not-agreed`, `data-loss-security-cause-handling`, `test-data-from-customer-or-production` (Product Development 15 names sandboxes and the research repository, not tests), `integration-unbuildable-or-unaccepted`.

**Point 10, "Used by" change:** `pt.undecided.delivery-risk-content`: remove `pt:catalog/contract/release-deployment` and `pt:catalog/contract/devops-to-enterprise-risk-delivery-risk` (retired) from its users; it stays raised by `pt:catalog/contract/release-planning-and-rollback`.

**Other teams' codes where this agent is a co-owner (lists-business-support.md):**

| Code | Owner(s) of the code | My answer |
| --- | --- | --- |
| `bss.undecided.security-policy-exception-route` | `bss-data-management-security` | Confirmed (Data Management & Security 11: exceptions sit in Security policy & risk). `pt:secure-coding` no longer cites it. Retirement is the owner's. |
| `bss.undecided.legal-hold-notice-handover-message` | `bss-data-management-security`, `bss-legal`, `mgmt-shared-operations` | Confirmed for my side (Data Management & Security 14 and bss-059: every holder is notified). `pt:production-ai-agent-oversight` no longer cites it. Retirement is the owners'. |
| `bss.undecided.security-incident-classification` (doubtful) | `bss-data-management-security` | Kept: triage confirms an incident, but no criteria exist. `pt:incident-response` still cites it. |
| `bss.undecided.licence-advice-handover-message` (doubtful) | `bss-legal` | Kept: only the row to Component sourcing exists. `pt:shipped-component-inventory` still cites it. |

## Context-map links implied

| Point | Map | Row |
| --- | --- | --- |
| 10 | Product Team `context-map.md`, section "Management Team", line 237: "DevOps \| delivery risk; risk insight back \| Two-way" | **Not named by the decision.** The contract that realized the row is retired and delivery risk now reaches Enterprise risk only inside the team's risk report, which the row "DevOps \| Project management \| Periodic delivery risk ..." (line 141) and the team report's own row carry. Options for the cartographer, to confirm with The Board: (a) remove the row; (b) keep "risk insight back" only (Into the Product Team). I recommend (a) unless `mgmt-risk-compliance` names a "risk insight back" message. The Management map's "Product Teams \| Enterprise risk \| Delivery risk" row is the team report's and is unaffected. |
| 8 | Product Team `context-map.md` | Only if The Board adopts Proposal 8b: `vendor-data-recovery` `requires` `bss:capability/contract-ending-and-transfer-support` travels the existing row Legal 11 (Contract support to DevOps); no new row. |
| 23 | none | Every consumed event travels a row and a cross-domain contract the emitter already names. |

## Domain map

| Point | Change |
| --- | --- |
| 10 | Product Team `domain-map.md`, open question 8 ("Delivery risk and Enterprise risk", line 155): close it, "Decided 10 December 2026 (open register 2, confirmation 10): the edge is removed and `devops-to-enterprise-risk-delivery-risk` retired; the periodic delivery-risk input from Release planning and rollback carries delivery risk." |

## Other domains' files

| Point | Owner | File | Change |
| --- | --- | --- | --- |
| 16 | `tech-delivery-practices-tooling` | `ontologies/technical/knowledge-catalog/capabilities/capacity-planning-practice.md` (open question 6), `.../contracts/capacity-planning-practice.md` (line 80), `ontologies/technical/tools/operations/capacity-planning-practice.yaml` (line 55) | `pt.undecided.capacity-plan-budget-commitment` is confirmed settled by Product Team Finance 7 (plans that shape spending stand on the accountable role's approval; nothing commits spend until the agreed budget holds it). Drop the citation; then the Product Team steward retires it. |
| 16 | `tech-delivery-practices-tooling` | `ontologies/technical/knowledge-catalog/contracts/release-and-roll-back-practice.md` (line 90), `.../tools/operations/release-and-roll-back-practice.yaml` (line 70) | `pt.undecided.release-approval-not-defined` is kept, narrowed to how a higher-risk release is agreed; the row's "who approves a release" half is settled (Product Development 7 and 9). |
| 16 | `tech-delivery-practices-tooling` (owner of the codes) | this domain's `automated-testing` and `delivery-pipeline-operation` (entries, contracts, tool designs) | If `tech.undecided.mandatory-change-tooling-use-binding` and `tech.undecided.mandatory-change-completion-evidence` are confirmed settled (Architecture & Standards 14; Delivery Practices & Tooling 6), the citations in these five files are to be removed (no replacement: the tooling is optional, only the change by the fixed date binds, and the evidence is the team's own record or the tooling check's result, sent to Shared services management). I did not remove them before the owner confirms; the Product Team steward may apply this in Step 3. |
| 10 | `mgmt-risk-compliance` | Management graph and any Management file citing `pt:contract/devops-to-enterprise-risk-delivery-risk` | The contract is retired; the Management graph's `documented_by` edge to it (about line 35019) goes. Nothing else in Management files cites it (checked by search). |
| 10 | Product Team steward | `ontologies/product-team/knowledge-catalog/glossary.md`, "Delivery risk" (line 288) | Reword: "The risk the team's delivery of releases to production carries. Its periodic part reaches Enterprise risk inside the team's risk report, from Release planning and rollback (open register pt-029; open register 2, pt2-036 and confirmation 10). What it holds is Enterprise risk's policy content." Replace the source `pt:catalog/contract/devops-to-enterprise-risk-delivery-risk` with `pt:catalog/contract/release-planning-and-rollback`. |
| 23 | `mgmt-risk-compliance` | `ontologies/management/tools/operations/sanctions-and-export-screening.yaml` | Its two events (`screening-result`, `match-decision`) give `pt:subdomain/product-engineering` as counterpart, but the screening of a prospective customer is referred by Sales & customer contracts and its result goes there (open register pt-023). Product engineering does not consume them; the consumer, if any, is `pt-go-to-market`'s. Not consumed here. |
| 23 | `bss-data-management-security`, `mgmt-risk-compliance` | `security-incident-response.yaml`; `enterprise-risk-register.yaml` | My three emitted events that list 3 gave as unconsumed (`incident-response/suspected-security-incident-reported`, `customer-data-loss-handling/report-of-actions-taken`, `production-ai-agent-oversight/ai-agent-risk-reported`) are consumed there now (seen 10 December 2026, written by those agents in this step). Nothing more to do. |
| 8 | `pt-finance`; `bss-legal` | graph rows of Proposal 8 | Agreement needed (see Proposals). |

## Open points

| Point | Item |
| --- | --- |
| 15 | No point 15 code is cited by this domain's contracts or tool designs. `mgmt.undecided.emergency-closure` appears only in prose of `emergency-referral-and-response`, which is `pt-management`'s (the capability is `part_of` Consensus decisions & escalation), not this domain's, despite the appendix of `lists-product-team.md`. |
| 10 | When the transfer overlap ends is not stated anywhere (on-call and access); left open in `on-call-and-operating-procedures` and `production-infrastructure-operation`. |
| 10 | What the periodic delivery-risk input holds and how often it goes stays Enterprise risk's policy content (mgmt-103, P). |
| 16 | The retention period for usability session material is set in Records management & retention's schedule; none is recorded (policy content). |
| 23 | Checks not run (no shell). `generate_tools.py` must run first: the removed operation's permission (`pt:permission/release-deployment/issue-delivery-risk-report`) leaves `permissions.yaml` and its access capability. Expected effect: the 4 warnings of list 3 for this domain clear (1 by removal, 3 by the other sides' new consumes), and about 30 further "emitted, not consumed" warnings of the Product Team, Technical, Business Support and Management lists clear through this domain's new consumes. |
| 23 | Technical events `tech:event/standards-publication-and-guidance/*` and `reference-architecture-publication` are consumed on `propose-architecture-decision`, as optional inputs (Product Development 3: a Technical practice is an optional input; only Management-approved standards bind). |

## Proposals for The Board

### Point 8 (`pt2-051`, `pt2-005`): edges in `pt:journey/team-vendor-exit` resting on the old stage order

**Context (repository facts).** Stage 4 of `pt:journey/team-vendor-exit` now uses `pt:capability/vendor-data-recovery` in place of `pt:capability/customer-environment-and-data-migration` (pt2-051), and stage 5 now uses `pt:capability/team-risk-reporting` in place of `mgmt:capability/supplier-risk-and-exit-planning` (pt2-005). `customer-environment-and-data-migration` is still used by `pt:journey/customer-onboarding` and `pt:journey/customer-environment-setup`, and no longer by this journey. Three typed edges in the Product Team graph (lines about 27181 to 27198) still tie it to this journey's stages 3 to 5, each with the note "mere order; weak". `vendor-data-recovery` has no typed edge to any capability. Its contract names two inputs: the vendor contract's data-return terms from `bss:capability/contract-ending-and-transfer-support` (precondition 1; row Legal 11 to DevOps) and the decision to leave from `pt:capability/team-vendor-exit-planning` (precondition 2).

| # | Edge now in the graph | Proposal | Builds on | Needs |
| --- | --- | --- | --- | --- |
| 8a | `pt:capability/customer-environment-and-data-migration` `precedes` `mgmt:capability/supplier-risk-and-exit-planning` ("Stage 4 before stage 5") | **Proposal: remove, with no redraw.** Neither capability is used by the journey any longer. A redraw `vendor-data-recovery` `precedes` `team-risk-reporting` would be order alone: the team risk report takes the vendor risk result from Team vendor management and Team vendor exit planning (L3), not from the recovery. | Graph stages of `pt:journey/team-vendor-exit`; L3 (Product Team `decisions-steward-survey.md`) | The Board only (both ends leave the journey). |
| 8b | `pt:capability/customer-environment-and-data-migration` `parallel_with` `bss:capability/contract-ending-and-transfer-support` ("Both in stage 4") | Not among the edges named in point 8, but it rests on the same old stage. **Proposal: redraw as `pt:capability/vendor-data-recovery` `requires` `bss:capability/contract-ending-and-transfer-support`**, props `basis: "pt:catalog/contract/vendor-data-recovery precondition 1; Business Support Legal 11"`, `note: "A recovery is drafted only against what the vendor's contract obliges on the return of data."` | `vendor-data-recovery` contract, precondition 1 and guarantee 1; Legal 11 | Agreement from `bss-legal` (the other end). |
| 8c | `pt:capability/outside-service-contracting` `precedes` `pt:capability/customer-environment-and-data-migration` ("Stage 3 before stage 4") | **Proposal: redraw as `pt:capability/outside-service-contracting` `precedes` `pt:capability/vendor-data-recovery`**, props `basis: "pt:journey/team-vendor-exit stages 3 and 4; open register 2, pt2-051"`, `note: "Stage 3 (contracting of the replacement) before stage 4. Mere order: the recovery does not need the replacement's contract."` This keeps the journey's stage order shown the same way as its other mere-order edges (for example `reliability-monitoring` `precedes` `team-vendor-exit-planning`). If The Board prefers no mere-order edges, remove it instead. | Graph journey stages; the existing mere-order convention in the same journey | Agreement from `pt-finance` (owner of `outside-service-contracting` and of the journey). |
| 8d | none (new) | **Proposal: add `pt:capability/vendor-data-recovery` `requires` `pt:capability/team-vendor-exit-planning`**, props `basis: "pt:catalog/contract/vendor-data-recovery precondition 2"`, `note: "A recovery starts only once the team is leaving the vendor."` It replaces the only link the old chain gave between exit planning and the data step. | `vendor-data-recovery` contract, input "The decision to leave the vendor" and precondition 2 | Agreement from `pt-finance` (owner of `team-vendor-exit-planning`). |

The other edges point 8 names are not this domain's: `pt:capability/team-vendor-exit-planning` `relates_to` `mgmt:subdomain/procurement` and `enterprise-risk` (`pt-finance`), `pt:capability/price-setting` `precedes` `above-limit-price-decision` (`mgmt2-010`), and `tech:capability/shared-vendor-selection` `precedes` `vendor-sourcing-and-selection` (`mgmt2-052`, `mgmt-shared-operations`). None of these proposals changes a journey's stages or a capability's owner; 8b and 8d would add `requires` edges that make preconditions already in the `vendor-data-recovery` contract visible in the graph.

### Point 21

Not this agent's (only `mgmt-shared-operations`).
