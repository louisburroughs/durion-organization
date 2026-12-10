---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/mgmt-shared-operations
status: draft
owner: Management Team (Shared Operations)
---

# Apply 2, Step 1: notes of mgmt-shared-operations

I followed `../APPLY-2.md` Step 1 for the Shared Operations domain only (Standards, Shared services management, Workplace technology & support, Procurement). Sources: `../BOARD-ANSWERS.md`, `../CHOICES.md`, `../ROUND-3-OUTCOME.md`, `../ROUND-2-OUTCOME.md` and, for the wording of my own Proposals 8 and 21 that The Board confirmed, `../mgmt-shared-operations.md` and `../QUESTIONS.md` (Q-023, Q-058, Q-059, Q-068 to Q-077).

Choices that touch this domain: C-07 (my one code), C-16, C-17, C-18, C-19, C-20, C-21, C-22, C-23; C-26 items 1 and 2 and C-30 item 4 (graph only). Round-2 items: Q-111 (W-55, first-agreement operation and event), Q-051 (5) and Q-052 (consumers of my events, on the other side), Q-047 (my doubtful codes stay open: no change). Not mine to apply, though I am named: Q-119's optional edge (stays open), C-15 (Governance's new capability).

Every changed file keeps `status: draft`. I had no shell, so I ran no check; the stewards and the main session run `validate_tools.py`, `validate_catalog.py`, `generate_tools.py` and `generate_catalog_index.py`. Several operations now cite **codes that are not yet in `errors.md`** (listed under Error codes needed); `validate_tools.py` will fail on them until the Management steward adds them. Paths are under `ontologies/management/` unless they say otherwise.

## Changed

