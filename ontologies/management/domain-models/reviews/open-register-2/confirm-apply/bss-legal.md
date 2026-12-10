---
id: mgmt:domain-model/review/open-register-2/confirm-apply/bss-legal
status: draft
owner: Business Support Team (Legal)
---

# Confirm-apply, step 2: bss-legal

Carries The Board's confirmations of 10 December 2026 ([`../CONFIRMATIONS.md`](../CONFIRMATIONS.md)) into the Legal domain's files (Contract support, Regulatory & compliance advisory, Intellectual property support), working from [`BRIEF.md`](BRIEF.md), the four `lists-*.md` and [`../LEFT-OPEN.md`](../LEFT-OPEN.md). No shell was available in this pass: `validate_tools.py`, `validate_catalog.py` and the generators were not run.

Points with nothing to apply in Legal's files: 1, 2, 3, 5 (the hold notice in the outside fraud investigation sits in Compliance and in `legal-hold-handling`, Records management & retention; no Legal file mentions it), 9, 10, 13, 19 and 20. Point 15: no point 15 code is cited in a Legal file (lists-business-support.md, list 2). Points 8 and 21 are not Legal's.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| 14 | `ontologies/business-support/knowledge-catalog/contracts/contract-drafting.md` | Error row cites `bss.declined.financing-documents-not-handled-in-contract-support`, the renamed code (history kept in the cell); source line |
| 14 | `ontologies/business-support/knowledge-catalog/contracts/contract-negotiation-support.md` | Same rename; the remark "the name says drafting" removed; source line |
| 14 | `ontologies/business-support/tools/operations/contract-drafting.yaml`, `contract-negotiation-support.yaml` | `errors` lists cite the renamed code |
| 16 (#6) | `knowledge-catalog/contracts/legal-constraint-explanation.md` | Error row `bss.undecided.obligation-change-message` removed; precondition 3 says no message carries a changed obligation to Regulatory & compliance advisory (Legal 14, People Enablement 3); open question 2 updated with the rows now drawn (People-practice training & materials, both ways; Marketing methods & training) and why `legal-explanation-handover-message` stays; sources |
| 16 (#6) | `knowledge-catalog/capabilities/legal-constraint-explanation.md` | Open question 3 marked closed |
| 16 (#6) | `tools/operations/legal-constraint-explanation.yaml` | Code removed from `hand-over-legal-question` |
| 16 (#51) | `knowledge-catalog/contracts/legal-obligation-tracking.md` | Error row `bss.undecided.obligation-view-handover-message` removed; new guarantee 9 (changes go only to Compliance, and to Contract support for a template's regulatory terms; every other reader takes them from the register; Legal 14); open question 2 closed; source |
| 16 (#51), 23 | `tools/operations/legal-obligation-tracking.yaml` | Code removed from `approve-obligation-view-change`, which gains guarantee 9 and is no longer open; open questions say who reads the register and name the missing consumer of `new-or-changed-obligation` |
| 16 (#81), 23 | `knowledge-catalog/contracts/compliant-path-design.md` | Error row `bss.undecided.compliant-path-handover-message` removed; input and output rows and Links name the one team-level row of open register bss-064; open question 1 closed, with the one case no decision covers (a Business Support domain asking about its own plan) listed in words, no code; sources |
| 16 (#81), 23 | `tools/operations/compliant-path-design.yaml` | Code removed from `propose-compliant-alternatives` (now `open: false`, note rewritten); open questions name the missing consumer of `compliant-alternatives-given` |
| 16 (#90), 23 | `knowledge-catalog/contracts/legal-awareness-training.md` | Error row `bss.undecided.legal-change-to-mandatory-change` removed; guarantee 5 states the settled route (conflict 13, answer B); input "Approved change in the obligations view" now comes from Compliance's published register under `mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations` (Legal 14), and the contract is listed under Links; open question 6 says why `training-participant-record` stays; sources |
| 16 (#90), 23 | `tools/operations/legal-awareness-training.yaml` | Code removed from `propose-training-release`; note rewritten; new `events` block **consuming** `mgmt:event/obligations-register-publication/register-version-published` at `propose-training-release` (the Management warning whose counterpart is Regulatory & compliance advisory); open questions updated |
| 16 (#27) | `knowledge-catalog/contracts/licence-clearance-recording.md` | Error row `bss.undecided.legal-hold-notice-handover-message` removed; input row and open question 4 rest on Data Management & Security 14 (legal hold handling notifies every holder; each disposal re-checks); sources |
| 16 (#27) | `tools/operations/licence-clearance-recording.yaml` | Code removed from `dispose-licence-clearance-record`; input note rewritten |
| 16 (#80) | `knowledge-catalog/contracts/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests.md` | Error row now cites `bss.not-permitted.lifting-hold-placed-by-another-requester` (already defined) in place of the undecided code; shared-meaning row on lifting and open question 2 brought into line with Data Management & Security 13, bss-048 and the redrawn row; sources |
| 16 (`mgmt.undecided.ip-registration-approval`, Management list #26) | `knowledge-catalog/contracts/ip-registration-preparation.md` | Error row removed; inputs, outputs and precondition 4 name the two-way row "IP assignments and registrations for approval, and the decision back" (both context maps); open question 1 closed; Links say the cross-domain contract covers assignments only; sources |
| same | `knowledge-catalog/capabilities/ip-registration-preparation.md` | Open question 1 marked closed |
| same | `tools/operations/ip-registration-preparation.yaml` | Code removed from `approve-prepared-ip-registration-application` and `hand-over-ip-registration-filing`; the first's output now goes to `mgmt:subdomain/product-portfolio-management` (was "open"); notes rewritten |
| 23 | `tools/operations/contract-drafting.yaml` | New event **consuming** `pt:event/opportunity-management/contract-request-and-deal-facts` at `hand-over-drafting-instruction`, under `bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals` (the Product Team warning naming `bss-legal`) |

Already in place before this pass (no change needed): #39 `outside-counsel-as-capacity-remedy`, #52 `obligation-question-turned-dispute`, #68 `departure-from-off-boarding-process` (both contracts) and #80 in `legal-hold-requests.md` were replaced by defined codes in the earlier apply; #37, #45 and #73 are cited by no Legal contract or tool design.

## Graph changes needed

None.

## Error codes needed

Point 16: owner's confirmation of the steward's matches (lists-business-support.md, list 1, and lists-management.md #26).

| Item | Team | Code | Action |
| --- | --- | --- | --- |
| 16 #6 | business-support | `bss.undecided.obligation-change-message` | **retire**: confirmed (Legal 14; People Enablement 3). No file cites it now |
| 16 #27 | business-support | `bss.undecided.legal-hold-notice-handover-message` | **retire** once the other citers remove it: confirmed for Legal's part (Data Management & Security 14). Still cited by `legal-hold-handling` (`bss-data-management-security`), `mgmt:equipment-disposal` (`mgmt-shared-operations`) and `pt:production-ai-agent-oversight` (`pt-product-development`) |
| 16 #37 | business-support | `bss.undecided.contract-ending-outside-product-ending` | **retire**: confirmed (Legal 11). Cited by no contract or tool design |
| 16 #39 | business-support | `bss.undecided.outside-counsel-as-capacity-remedy` | **retire**: confirmed (Legal 17); already replaced by `bss.declined.outside-counsel-as-capacity-stand-in` |
| 16 #45 | business-support | `bss.undecided.delegated-signature-authority-holder` | **retire**: confirmed (Legal 1; bss-013): within the limit a Contract support role on Governance's list signs, not the team; which role is a parked role question (bss-014), not this code's. Cited by no contract or tool design. The policy `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`, open question 2, should be marked closed by the steward |
| 16 #51 | business-support | `bss.undecided.obligation-view-handover-message` | **retire** once `bss-marketing-analytics-enablement` removes it from `marketing-compliance-guidance` (contract, tool design, capability entry): confirmed for Legal's part (Legal 14) |
| 16 #52 | business-support | `bss.undecided.obligation-question-turned-dispute` | **retire**: confirmed (Legal 7); already replaced by `bss.declined.obligation-question-turned-dispute` |
| 16 #68 | business-support | `bss.undecided.departure-from-off-boarding-process` | **retire**: confirmed (Legal 13); already replaced by `bss.not-permitted.departure-from-binding-off-boarding-part` in both files |
| 16 #73 | business-support | `bss.undecided.authoritative-licence-clearance-record` | **retire**: confirmed (Procurement Advisory 6; guarantee 6 of `licence-clearance-recording`). Cited by no contract or tool design |
| 16 #80 | business-support | `bss.undecided.lifting-hold-placed-by-another-requester` | **retire**: confirmed (Data Management & Security 13; bss-048); both Legal files now cite `bss.not-permitted.lifting-hold-placed-by-another-requester` |
| 16 #81 | business-support | `bss.undecided.compliant-path-handover-message` | **retire** once `bss-marketing-analytics-enablement` removes it from `marketing-methods-training-to-marketing-marketing-methods-training`: confirmed for Legal's part (bss-064) |
| 16 #90 | business-support | `bss.undecided.legal-change-to-mandatory-change` | **retire**: confirmed (conflict 13, answer B; Legal 14) |
| 16 (Mgmt #26) | management | `mgmt.undecided.ip-registration-approval` | Legal's citations removed: confirmed (Strategy & Governance 13; Conflict 11; the two-way row in both maps). Retiring it is for `mgmt-strategy-governance`, whose `ip-ownership-and-assignment-approval` contract still names it in prose |
| 14 | business-support | `bss.declined.financing-documents-not-drafted-in-contract-support` → `bss.declined.financing-documents-not-handled-in-contract-support` | **rename**: add the new row with the old row's meaning, caller next, retry and source (add "Renamed by second open register confirmation 14 (10 December 2026)"), and mark the old row retired ("Settled and retired: renamed to …"). The new name is Legal's choice (point 17: kept as draft). Raised by `bss:catalog/contract/contract-drafting` and `bss:catalog/contract/contract-negotiation-support`, which now cite only the new id |

Matches rejected (kept open, not retired):

| Code | Steward's match | Why rejected |
| --- | --- | --- |
| `bss.undecided.outside-counsel-buying-and-budget` (#40) | Service Management 1 | It settles buying in a capacity shortfall only; the contract already says so and cites the code only for engagement *outside* a shortfall, which no decision answers |
| `bss.undecided.training-participant-record` (#85) | Marketing & Analytics Enablement 6 | That decision is for marketing and analytics training; legal awareness training is a different capability and no decision extends it. If The Board wants the same rule, it is one line to confirm |

Doubtful codes owned by `bss-legal` (list 1b), all kept open: `legal-explanation-handover-message` (rows now exist to People-practice training & materials and Marketing methods & training, none to Candidate screening support or Business analytics methods & training), `ip-assignment-decision-return-message` and `ip-assignment-need-message`, `ip-record-report-to-owner`, `signature-limit-for-contract-change-or-ending`, `standard-template-publication`, `no-compliant-path-found` (shared with `bss-data-management-security`), `licence-advice-handover-message`, `off-boarding-process-scope`, `off-boarding-under-way-on-revision`, `case-analysis-service-or-dispute-counsel`, `reserved-matter-referral`. Note for the steward: for `ip-assignment-decision-return-message` and `ip-record-report-to-owner`, the rows "IP assignments and registrations for approval, and the decision back" and "Durion's one IP record, kept for it" are now drawn in both maps, so the condition each code names ("no context-map row carries it") may no longer arise. Only a recorded decision can retire them, so they stay open (see Open points).

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| 16 #27 | Business Support, Records management & retention | Business Support, Intellectual property support | Notice to suspend disposal and the hold check at disposal, for the licence clearance record and the IP record (Data Management & Security 14: legal hold handling notifies every holder) | Published constraint inside the team (between domains); needs agreement from `bss-data-management-security` |
| 16 (Mgmt #26) | none | none | The two-way row "IP assignments and registrations for approval, and the decision back" already exists in both maps; no change | None |

## Domain map

None.

## Other domains' files

Point 23: the missing other side of each event warning for Legal's tool designs (lists-business-support.md, list 3), and two that name Legal from other teams' lists.

| Event | Warning | Other side to add | Agent | File |
| --- | --- | --- | --- | --- |
| `bss:event/contract-drafting/contract-draft-for-deal` | emitted, not consumed | Consumer in Sales & customer contracts under `contract-support-to-sales-customer-contracts-contract-drafts-for-deals`: the operation that receives the approved draft (candidates `opportunity-management` or `customer-terms-negotiation`, the agent's choice) | `pt-go-to-market` | `ontologies/product-team/tools/operations/<chosen>.yaml` |
| `bss:event/contract-drafting/shared-vendor-contract-draft` | emitted, not consumed | Consumer in Procurement under `contract-support-to-procurement-contract-drafting-for-shared-vendors` (the operation that holds and files the shared-vendor contract, Legal other 19) | `mgmt-shared-operations` | `ontologies/management/tools/operations/` (shared-vendor contract holding) |
| `bss:event/contract-obligation-advice/approved-obligation-advice` | emitted, not consumed | Already consumed by `pt:…/service-credit-and-refund-decisions.yaml` (added in this pass by its owner). Nothing left | `pt-customer-experience` | none |
| `bss:event/dispute-case-support/case-support-handed-over` | emitted, not consumed | Consumer in Disputes & claims under `regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support`: `defence-direction.yaml` (it already names that contract in an open question), and `supplier-claim-pursuit.yaml` where case support is an input | `mgmt-risk-compliance` | `ontologies/management/tools/operations/defence-direction.yaml`, `supplier-claim-pursuit.yaml` |
| `bss:event/ip-assignment-preparation/prepared-ip-assignment-for-approval` | emitted, not consumed | Consumer: the check operation of `ip-ownership-and-assignment-approval.yaml`, whose input "The prepared IP assignment" comes from Intellectual property support, under `intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval` | `mgmt-strategy-governance` | `ontologies/management/tools/operations/ip-ownership-and-assignment-approval.yaml` |
| `bss:event/legal-hold-requests/legal-hold-request-made`, `.../hold-lifting-requested` | emitted, not consumed | Consumer: `legal-hold-handling.yaml` (`events: []`), the hold intake and the lifting operations, under `regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests` | `bss-data-management-security` | `ontologies/business-support/tools/operations/legal-hold-handling.yaml` |
| `bss:event/legal-obligation-tracking/new-or-changed-obligation` | emitted, not consumed | Consumer: `obligations-register-publication.yaml` (the operation that updates the register), under `compliance-to-regulatory-compliance-advisory-legal-obligations` | `mgmt-risk-compliance` | `ontologies/management/tools/operations/obligations-register-publication.yaml` |
| `bss:event/off-boarding-process-development/published-off-boarding-process` | emitted, not consumed | Already consumed by `pt:…/customer-off-boarding.yaml` (added in this pass by its owner). Nothing left | `pt-customer-experience` | none |
| `bss:event/off-boarding-process-development/off-boarding-process-for-automation` | emitted, not consumed | Consumer: `tech:…/customer-off-boarding-automation-tooling.yaml` (input "The off-boarding process" from Contract support), under `contract-support-to-automation-agent-tooling-customer-off-boarding-process` | `tech-ai-agent-engineering` | `ontologies/technical/tools/operations/customer-off-boarding-automation-tooling.yaml` |
| `bss:event/signature-routing/contract-above-delegated-limit` | emitted, not consumed | Consumer: `above-limit-contract-signature.yaml` (input "The contract for signature" from Contract support), under `contract-support-to-governance-contracts-above-delegated-limits` | `mgmt-strategy-governance` | `ontologies/management/tools/operations/above-limit-contract-signature.yaml` |
| `bss:event/compliant-path-design/compliant-alternatives-given` | emitted, not consumed | Consumer in Product roadmap & improvement under `regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design` | `pt-product-evolution` | `ontologies/product-team/tools/operations/` (the Product roadmap & improvement design that takes compliant alternatives) |
| `pt:event/opportunity-management/contract-request-and-deal-facts` (Product Team list) | no consumer | **Fixed here**: consumed by `contract-drafting.yaml` | `bss-legal` | done |
| `mgmt:event/obligations-register-publication/register-version-published` (Management list) | emitted, not consumed | **Fixed here**: consumed by `legal-awareness-training.yaml` at `propose-training-release` (a notice rests on a published version; contract precondition 4). `mgmt-risk-compliance` need not change its file | `bss-legal` | done |

Other rows:

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| 16 #51, #81 | `bss-marketing-analytics-enablement` | `marketing-compliance-guidance` (contract, tool design, capability entry open question 6); `marketing-methods-training-to-marketing-marketing-methods-training` | Remove `bss.undecided.obligation-view-handover-message` (Marketing methods & training reads Compliance's register, Legal 14) and `bss.undecided.compliant-path-handover-message` (team-level row, bss-064), so both can be retired |
| 16 #27 | `bss-data-management-security`, `mgmt-shared-operations`, `pt-product-development` | `legal-hold-handling`, `mgmt:equipment-disposal`, `pt:production-ai-agent-oversight` | Remove `bss.undecided.legal-hold-notice-handover-message` where their own matches are confirmed |
| 16 (Mgmt #26) | `mgmt-strategy-governance` | `mgmt:catalog/contract/ip-ownership-and-assignment-approval` (prose) | Retire `mgmt.undecided.ip-registration-approval`; Legal's citations are gone |
| 16 #45 | steward (Business Support) | `bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team`, open question 2 | Mark closed by Legal 1 and bss-013 (the role holding it stays bss-014) |
| 14 | all agents | any file citing `bss.declined.financing-documents-not-drafted-in-contract-support` | None outside Legal's files cite it (checked by search; `pt-go-to-market`'s notes confirm none on its side) |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| 16 #40 | `bss.undecided.outside-counsel-buying-and-budget` stays: who buys outside counsel outside a capacity shortfall, from which budget and against which limit, is not decided (Service Management 1 covers the shortfall only). Question for The Board if it wants it closed |
| 16 #85 | `bss.undecided.training-participant-record` stays: whether Marketing & Analytics Enablement 6 (counts per team and session only) also applies to legal awareness training is not decided |
| 16, doubtful | `ip-assignment-decision-return-message`, `ip-record-report-to-owner`: the rows these codes say are missing are now drawn ("… and the decision back"; "Durion's one IP record, kept for it"). Retiring them needs a decision that names the message, or The Board's confirmation that the drawn rows answer them |
| 16, doubtful | The other ten doubtful Legal codes stay open as listed under Error codes needed |
| 16 #81 | Compliant-path design for a Business Support domain's own plan (inside the team, between domains) has no row and no decision; written in the contract's open question 1 without a code |
| 16 (Mgmt #26) | The cross-domain contract `intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval` covers assignments only, while the row now also carries registrations and the decision back. Widening it, or writing a second contract for registrations, is not named by any decision; no event is defined for registrations meanwhile |
| 23 | `legal-hold-requests`: its two events will be consumed only once `bss-data-management-security` adds them to `legal-hold-handling.yaml` |
| checks | No shell: `validate_tools.py` (the two new `consumes` events, the new output target in `ip-registration-preparation.yaml`, guarantee 9 cited in `legal-obligation-tracking.yaml`), `validate_catalog.py` (the renamed code is undefined until the steward adds its `errors.md` row) and `generate_tools.py` were not run |

## Proposals for The Board

None. Points 8 and 21 are not Legal's.
