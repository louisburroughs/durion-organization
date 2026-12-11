---
id: mgmt:review/open-register-4-apply-4/pt-product-development
status: draft
owner: Product Team (Product Development)
---

# Fourth open register, apply step 1: pt-product-development

Domain: Product Development in the Product Team (Product design & UX; Product engineering; DevOps; SRE). Sources: `BOARD-ANSWERS.md`, `FINAL-SET.md` (with the `ROUND-2-OUTCOME.md` section 6 apply notes and `ROUND-3-OUTCOME.md`) and the W rows in `README.md` that name this agent. Only this domain's own files were changed, apart from the pt4-033 descriptions in the two assembled tools files. No check script was run (no shell). Everything written is `status: draft`; policy wording keeps the agents' "needs evidence" flag and gives no figure the source does not give.

## Changed

All paths are under `ontologies/product-team/`.

| File | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/contracts/billing-integration-operation.md` | New guarantee 6: a resumption is applied at once and reported back; central billing counts the 4 hours and raises the incident if the cause is on the product side; the product keeps no clock of its own (closes C38). New guarantee 7: no payment card data in the product (at most a token, the last four digits and the card type). Rules enforced; open question 4 partly settled. | pt4-058 (b), P-33, P-19 |
| `knowledge-catalog/specifications/billing-integration-operation.feature` | Two scenarios: the 4-hour incident raised by central billing; no payment card data. | pt4-058, P-19 |
| `tools/operations/billing-integration-operation.yaml` | `record-service-stop-or-resumption` guarantees [3, 6, 7]; note and open questions. | pt4-058, P-19 |
| `knowledge-catalog/capabilities/billing-integration-operation.md` | Two Exceptions bullets; Rules cite P-19. | pt4-058, P-19 |
| `knowledge-catalog/contracts/backup-and-restore-operation.md` | New guarantee 8 states P-53's disposal method once: deletion from production; backups expire on their normal schedule (key destruction where allowed); vendors delete and confirm in writing; a content-free disposal record (class, store, date, method, the legal-hold check against Records management & retention's holds, role). Draft, needs evidence. `pt.undecided.deletion-from-backups` error row removed; open questions 2 and 7; Rules; sources. | pt4-059 A, condition from `bss-data-management-security` |
| `knowledge-catalog/specifications/backup-and-restore-operation.feature` | Scenario "Disposal follows P-53's method and leaves a content-free record". | pt4-059 |
| `tools/operations/backup-and-restore-operation.yaml` | `dispose-backup`: undecided code removed, guarantees [4, 8]. `dispose-product-held-records`: disposal method input `required: always`; new output, the disposal record; guarantees [6, 8]. | pt4-059 |
| `knowledge-catalog/capabilities/backup-and-restore-operation.md` | Exceptions and open questions 2 and 6. | pt4-059 |
| `knowledge-catalog/contracts/customer-environment-closure.md` | New guarantee 7 cites backup guarantee 8 and keeps the closure's own confirmation (deletion from production and the backup expiry date), the record Product retirement execution cites; new output row; guarantee 6 now names its scenario; undecided error row removed; open questions 3 and 4; Rules; sources. | pt4-059 A, pt4-031 |
| `knowledge-catalog/specifications/customer-environment-closure.feature` | Two scenarios: customer accounts closed here and Identity & access management removes only Durion people's access; the closure confirms deletion and the backup expiry date. | pt4-059, pt4-060, pt4-031 |
| `tools/operations/customer-environment-closure.yaml` | Undecided code removed from two operations; guarantee 7 added; new output "The closure's disposal confirmation" to `pt:subdomain/product-succession-continuity`. | pt4-059 |
| `knowledge-catalog/capabilities/customer-environment-closure.md` | Exceptions; open questions 3 and 4. | pt4-059, pt4-060 |
| `knowledge-catalog/contracts/customer-environment-and-data-migration.md` | Guarantee 4 narrowed to Durion people's access; new guarantee 9 (the customer's own user accounts are created here under Business Support's security policy); new guarantee 10 (P-18: an unaccepted or failed setup is disposed of 30 days after failure or decline, or kept to at most 90 days in all on a written retry; disposal by P-53's method after a fresh legal-hold check); guarantee 8 names its scenario. Error rows for `customer-access-on-environment-setup` and `failed-migration-or-unaccepted-setup` removed; rows for `pt.not-ready.unaccepted-environment-period-not-passed` (new, proposed) and `pt.declined.customer-data-under-legal-hold` added. Open questions 3 and 5; 3a removed; sources. | pt4-060, P-18, pt4-031 |
| `knowledge-catalog/specifications/customer-environment-and-data-migration.feature` | Access scenario narrowed; four scenarios: customer accounts created here; failed or declined migration rolled back; disposal 30 days after; written retry to at most 90 days. | pt4-060, P-18, pt4-031 |
| `tools/operations/customer-environment-and-data-migration.yaml` | `propose-migration-result`: new output for customer accounts, guarantees to 9, undecided codes removed. `decline-migration-result`: undecided code removed, `open: false`. New operation `dispose-unaccepted-environment` (command; guarantee 10; errors `pt.not-ready.unaccepted-environment-period-not-passed`, `pt.declined.customer-data-under-legal-hold`, `pt.not-found.customer-environment-not-found`; caller and approver `pt:role/delivery-engineer`, `before_effect`; `ai_agent: with_person`). | pt4-060, P-18 |
| `knowledge-catalog/capabilities/customer-environment-and-data-migration.md` | Exceptions; open questions 3 and 5. | pt4-060, P-18 |
| `knowledge-catalog/contracts/usability-testing.md`, `.feature`, `capabilities/usability-testing.md`, `tools/operations/usability-testing.yaml` | New guarantee 6: recordings 90 days and masked notes 2 years (P-52); other raw material 12 months (P-12); consent records kept as long as the material plus 12 months; a legal hold still keeps material. Two scenarios; guarantees [1, 2, 3, 5, 6]. Draft. | pt4-065 B, K-20, C-03 |
| `knowledge-catalog/contracts/architecture-and-framework-selection.md`, `.feature`, `tools/operations/architecture-and-framework-selection.yaml` | Guarantee 10 and output row: a team's request for a standard, a revision or a retirement goes to Technical standards as advice. New operation `request-standard-change` (command; callers product-engineer and team-governance-liaison; `on_behalf_of: required`; `errors: []`). Scenario added. Optional input "Links to the Domain Decision Records the choice rests on" on `record-architecture-decision`. | pt4-070, pt4-034 (W) |
| `knowledge-catalog/contracts/delivery-pipeline-operation.md`, `.feature`, `tools/operations/delivery-pipeline-operation.yaml` | Input row "A warning of a fault in delivery tooling" from API documentation & contract tooling; guarantee 9: it is advice; DevOps decides roll back or keep, as a pipeline change the Delivery engineer approves. Scenario; conditional input on `propose-pipeline-change`, guarantees [2, 3, 8, 9]. | tech4-056 |
| `knowledge-catalog/contracts/recovery-exercising.md`, `.feature`, capability entry, `tools/operations/recovery-exercising.yaml` | Output row and guarantee 6: the team's recovery results go to Enterprise risk (`mgmt:capability/corporate-continuity-planning`) as a report, never a gate. `pt.undecided.recovery-results-to-enterprise-risk` removed; `read-recovery-results` now `open: false`; `approve-recovery-result` gets the output, guarantees [1, 2, 5, 6]. Scenario. | mgmt4-056 row 3 |
| `knowledge-catalog/contracts/live-product-maintenance.md`, `.feature`, `tools/operations/live-product-maintenance.yaml` | Guarantee 7 extended: model-provider notices received by task (a model change to the Product engineer; a provider exit to the team purchasing coordinator, the SRE contributing; sender `tech:role/model-provider-watcher`). Scenario. | R-08 |
| Contracts and specifications of `production-infrastructure-operation` (g10), `customer-integration-building` (g8), `customer-data-loss-handling` (g7), `production-ai-agent-oversight` (precondition 7, g12), `sandbox-environment-provisioning` (g7) | One scenario each for the guarantee that had "no scenario yet"; the text in the contract now names the scenario. Migration g8 and closure g6 are above. | pt4-031 (W) |
| `knowledge-catalog/contracts/vendor-data-recovery.md`; `tools/operations/vendor-data-recovery.yaml` | Consumes `pt:event/team-vendor-exit-planning/vendor-exit-plan-approved` (counterpart Purchasing & outside services, on `propose-vendor-data-recovery`); the input is marked as personal data, with a note. | pt4-027 (W) |
| `knowledge-catalog/contracts/shipped-component-inventory.md`, capability entry, `tools/operations/shipped-component-inventory.yaml` | Links, entry and `open_note` follow the one widened row to Reusable frameworks & components. | pt4-061, tech4-048 (a) |
| `tools/permissions.yaml` | Descriptions written, `described: true`, for this domain's 12 TODO permissions: `backup-and-restore-operation/dispose-product-held-records`; `billing-integration-operation/record-service-stop-or-resumption`; `go-live-readiness-check/` propose, approve, decline, read; `production-ai-agent-oversight/issue-periodic-agent-risk-input`; `release-planning-and-rollback/issue-periodic-delivery-risk-input`; `vendor-data-recovery/` propose, approve, decline, read. | pt4-033 (W) |
| `tools/access-capabilities.yaml` | Label and description written, `described: true`, for `pt:access/backup-and-restore-operation`, `billing-integration-operation`, `go-live-readiness-check`, `production-ai-agent-oversight`, `release-planning-and-rollback`, `vendor-data-recovery`. | pt4-033 (W) |

## Graph changes needed

- `pt:journey/customer-environment-closure`: clear the stage 5 gap "How deletion reaches backups is not stated" (settled by pt4-059 A).
- Confirm, not decided: `pt:role/team-purchasing-coordinator` `relates_to` `pt:capability/live-product-maintenance` (R-08 names that role as the receiver of a provider exit).
- Not decided, open: whether stage 8 of `pt:journey/backup-and-recovery-assurance` `uses` `pt:capability/recovery-exercising` for the report to Enterprise risk.
- No role is added. Nothing else is removed.

## Error codes needed

- **Retire** (Product Team `errors.md`): `pt.undecided.recovery-results-to-enterprise-risk` (no longer cited by this domain). Also `pt.undecided.deletion-from-backups`, `pt.undecided.customer-access-on-environment-setup` and `pt.undecided.failed-migration-or-unaccepted-setup`, **but only after** the other domains' files below stop citing them.
- **Add** `pt.not-ready.unaccepted-environment-period-not-passed`: "An unaccepted or failed customer environment was to be disposed of before P-18's 30 days had passed, or while a written retry within 90 days in all is pending; it is kept." Raised by `customer-environment-and-data-migration`.
- **Widen** "Raised by" of `pt.declined.customer-data-under-legal-hold` to include `customer-environment-and-data-migration` (`dispose-unaccepted-environment`).
- pt4-021: no file of this domain cites `capacity-cost-tracking-source-undefined` or `shipped-component-inventory-handover-not-agreed`; only the Technical Team's `capacity-planning-practice` and `component-inventory-tooling` do (for `tech-delivery-practices-tooling`).

## Context-map links implied

- SRE (Product Team) to Enterprise risk (Management Team): "Results of the team's recovery tests, for the corporate continuity plan; a report, never a gate" (mgmt4-056 row 3). Both teams' maps.
- Product engineering (Product Team) to Reusable frameworks & components (Technical Team), widened to one row: "Shipped-component records, read for adoption; component adoptions recorded in the recommendation and adoption register by the adopting team's Product engineer (R-28)" (pt4-061, tech4-048 a). Both teams' maps.
- API documentation & contract tooling (Technical Team) to DevOps (Product Team): "A warning of a fault in delivery tooling; advice, DevOps decides" (tech4-056). Add if the row is not there; both maps.
- Product engineering to Technical standards for `request-standard-change`: the row already exists (tech3-032); no change.

## Other domains' files

- `pt-customer-experience`: `knowledge-catalog/contracts/customer-onboarding.md` (open question 8 and the error row near line 114) and `tools/operations/customer-onboarding.yaml` (near line 106) still cite `pt.undecided.customer-access-on-environment-setup`; settled by pt4-060 (accounts created in Customer environment and data migration). `knowledge-catalog/contracts/customer-onboarding-education-to-devops-data-migration-and-environment.md` line 81 cites `pt.undecided.failed-migration-or-unaccepted-setup`; settled by P-18 and pt3-047 (migration guarantee 10). `customer-off-boarding.md` (contract open question 9 and the capability entry near line 116) still cites the backups gap; settled by pt4-059 (backup guarantee 8, closure guarantee 7).
- `pt-finance`: `knowledge-catalog/contracts/purchasing-outside-services-to-devops-vendor-exit-plan.md`: close open question 1 and update its Links line; the consumer is `pt:operation/vendor-data-recovery/propose-vendor-data-recovery`.
- `bss-data-management-security`: `ontologies/business-support/knowledge-catalog/capabilities/retention-schedule-management.md` line 89 says P-18's disposal is carried out by `pt:capability/customer-environment-closure`. In this domain the disposal of an unaccepted setup sits in `pt:capability/customer-environment-and-data-migration` (the environment was never accepted, so it is never closed). Change that line, or treat as a cross-team conflict (see Open points).
- `pt-product-ontology`: `research-privacy-safeguards` should cite the same pt4-065 retention periods as usability testing guarantee 6.
- `tech-delivery-practices-tooling`: name the event id of the fault warning (tech4-056), so that `delivery-pipeline-operation.yaml` can add a `consumes` entry.

## W rows done and not done

| Row | State |
| --- | --- |
| pt4-021 | Done for this domain: nothing of ours cites the two codes. |
| pt4-027 | Done on the consumer side (vendor-data-recovery). Finance closes its open question. |
| pt4-031 | Done: all seven guarantees have a scenario. |
| pt4-033 | Done for this domain: 12 permissions and 6 access capabilities. The two new operations (`request-standard-change`, `dispose-unaccepted-environment`) get permission entries only when `python3 scripts/generate_tools.py` is run, and will then need descriptions. |
| pt4-034 | Done: the optional DDR-links input on `record-architecture-decision` (the contract row was already there). |

## Open points

- P-21 and C-05 (masking before a sandbox copy): no Product Development capability is named as handing product material to a Technical Team sandbox, so nothing was applied.
- P-38 hand-back: belongs to `pt-product-evolution`.
- The product research repository has no disposal operation, so usability testing's retention periods cannot yet be applied by any operation.
- No event id is named for the recovery-results report to Enterprise risk or for the fault warning; no `emits` or `consumes` entries were added.
- Whether a restore from a backup taken before disposal may bring disposed records back is not stated by pt4-059; left as open question 2 in the backup contract.
- Where P-18's disposal sits (migration here, closure in the Business Support entry) needs agreement from `bss-data-management-security`. It would change a capability's owner, so it is for the steward if they disagree.
- `pt:access/go-live-readiness-check` groups approve and decline under `pt:role/site-reliability-engineer`, while the tool design says the Delivery engineer approves the go-live (R-35, pt3-075). The generator's grouping should be checked on the next `generate_tools.py` run.
- Checks to run: `validate_catalog.py`, `generate_catalog_index.py`, `validate_tools.py`, `generate_tools.py`.