| Source | File | What changed |
| --- | --- | --- |
| C-07 | `knowledge-catalog/contracts/standards-exception-and-non-conformance-handling.md` | Source added. The two outputs to Enterprise risk now name the row Standards to Enterprise risk ("Risk of an accepted exception or an open shortfall"; Shared Operations 3). The error row for `mgmt.undecided.exception-risk-link-not-agreed` was removed. Open question 4 now says the link is decided and the code retired |
| C-07 | `tools/operations/standards-exception-and-non-conformance-handling.yaml` | The code was removed from `approve-exception` and `record-exception-lapse-review`; their open notes now name the row. The open question now says the row exists but has no cross-domain contract, so no event |
| C-07 | `knowledge-catalog/capabilities/standards-exception-and-non-conformance-handling.md` | Open question 4: the row is drawn, the code retired; no cross-domain contract yet |
| C-16 | `tools/operations/mandatory-cross-team-change-coordination.yaml` | **New commands** `record-readiness-notice` (`ai_agent: with_person`, caller `mgmt:role/shared-services-agreement-owner`, guarantee 10) and `record-what-gives-way` (`ai_agent: none`, preconditions 4 and 5, guarantees 2, 3, 4, 10 and 12, raises the new `mgmt.not-permitted.legal-obligation-date-not-moved`). Both draft names. No events (see Open points). Open notes of `record-team-progress` and `record-method-and-tooling` and the open questions updated; Q-052's consumer noted |
| C-16 | `knowledge-catalog/contracts/mandatory-cross-team-change-coordination.md` | Sources added. The readiness-notice input names its operation. New output "What gives way". New precondition 5. Guarantee 10 rewritten (the notice is recorded in Shared services management; the Management Team decides by consensus; any of the three may give way). New guarantee 12 (a date set by law never gives way). Error table: `fixed-date-choice-and-change` row narrowed; new row for `legal-obligation-date-not-moved`. Open question 7 marked decided, with what stays open |
| C-16 | `knowledge-catalog/specifications/mandatory-cross-team-change-coordination.feature` | Scenario renamed and widened: "The Management Team decides what gives way when the Technical Team cannot be ready". New scenario "A date set by law does not give way". Source added |
| C-16 | `knowledge-catalog/capabilities/mandatory-cross-team-change-coordination.md` | Exceptions bullet and open question 7 record the decision |
| C-17 | `tools/operations/break-glass-access-custody.yaml` | **New commands** `request-emergency-access-use` and `approve-emergency-access-use` (both `ai_agent: none`; callers are candidate roles from the graph: `pt:role/membership-coordinator`, `pt:role/tmlu-steward`, `bss:role/bss-membership-coordinator`, `tech:role/tmlu-steward`, `mgmt:role/management-responsibilities-steward`; which roles may ask or authorise is Q-070, a role question). `record-emergency-access-use` now takes "The authorisation of the use" as a required input, adds precondition 5 and guarantee 9, and raises `mgmt.not-ready.emergency-access-not-authorised` instead of `mgmt.undecided.emergency-access-request-and-authorisation`. Open question 1 replaced |
| C-17 | `knowledge-catalog/contracts/break-glass-access-custody.md` | Source added; summary updated. The request and the authorisation are two inputs. New precondition 5 and guarantee 9 (two people; the authoriser holds a different role; the administrator never authorises their own request). Error table: the undecided row replaced by `emergency-access-not-authorised`; new row `emergency-access-self-authorisation`. Open question 1 marked decided, the role question kept |
| C-17 | `knowledge-catalog/specifications/break-glass-access-custody.feature` | New scenarios "A use of emergency access needs two people" and "Nobody authorises their own request"; header updated |
| C-17 | `knowledge-catalog/capabilities/break-glass-access-custody.md` | Exception moved from "not settled" to "settled"; open question 1 narrowed to the role question |
| C-18, C-19 | `tools/operations/corporate-vendor-management.yaml` | **New commands** `record-vendor-escalation` (`with_person`, Corporate buyer), `propose-vendor-exit` (`with_person`), `record-vendor-exit` (`ai_agent: none`, raises `mgmt.not-ready.vendor-exit-not-decided` and keeps `vendor-exit-data-return`) and `hand-over-contract-facts` (`with_person`, Corporate buyer, output to `mgmt:subdomain/disputes-claims`). `vendor-issue-to-claim-handover` removed from `record-vendor-experience`. Open questions rewritten |
| C-18, C-19 | `knowledge-catalog/contracts/corporate-vendor-management.md` | Source added; summary updated. New inputs (the subdomains that use the vendor; the exit decision) and outputs (contract facts for a vendor claim, replacing the record "for a claim"; the escalation; the proposed and recorded exit). New precondition 4, guarantees 7 (who decides an exit: the subdomain with the need with the Corporate buyer for a single-subdomain vendor; Management Team consensus for any vendor used more widely; no new gate on Product Teams) and 8 (contract facts to Disputes & claims). Error table: the claim row replaced by `vendor-exit-not-decided`. Rules and open questions 2 and 5 updated |
| C-18, C-19 | `knowledge-catalog/specifications/corporate-vendor-management.feature` | Three new scenarios (single-subdomain exit; wider exit by consensus; contract facts for a vendor claim); header updated |
| C-18, C-19 | `knowledge-catalog/capabilities/corporate-vendor-management.md` | Settled exceptions added; open questions 3 and 6 narrowed; Contract line updated |
| C-19 | `tools/operations/shared-vendor-contract-ownership.yaml` | **New command** `hand-over-contract-facts` (`with_person`, Corporate buyer, guarantee 15). `vendor-issue-to-claim-handover` removed from `read-shared-vendor-contract`. Open question updated |
| C-19 | `knowledge-catalog/contracts/shared-vendor-contract-ownership.md` | Source added. Output "Contract facts for a vendor claim" names the new row. New guarantee 15. The claim error row removed. Open questions 2 and 6 updated |
| C-19 | `knowledge-catalog/specifications/shared-vendor-contract-ownership.feature` | New scenario "Contract facts for a shared vendor's claim go to Disputes & claims"; header updated |
| C-19 | `knowledge-catalog/capabilities/shared-vendor-contract-ownership.md` | "Not settled" bullet and open question 6 narrowed |
| C-20 | `tools/operations/device-provisioning-and-lifecycle.yaml` | **New commands** `record-device-recovery` (`with_person`; Workplace technology administrator or Workplace support agent; wipes nothing before the hold check) and `record-device-not-returned` (`ai_agent: none`; output to `mgmt:subdomain/employment-separation`; remote lock at once, remote wipe only after the hold check). Both raise `mgmt.not-ready.legal-hold-check-not-cleared`; the second also `mgmt.undecided.device-not-returned` (to be narrowed). Open questions updated |
| C-20 | `knowledge-catalog/contracts/device-provisioning-and-lifecycle.md` | Scope widened to a leaver's device. Sources, three inputs, two outputs, precondition 4, guarantees 6 to 8, two error rows and open questions 2 and 6 |
| C-20 | `knowledge-catalog/specifications/device-provisioning-and-lifecycle.feature` | Two new scenarios ("A leaver's device is recovered and wiped only after the hold check clears"; "A device not returned is decided in Employment & separation"); header updated |
| C-20 | `knowledge-catalog/capabilities/device-provisioning-and-lifecycle.md` | Scope note, a settled exception and open question 8 |
| C-20 | `knowledge-catalog/capabilities/workplace-asset-register.md`, `knowledge-catalog/contracts/workplace-asset-register.md`, `tools/operations/workplace-asset-register.yaml` | "Who decides" and "whether a wipe is forced" marked decided; what the register shows for a device not returned stays open; the recovery input now names `record-device-recovery` as the reporter |
| C-23 | `tools/operations/joiner-and-leaver-setup.yaml` | `approval` block on `record-leaver-account-closure` (`approver_role: mgmt:role/workplace-technology-administrator`, `before_effect`). Open note and open question updated |
| C-23 | `knowledge-catalog/contracts/joiner-and-leaver-setup.md` | Sources added; new guarantee 12; the closure output names it |
| C-23 | `knowledge-catalog/specifications/joiner-and-leaver-setup.feature` | New scenario "Closing a leaver's account is approved before it takes effect" |
| Q-111 (W-55), C-21, C-22 | `tools/operations/service-agreement-management.yaml` | **New commands** `propose-service-agreement` (`with_person`), `record-service-agreement` (`ai_agent: none`), `record-agreement-renewal` (`ai_agent: none`) and `record-agreement-realignment` (`ai_agent: none`). **New event** `mgmt:event/service-agreement-management/service-agreement-made` (emits, on `shared-services-management-to-service-catalog-service-levels-service-agreements`, counterpart `bss:subdomain/service-catalog-service-levels`, from `record-service-agreement`). The stale open question about the Technical Team's contract was corrected (`shared-services-management-to-packaging-dissemination-service-agreements` exists) |
| Q-111, C-21, C-22 | `knowledge-catalog/contracts/service-agreement-management.md` | Scope widened; sources; four inputs, two outputs; precondition 6; guarantees 12 (first agreement), 13 (fixed-term renewal) and 14 (realignment at once, with `tech-experimentation-innovation`'s condition); three new error rows; open questions 4 and 6 |
| Q-111, C-21, C-22 | `knowledge-catalog/specifications/service-agreement-management.feature` | Three new scenarios (first agreement; fixed-term renewal; changed service standard changes an agreement at once); header updated |
| Q-111, C-21, C-22 | `knowledge-catalog/capabilities/service-agreement-management.md` | Scope note; open questions 3 and 7 |
| Q-111, C-22 | `knowledge-catalog/capabilities/service-standards-alignment.md`, `knowledge-catalog/contracts/service-standards-alignment.md`, `tools/operations/service-standards-alignment.yaml` | The stale "how a first agreement is drafted is open" text now names `propose-service-agreement`; the realignment note names `record-agreement-realignment` |

To regenerate: 15 new operations need `generate_tools.py` (permissions and access capabilities): `mandatory-cross-team-change-coordination/record-readiness-notice`, `.../record-what-gives-way`; `break-glass-access-custody/request-emergency-access-use`, `.../approve-emergency-access-use`; `corporate-vendor-management/record-vendor-escalation`, `.../propose-vendor-exit`, `.../record-vendor-exit`, `.../hand-over-contract-facts`; `shared-vendor-contract-ownership/hand-over-contract-facts`; `device-provisioning-and-lifecycle/record-device-recovery`, `.../record-device-not-returned`; `service-agreement-management/propose-service-agreement`, `.../record-service-agreement`, `.../record-agreement-renewal`, `.../record-agreement-realignment`. Ten new scenarios need `generate_catalog_index.py` only if the index counts them.

## Graph changes needed

| Source | Graph | Change |
| --- | --- | --- |
| C-30 item 4 (J5, W-32) | Management | Remove the edge `mgmt:journey/mandatory-cross-team-change` `uses` `tech:capability/migration-method-development` with `props.stage: 4` (graph.yaml about line 24710). Stage 4 keeps `tech:capability/cross-team-migration-method` and `tech:capability/mandatory-change-tooling` |
| C-26 item 2 (Q-059) | Product Team | Remove the edge `pt:capability/customer-environment-and-data-migration` `precedes` `mgmt:capability/supplier-risk-and-exit-planning` (Product Team graph.yaml about line 27191), with no redraw |
| C-26 item 1 (Q-058) | Technical, Management | Nothing: `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection` stays undrawn (checked: it is in no graph) |
| C-17 | Management | Wording only: the stage 3 gap of `mgmt:journey/break-glass-access` ("Who may ask for emergency access and who authorises its use is not set.") becomes "Two-person rule (The Board, C-17): the dependent team asks, a holder of a different role authorises; which roles is a role question (Q-070)." |
| C-20 | Management | Wording only: the stage 6 gap of `mgmt:journey/workplace-leaver-recovery` becomes "Employment & separation decides what follows a device not returned; remote lock at once, remote wipe only after the hold check clears (The Board, C-20). When a device counts as not returned is policy content (Q-074). The hold is re-checked when the disposal takes effect (open register mgmt-032)." |
| C-19 | Management | Wording only: the stage 4 gap of `mgmt:journey/vendor-performance-issue` becomes "The point at which a vendor issue becomes a claim is not defined (unlike chargebacks); once it is one, the Corporate buyer hands the contract facts to Disputes & claims (The Board, C-19)." |
| C-21 | Management | Wording only, optional: `mgmt:journey/service-agreement-lifecycle` stage 6 "Renewal, change or withdrawal" could carry the gap "The renewal term is policy content (Q-076)." |

No new capability node: none was confirmed in this domain.

## Error codes needed

All in the Management `knowledge-catalog/contracts/errors.md`.

**Retire:**

| Code | Why | Still cited elsewhere? |
| --- | --- | --- |
| `mgmt.undecided.exception-risk-link-not-agreed` | The Board, C-07: settled by the row Standards to Enterprise risk (Shared Operations 3) | No contract or tool design cites it now. One mention remains in `domain-models/competency-questions.md` (line about 2713), which I did not edit |

**Retire where nobody cites it, otherwise narrow (C-17, C-19 said "retires", but other domains still cite them):**

| Code | My files | Still cited by | Proposal for the steward |
| --- | --- | --- | --- |
| `mgmt.undecided.emergency-access-request-and-authorisation` | Removed from `break-glass-access-custody` (contract and tool design) | `product-cover-arrangement` contract (line 80) and tool design (line 103), owned by `mgmt-strategy-governance` | Retire once `mgmt-strategy-governance` replaces it there with `mgmt.not-ready.emergency-access-not-authorised` (see Other domains' files). Until then keep the row, with "Raised by" narrowed to `product-cover-arrangement` |
| `mgmt.undecided.vendor-issue-to-claim-handover` | Removed from `corporate-vendor-management` and `shared-vendor-contract-ownership` | `lawsuit-and-claim-intake`, `supplier-claim-pursuit` (`mgmt-risk-compliance`), `financial-fraud-investigation` (`mgmt-finance-investor-relations`); all use it for "when does an issue or finding become a claim", which C-19 does not settle | **Narrow** instead of retiring: meaning "It is not defined when a vendor issue, or a finding that a supplier owes the corporation, becomes a claim; the hand-over once it is one is decided (C-19)". Raised by: the three contracts above; drop my two |

**Add (new codes my files now cite):**

| Code | Meaning | Raised by | Caller does next | Source |
| --- | --- | --- | --- | --- |
| `mgmt.not-permitted.legal-obligation-date-not-moved` | What gives way after the Technical Team's readiness notice would move a fixed date that comes from a legal obligation; the date stands | `mgmt:catalog/contract/mandatory-cross-team-change-coordination` | The Management Team chooses the scope or the teams' own method or proof instead | The Board, C-16; Risk & Compliance other 19 |
| `mgmt.not-ready.emergency-access-not-authorised` | Emergency access is to be used and no authorisation by a holder of a role different from the requester's is recorded; nothing is recovered | `mgmt:catalog/contract/break-glass-access-custody` (and, once changed, `product-cover-arrangement`) | Has the use requested and authorised under the two-person rule | The Board, C-17 |
| `mgmt.not-permitted.emergency-access-self-authorisation` | The person authorising a use of emergency access is the requester, or the administrator who would carry out their own request; nothing is authorised | `mgmt:catalog/contract/break-glass-access-custody` | A holder of a different role authorises | The Board, C-17 |
| `mgmt.undecided.service-agreement-renewal-term` | A first agreement or a renewal needs the length of its fixed term and policy sets none; no term is assumed | `mgmt:catalog/contract/service-agreement-management` | Stop and raise the open question | The Board, C-21 (term is policy content, Q-076) |
| `mgmt.not-permitted.unapproved-method-made-binding-by-service-standard` | A changed service standard would make a Technical Team method or tooling binding on a team when it is not itself an approved standard; the agreement is realigned without it | `mgmt:catalog/contract/service-agreement-management` | Take the method or tooling through the Technical Team's proposal and Standards' approval if it is to bind | The Board, C-22, with `tech-experimentation-innovation`'s condition |
| `mgmt.not-ready.service-standards-check-not-finished` | The first agreement for a new service is to be made before its check against the service standards is finished; no agreement is made | `mgmt:catalog/contract/service-agreement-management`, `mgmt:catalog/contract/service-standards-alignment` | Finish the check in Service standards alignment | Service Management 5 (both contracts already named it "to be defined"; my new operations now cite it) |

**Widen:**

| Code | Widening |
| --- | --- |
| `mgmt.not-ready.vendor-exit-not-decided` | Meaning: "An exit is acted on before it is decided where it sits: by Management Team consensus after the continuity check for a vendor every product depends on (Shared Operations 5) or any vendor used more widely, or by the subdomain that has the need with the Corporate buyer for a vendor only one Management subdomain uses (The Board, C-18)". Raised by: add `mgmt:catalog/contract/corporate-vendor-management` |
| `mgmt.not-ready.legal-hold-check-not-cleared` | Raised by: add `mgmt:catalog/contract/device-provisioning-and-lifecycle` (a leaver's device wiped, locally or remotely, before the check clears; C-20) |

**Narrow:**

| Code | Narrowing |
| --- | --- |
| `mgmt.undecided.device-not-returned` | Meaning: "It is needed when a leaver's device counts as not returned (reminders or days), or what the asset register shows for it; who decides what follows and when a remote wipe may follow are decided (The Board, C-20)". Raised by: add `mgmt:catalog/contract/device-provisioning-and-lifecycle`; source: policy content (Q-074) |
| `mgmt.undecided.fixed-date-choice-and-change` | Meaning: "The fixed date of a mandatory change is to be chosen, or moved once published for a reason other than the Technical Team's readiness notice (which C-16 settles); a published date stands" |

## Context-map links implied

| From (team, subdomain) | To (team, subdomain) | Label | Source |
| --- | --- | --- | --- |
| Management, Procurement | Management, Disputes & claims | Contract facts for a vendor claim | The Board, C-19 (named in the choice). Needs `mgmt-risk-compliance`'s agreement, named in the recommendation; C-19 A adopts it with the row |
| Management, Workplace technology & support | Management, Employment & separation | A leaver's device not returned, for Employment & separation's decision on any step with the person | The Board, C-20. The existing row runs only the other way (leaver signal). `mgmt-human-resources`' offboarding files already consume the fact (`offboarding.md` input; `offboarding.yaml` open question) |

Not drawn by me and not implied as new rows: C-16's outcome travels on the existing two-way row Product Teams and Shared services management and the existing Technical Team row (the cartographer may widen the Technical Team to Shared services management readiness row to "...; what gives way back", but no source names that wording, so I list it under Open points instead). C-17's request crosses a team boundary from the dependent team to Workplace technology & support; no source names that row either (Open points).

## Other domains' files

| Agent | File | Change |
| --- | --- | --- |
| `mgmt-strategy-governance` | `knowledge-catalog/contracts/product-cover-arrangement.md` (line 69 note and error row line 80) and `tools/operations/product-cover-arrangement.yaml` (line 103) | Replace `mgmt.undecided.emergency-access-request-and-authorisation` with `mgmt.not-ready.emergency-access-not-authorised` (two-person rule, The Board, C-17), or drop it if the cover arrangement never uses emergency access itself |
| `mgmt-risk-compliance` | `knowledge-catalog/contracts/supplier-claim-pursuit.md`, `knowledge-catalog/contracts/lawsuit-and-claim-intake.md` and their tool designs | Keep `vendor-issue-to-claim-handover` for "when a supplier failure becomes a claim" under the narrowed meaning; the intake now receives "Contract facts for a vendor claim" from Procurement's two `hand-over-contract-facts` operations (an input row in `lawsuit-and-claim-intake` and/or `supplier-claim-pursuit` is that agent's choice; no source names which) |
| `mgmt-finance-investor-relations` | `knowledge-catalog/contracts/financial-fraud-investigation.md` (line 85), `tools/operations/financial-fraud-investigation.yaml` (line 144) | Nothing required: the code stays under the narrowed meaning. Optional: reword to say the hand-over route for a vendor is decided (C-19) |
| `mgmt-human-resources` | `tools/operations/offboarding.yaml` (open question at line 330) | The sending operation is now named: `mgmt:operation/device-provisioning-and-lifecycle/record-device-not-returned`, output fact "That a leaver's device is not returned" to `mgmt:subdomain/employment-separation`. No event yet (no cross-domain contract); the operation that records Employment & separation's decision is that agent's to name |
| `bss-service-management` | `ontologies/business-support/tools/operations/service-level-definition.yaml` | Add a `consumes` entry for the new `mgmt:event/service-agreement-management/service-agreement-made` (on `mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements`), most likely on `propose-service-level`, so that a provisional level is proposed against the first agreement and recorded without the provisional mark (Q-111) |
| Management steward | `knowledge-catalog/contracts/shared-services-management-to-service-catalog-service-levels-service-agreements.md` | Add the output "The service agreement in force" (a first agreement, Q-111) beside the changed or withdrawn agreement, so that the new event rests on the contract |
| `pt-management` | `ontologies/product-team/tools/operations/mandatory-change-planning.yaml` | Q-052 (round 3 consent): reword the note at line about 260 ("not as a consumed event") and add the `consumes` entry for `mgmt:event/mandatory-cross-team-change-coordination/mandatory-change-published` on `propose-plan`. Optional: an input for "What gives way" (C-16) on the same operation |
| `bss-service-management`, `tech-experimentation-innovation` | their service-level and technical-service-offering files | Informed only: a first agreement, a fixed-term renewal and a realignment at once now exist on this side (C-21, C-22, Q-111) |

## Open points

| Item | Why it was not carried further |
| --- | --- |
| Roles for the two-person rule (Q-070) | A role question, parked in Management open question 13. The callers in the tool design are candidate roles from the graph, not a choice |
| `bss-data-management-security`'s agreement (C-17, C-20) | Its agreement for Identity & access management (privileged access) and for the remote lock and wipe was named in the recommendations and is not recorded. The Board's answer stands; the agreement is listed |
| C-19 and `mgmt-risk-compliance` | C-19 A adopts the row; `mgmt-risk-compliance`'s agreement was named and is not separately recorded |
| Stage uses implied by C-18, C-19, C-20 | `vendor-performance-issue` stage 4 does not `uses` `corporate-vendor-management` or `shared-vendor-contract-ownership`, though both now hand the contract facts over there; `workplace-leaver-recovery` stage 6 does not name `mgmt:role/employment-and-separation-officer`; `corporate-vendor-lifecycle` stage 5 is not split by C-18's two deciders. No source names these stage changes, so they are listed, not applied (a journey's stages change only on a Board answer) |
| Events not written | No cross-domain contract realizes: Standards to Enterprise risk (C-07), Procurement to Disputes & claims (C-19), Workplace technology & support to Employment & separation (C-20), Shared services management to the Technical Team for a mandatory change's outcome (C-16), or the Technical Team side of a first agreement (Q-111). Each operation names its output fact and says so in its open note |
| Policy content | When a device counts as not returned (Q-074); the length of a service agreement's fixed term (Q-076). Not proposed |
| C-22 and Shared Operations 11 | C-22 makes an agreement change at once on a changed service standard, with no adopt-or-decline step; Proposal 21(f) had the providing team adopt or decline. I followed The Board's answer: `record-agreement-realignment` records the change and the providing team brings its levels into step. Whether `service-standards-alignment` checks the realigned agreement is not recorded |
| Shared vendors and C-18 | C-18 covers the corporation's other vendors. Escalation with a vendor every product depends on still has no rule; its exit stays with Shared Operations 5 |
| Q-119 optional edge | Stays open: `technical-standards-approval` (mine) and `standards-publication-and-versioning` (`tech-architecture-standards`'s name) are not agreed, and option B needs no edge |
| Competency questions | `domain-models/competency-questions.md` still mentions `exception-risk-link-not-agreed` and `vendor-issue-to-claim-handover`; and Business Support's mentions `emergency-access-request-and-authorisation` (line about 2881). Not edited (not my files); flag for a retest |
| Checks | No shell: nothing was run. Codes listed under "Add" must be in `errors.md` before `validate_tools.py` passes |
