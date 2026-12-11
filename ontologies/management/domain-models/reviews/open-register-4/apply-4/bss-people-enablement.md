---
id: mgmt:review/open-register-4-apply-4/bss-people-enablement
status: draft
owner: Business Support Team
---

# Fourth open register, apply step 1: bss-people-enablement (11 December 2026)

Items carried through for People Enablement: bss4-054 and bss4-055 (T, consent); mgmt4-043 (T, consent, with its apply note); pt4-041 (T, consent, this agent's wording on the hand-back); W rows bss4-011, bss4-012, bss4-014, bss4-022, bss4-026, bss4-027 (People Enablement's part), bss4-036 and bss4-037. bss4-001 and bss4-005 are S (already settled; nothing to do). bss4-094 is E (for `research-librarian`). tech4-074 pair 6 (Business Support to Team Management, open host service) is not agreed (FINAL-SET section 2), so nothing is applied for it. No P, R or E answer of The Board (BOARD-ANSWERS) names this domain; C-03 to C-06 and E-04 do not touch its files.

All paths below are under `ontologies/business-support/` unless they start with `ontologies/`.

## Changed

- **bss4-054 and bss4-055 A (check results for a recruiting partner).**
  - `tools/operations/recruiting-partner-search.yaml`: input note on `approve-partner-recommendation` names `bss:event/data-protection-impact-checks/privacy-check-result-approved` (partner, result and date only; for a sole trader the firm's trading name only, so `personal_data: false`); new `consumes` entry for it, citing `bss:catalog/contract/data-protection-impact-checks`, counterpart `bss:subdomain/privacy-data-protection`; open questions reworded (privacy event settled; the vendor citation kept read-only under bss4-055 A).
  - `tools/operations/recruiting-partner-engagement-support.yaml`: same `consumes` entry on `record-signed-contract`, input note; open questions reworded.
  - `knowledge-catalog/contracts/recruiting-partner-search.md`: check-results input names both events; open questions 1 and 3 settled in part; Links names the new cross-domain contract.
  - `knowledge-catalog/contracts/recruiting-partner-engagement-support.md`: privacy input names the event; Links; open question 1 settled in part; open question 2 says the Management Team sets the dollar cap (K-18), not The Board.
  - `knowledge-catalog/capabilities/recruiting-partner-search.md`: open question 2 (K-18 wording) and open question 3 (bss4-054, bss4-055, bss4-014, pt4-041).
- **bss4-014 and pt4-041 (cross-domain contracts and event ids).** Seven new contracts in `knowledge-catalog/contracts/`, all `status: draft`:
  - `recruiting-partner-sourcing-to-membership-hiring-fitting-partners.md` (bss3-025 row, Product Team). Hand-back event `bss:event/recruiting-partner-search/partner-recommendation-approved` (the Proposal id in pt4-041), emitted by `approve-partner-recommendation`; read by `pt:operation/member-selection-and-hiring/read-fitting-recruiting-partners`. The team's request for a search or for engagement help comes in as a fact, with no event (the Product Team names none). `recruiting-partner-search.yaml` has the new `emits` entry.
  - `candidate-screening-support-to-bss-membership-hiring-screened-candidates.md`, `candidate-screening-support-to-tech-membership-hiring-screened-candidates.md`, `candidate-screening-support-to-mgmt-membership-hiring-screened-candidates.md` (bss3-028 rows).
  - `people-practice-training-materials-to-bss-membership-hiring-training.md`, `people-practice-training-materials-to-tech-membership-hiring-training.md`, `people-practice-training-materials-to-mgmt-membership-hiring-training.md` (bss3-028 rows).
  - Request event ids: Management, `mgmt:event/member-selection/screening-requested` and `training-requested` (mgmt4-043, as agreed). Business Support, `bss:event/member-selection/screening-requested` and `training-requested`: named here under bss4-014 (which names this agent and `bss-team-management`), mirroring the Product Team and the Management Team; a Proposal until `bss-team-management` writes the `emits`. Technical: not named (tech4-023; C11 parked: each team names its own events).
- **mgmt4-043 apply note (the two `consumes` entries).**
  - `tools/operations/preliminary-candidate-screening.yaml`: three conditional "Screening request" inputs (Business Support, Management, Technical Membership & hiring) on `propose-screening-result`; "Screened candidates" outputs to the three teams on `approve-screening-result`; `mgmt:role/management-membership-steward` added as a caller of `read-screening-result` (the caller mgmt4-043 names); `consumes` for the Business Support and Management request events; `emits` of `screened-candidates` on each of the three new contracts (one entry per contract, as bss4-044 A); open questions reworded.
  - `tools/operations/hiring-and-interviewing-training.yaml`: the same for training: three conditional request inputs on `record-training-delivered` (the Product Team input becomes conditional, one request from one team being needed), "Training delivered" and "Current hiring and interviewing materials" outputs to the three teams; `bss:role/bss-membership-coordinator` and `mgmt:role/management-membership-steward` added as callers of `read-current-materials`; `consumes` for the two request events; `emits` of `training-delivered` and `current-materials` on each new contract; open questions reworded.
  - `knowledge-catalog/contracts/preliminary-candidate-screening.md` (Links, open question 8), `knowledge-catalog/capabilities/preliminary-candidate-screening.md` (open question 11), `knowledge-catalog/contracts/hiring-and-interviewing-training.md` (Links, open question 6), `knowledge-catalog/contracts/candidate-screening-support-to-membership-hiring-screened-candidates.md` (open question 5).
- **bss4-022.** `bss.undecided.vendor-check-required` dropped from `tools/operations/external-training-programme-sourcing.yaml` (`propose-adapted-programme` errors and open note) and from `knowledge-catalog/contracts/external-training-programme-sourcing.md` (error row removed; open question 6 settled by P-13 of the third register, guarantee 13 of `vendor-security-requirements`); `knowledge-catalog/capabilities/external-training-programme-sourcing.md` open question 6 likewise.
- **bss4-036.** New operation `bss:operation/people-practice-materials-feedback/delete-expired-feedback` in `tools/operations/people-practice-materials-feedback.yaml` (command, guarantee 6, caller `bss:role/people-practice-trainer`, AI agent with a person; open: whether a legal hold stops deletion). Its permission is added by hand to `tools/permissions.yaml` with `described: true` and to the access capability `bss:access/people-practice-materials-feedback`; `generate_tools.py` must still be run. Contract open question 3 updated.
- **bss4-037.** `domain-models/domain-map.md`, Scope decisions, "People enablement": now "Hiring stays with the team that hires: a Product Team, or the Business Support, Technical or Management Team for its own members. Every team asks for screening and training the same way ... (bss3-028; bss4-037)". `knowledge-catalog/policies/screening-is-advisory.md`: Scope, "Where the rule is recorded" and open question 1 (settled). `generate_agents.py` must be run.
- **bss4-011.** Descriptions written and `described: true` set in `tools/permissions.yaml` for `people-practice-materials-feedback` (3, plus the new one), `training-provider-review` (4), `recruiting-partner-engagement-support/request-partner-recheck`, `hiring-and-interviewing-training/record-release-under-revision` and `onboarding-and-feedback-materials/record-release-under-revision`; and in `tools/access-capabilities.yaml` for the bundles `bss:access/people-practice-materials-feedback`, `hiring-and-interviewing-training`, `onboarding-and-feedback-materials`, `recruiting-partner-engagement-support` and `training-provider-review`. No People Enablement TODO is left in either file as read on 11 December 2026.
- **bss4-012.** Retest notes added in `domain-models/competency-questions.md` to `bss-own-hiring-04` (gap 1 closed), `bss-hiring-08` (mostly answered) and `bss-outside-training-01` (gap 2 answered). None of the lines bss4-012 lists (290, 299, capacity shortfall, pattern sharing) is a People Enablement question; `bss-upkeep-03` and `-04` were proposed by `bss-data-management-security`.

## Graph changes needed

All in `ontologies/business-support/knowledge-graph/graph.yaml`, following the pattern of `bss:contract/candidate-screening-support-to-membership-hiring-screened-candidates`:

- Seven `Document` nodes (`props.kind: contract`, `contract_kind: cross-domain`, `status: draft`, `sources` the catalog id):
  - `bss:contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners`
  - `bss:contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates`
  - `bss:contract/candidate-screening-support-to-tech-membership-hiring-screened-candidates`
  - `bss:contract/candidate-screening-support-to-mgmt-membership-hiring-screened-candidates`
  - `bss:contract/people-practice-training-materials-to-bss-membership-hiring-training`
  - `bss:contract/people-practice-training-materials-to-tech-membership-hiring-training`
  - `bss:contract/people-practice-training-materials-to-mgmt-membership-hiring-training`
- `documented_by` from the sending subdomain to each: `bss:subdomain/recruiting-partner-sourcing` (1), `bss:subdomain/candidate-screening-support` (3), `bss:subdomain/people-practice-training-materials` (3). The receiving subdomains' `documented_by` edges (`pt:subdomain/membership-hiring`, `bss:subdomain/membership-hiring`, `tech:subdomain/membership-hiring`, `mgmt:subdomain/membership-hiring`) are for each team's steward, as bss4-024 did for the earlier contracts.
- `relates_to` (role `shared-meaning`) from each new contract to the terms in its Shared meaning table, where the term exists as a node (`bss:term/screened-candidates`, `bss:term/preliminary-screening`, `bss:term/people-practice-materials`; for the partner contract, the recruiting-partner, sourcing-advice and check terms only if they exist as nodes). Not guessed where no node exists.
- No new role, capability, journey stage or typed edge.

## Error codes needed

- **Retire** `bss.undecided.vendor-check-required` once `bss-procurement-advisory` has dropped it from `renewal-and-exit-advice` (its contract already says it is dropped). People Enablement no longer cites it in any contract table or `errors` list. Replacement: none; the rule is guarantee 13 of `vendor-security-requirements` (P-13, third open register). Fourth open register, bss4-022. Still mentioned in prose in `domain-models/competency-questions.md` (lines about 1270, 1394, 1639, 1640) and in older review notes.
- **Widen** "raised by" for `bss.not-ready.role-not-open`, `bss.declined.selection-stays-with-team`, `bss.declined.background-check-not-in-screening`, `bss.declined.reference-check-not-in-screening` and `bss.undecided.screening-criteria` to add the three new screening contracts; `bss.not-ready.frameworks-not-published` and `bss.declined.selection-stays-with-team` to add the three new training contracts; `bss.not-found.no-fitting-recruiting-partner`, `bss.not-ready.recruiting-partner-not-chosen` and `bss.undecided.delegated-limit-values` to add `recruiting-partner-sourcing-to-membership-hiring-fitting-partners`.
- No new code. (Still no code for a deletion stopped by a legal hold, or for a team choosing a partner before the results are known; neither is given by a source.)

## Context-map links implied

- **Widen the label**, both maps, of the row Recruiting partner sourcing (Business Support, People Enablement) to Membership & hiring (Product Team, Management) (`ontologies/business-support/domain-models/context-map.md` line about 275; `ontologies/product-team/domain-models/context-map.md` line about 353): "the vendor check results" becomes "the check results (vendor security and privacy impact)" (bss4-054; pt4-041 says both results travel in the hand-back).
- No new row. The bss3-028 rows (Business Support map lines about 114, 115, 301, 302, 411, 412; Technical map lines about 235, 236; Management map lines about 426, 427) and the Privacy & data protection to Recruiting partner sourcing row (Business Support map line about 110, bss4-054 "the row already exists") are drawn.
- The Business Support own-team training row (line about 115) names only the request; the contract reads the training and materials as coming back, as on the Technical and Management rows. The cartographer may widen it to "a request for training from the team itself; the training and materials back".

## Other domains' files

- `ontologies/business-support/tools/operations/member-selection.yaml` (`bss-team-management`): add `emits` for `bss:event/member-selection/screening-requested` (operation `request-screening`, contract `bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates`, counterpart `bss:subdomain/candidate-screening-support`) and `bss:event/member-selection/training-requested` (operation `request-training`, contract `bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training`, counterpart `bss:subdomain/people-practice-training-materials`); add `consumes` of `bss:event/preliminary-candidate-screening/screened-candidates` and `bss:event/hiring-and-interviewing-training/training-delivered` on the same contracts if wanted; clear the open notes on both operations and open question 1; delete line 149's sentence if still there (bss4-027). Needs agreement from `bss-team-management` on the two event ids.
- `ontologies/management/tools/operations/member-selection.yaml` (`mgmt-team-management`, mgmt4-043): the `emits` entries for `mgmt:event/member-selection/screening-requested` and `training-requested` should cite `bss:catalog/contract/candidate-screening-support-to-mgmt-membership-hiring-screened-candidates` and `bss:catalog/contract/people-practice-training-materials-to-mgmt-membership-hiring-training`.
- The Technical Team's selection tool design (`tech-team-management`, tech4-023): name the two request events and cite `bss:catalog/contract/candidate-screening-support-to-tech-membership-hiring-screened-candidates` and `bss:catalog/contract/people-practice-training-materials-to-tech-membership-hiring-training`; then this agent adds the two `consumes` entries.
- `ontologies/product-team/tools/operations/member-selection-and-hiring.yaml` (`pt-management`, pt4-041): `read-fitting-recruiting-partners` consumes `bss:event/recruiting-partner-search/partner-recommendation-approved` on `bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners`, counterpart `bss:subdomain/recruiting-partner-sourcing`; the fact carries both check results (vendor and privacy), not Security's `vendor-assessment-result-approved`.
- `ontologies/business-support/tools/operations/data-protection-impact-checks.yaml` (`bss-data-management-security`, bss4-054): emit `bss:event/data-protection-impact-checks/privacy-check-result-approved` from `approve-privacy-check-result` (partner, or for a sole trader the firm's trading name only; result; date). Until then the two new `consumes` entries warn "consumed, not emitted".
- `ontologies/business-support/tools/operations/vendor-security-requirements.yaml` (`bss-data-management-security`, bss4-026): the `emits` of `vendor-assessment-result-approved`, if not yet written.
- `ontologies/business-support/knowledge-catalog/contracts/errors.md` (steward): the retirement and widenings above.

## W rows done and not done

| Row | State |
| --- | --- |
| bss4-011 | Done for People Enablement's permissions and bundles. `generate_tools.py --check` not run (no shell in this pass). |
| bss4-012 | Done for People Enablement's own questions touched by this apply (three retest notes). The flagged lines the row lists are other agents'. |
| bss4-014 | Done: seven contracts, event ids for Business Support (Proposal) and Management (agreed); Technical event left to `tech-team-management`. |
| bss4-022 | Done for People Enablement's citers. Retirement waits on Procurement Advisory's yaml and the steward. |
| bss4-026 | People Enablement's part was already done in the third apply (`consumes` of `vendor-assessment-result-approved` in both recruiting-partner designs) and is kept under bss4-055 A. |
| bss4-027 | People Enablement's part (the `request-screening` and `request-training` consumers) done for Business Support and Management; Technical not done (no event id). |
| bss4-036 | Done (operation, permission and bundle entry written; generator not run). |
| bss4-037 | Done (domain map and policy). `generate_agents.py` not run. |
| bss4-001 | S; the main session reruns the generators and checks. |

## Open points

1. The Business Support request event ids (`bss:event/member-selection/screening-requested`, `training-requested`) are named by this agent under bss4-014; `bss-team-management` should confirm them when it writes the `emits`.
2. The Technical Team's request events are not named (tech4-023; C11 parked in the Technical domain map's open questions). The two Technical contracts are written without them; no `consumes` entry until they are named.
3. The Product Team names no event for its request for a partner search or for engagement help; the agreed terms and signed contract going back are not on the bss3-025 row.
4. Whether a legal hold stops the deletion of materials feedback, and whether Records management & retention's schedule lists the 2-year period, are for `bss-data-management-security`.
5. Which Technical role calls the screening and training requests is not named by any source.
6. bss4-094 (E): legal limits on keeping records of candidates not hired (P-18 of the third register, "needs evidence"); US federal and the states involved (not listed), then Canada. For `research-librarian`; nothing applied.
7. No check script or generator was run in this pass: the main session should run `generate_tools.py`, `generate_agents.py`, `validate_tools.py`, `validate_catalog.py` and `generate_catalog_index.py` (the seven new contracts need index entries).
