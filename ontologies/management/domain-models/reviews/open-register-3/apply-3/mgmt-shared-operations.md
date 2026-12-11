# Apply 3: mgmt-shared-operations (Standards, Shared services management, Workplace technology & support, Procurement)

All files are under `ontologies/management/`. Everything is `status: draft`. No checks were run: this agent had no shell. The stewards should run `validate_tools.py`, `validate_catalog.py`, `generate_tools.py` and `generate_catalog_index.py`.

## Changed

**Standards: resubmission and who records the decision (tech3-046, R-22)**
- `knowledge-catalog/contracts/technical-standards-approval.md`
  - Guarantee 9 is new. A returned proposal may be put forward again, as a new version that answers each recorded reason. There is no limit on how often.
  - Guarantee 10 is new. The Standards steward records the consensus decision with the CTO's agreement, and the consensus facilitator supplies the team record.
  - Error rows: `tech.undecided.standard-proposal-resubmission-after-decline` is replaced by `tech.declined.resubmission-without-response-to-reasons`.
  - Open questions 1 and 5 are marked decided.
- The same change is made in:
  - `tools/operations/technical-standards-approval.yaml`
  - `specifications/technical-standards-approval.feature` (3 scenarios)
  - `capabilities/technical-standards-approval.md`
  - the contracts and entries for `ai-agent-standards-approval` and `backup-and-recovery-requirements-approval`.

**Service agreements (P-46, bss3-046, mgmt3-036)**
- `service-agreement-management`: the renewal term is now 12 months, renewed after the service performance review, in step with the annual budget. The change is made in the contract, the tool design, the specification and the entry.
  - The undecided renewal-term error is removed.
  - A new input, "The service performance review for the term", comes from `mgmt:capability/service-performance-review`.
- `service-standards-alignment`:
  - New operation `mgmt:operation/service-standards-alignment/check-realigned-agreement`. It is a follow-up check after `record-agreement-realignment` and the realignment never waits on it. It raises `mgmt.not-permitted.unapproved-method-made-binding-by-service-standard`.
  - New contract guarantee 9, a new error row and open question 6.
  - New scenario "A realigned agreement is checked afterwards and never held up".
  - The entry's open question 6 is marked decided.
  - The stale open_note in approve-alignment-amendment is corrected.

**Devices (P-25, P-45, mgmt3-018, -019, -038, -042, R-29)**
- `device-provisioning-and-lifecycle`:
  - New guarantee 9: the standard software bundle, by kind of device (P-25).
  - New precondition 5: a device counts as not returned only after the return period, once the return kit and reminders have gone out (P-45).
  - The wipe and recovery steps name `bss:operation/legal-hold-handling/check-legal-hold`, and a remote lock happens at once.
  - `record-device-not-returned` emits `mgmt:event/device-provisioning-and-lifecycle/device-not-returned` to Employment & separation.
  - These changes are made in the contract, the tool design, 3 new scenarios and the entry.
- `workplace-asset-register`:
  - New operation `mgmt:operation/workplace-asset-register/record-device-asset-status`. Only the device's asset status comes back, with no personal detail. It consumes a Proposed event id, `mgmt:event/offboarding/device-asset-status-decided`.
  - New guarantee 8 and a new scenario.
- New cross-domain contract: `knowledge-catalog/contracts/workplace-technology-support-to-employment-separation-device-not-returned.md`. It is two-way: the device id goes out and the asset status comes back.

**Standards to Enterprise risk (mgmt3-018, R-26)**
- New contract: `knowledge-catalog/contracts/standards-to-enterprise-risk-exception-and-shortfall-risk.md`.
- `standards-exception-and-non-conformance-handling.yaml` emits two events:
  - `.../exception-risk-reported`, from approve-exception
  - `.../exception-lapse-reviewed`, from record-exception-lapse-review.
- The contract's Links and its open question 4 are updated.

**Procurement to Disputes & claims, and vendor escalation (mgmt3-018, -033, -037, -044)**
- New contract: `knowledge-catalog/contracts/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim.md`.
- `corporate-vendor-management`: `record-vendor-escalation` needs the Management Team's consensus decision on the escalation. The Corporate buyer prepares it and the CTO takes part.
  - New guarantee 9 and the new code `mgmt.not-ready.vendor-escalation-not-decided`.
  - New event `.../contract-facts-handed-over`.
  - These changes are made in the contract, the tool design, a new scenario and the entry.
- `shared-vendor-contract-ownership.yaml` emits `.../contract-facts-handed-over` (personal_data true). Its contract's open questions 2 and 6 are updated.

**Break-glass access (R-32, mgmt3-041)**
- `break-glass-access-custody` (tool design, contract and entry):
  - Request callers are the four teams' TMLU and responsibilities roles.
  - Approve callers are the four teams' consensus facilitators.
  - The caller who records use is `bss:role/access-administrator`.

**Company software (R-16, P-25)**
- `company-software-administration` (tool design and contract): approving a software setup excludes access changes in payroll, finance and billing. The software bundle is noted in the open questions.

**Corporate purchasing (P-39, R-14, R-19)**
- New precondition 4 (P-39): spending outside the board-approved annual budget, a single commitment above 5% of the annual operating budget, or a commitment longer than 12 months goes to the board.
- New guarantee 16: who instructs financing counsel. The Investor relations officer instructs for new and existing investor relations, and the Treasurer for Capital planning. The outside party is the Outside financing counsel.
- In propose-purchase-order, `mgmt.undecided.purchase-without-confirmed-budget` is replaced by `mgmt.not-ready.capital-decision-not-recorded`.
- These changes are made in the contract, the tool design, 2 new scenarios and the entry (#659 is no longer parked).

## Graph changes needed

- mgmt3-030: stage 4 of `mgmt:journey/vendor-performance-issue` uses `mgmt:capability/corporate-vendor-management` and `mgmt:capability/shared-vendor-contract-ownership`, with the role `mgmt:role/corporate-buyer`. Keep the gap.
- mgmt3-031: add `mgmt:role/employment-and-separation-officer` to stage 6 of `mgmt:journey/workplace-leaver-recovery`.
- mgmt3-032: branches at stage 5 of `mgmt:journey/corporate-vendor-lifecycle`, both using `mgmt:capability/corporate-vendor-management`. The branch names `single-subdomain-vendor` and `wider-vendor` are a Proposal.
- mgmt3-033: add `relates_to` from `mgmt:capability/corporate-vendor-management` and from `mgmt:capability/shared-vendor-contract-ownership` to `mgmt:subdomain/disputes-claims`, with the role "receives the contract facts for a vendor claim".
- mgmt3-034: the stage 6 gap on `mgmt:journey/service-agreement-lifecycle`. P-46 now sets the term, so write it as a note, not a gap (see Collisions).
- tech3-026: `tech:capability/standards-proposal-drafting` fills the intake gap at stage 1 of `mgmt:journey/standard-retirement`.
- R-19: `mgmt:role/outside-financing-counsel` is not in the graph. It is named in the corporate-purchasing contract and entry but not added.
- R-29: add `bss:role/records-manager` and `mgmt:role/workplace-technology-administrator` to the legal-hold stage of `mgmt:journey/workplace-leaver-recovery`.
- R-32: the stage 3 gap of `mgmt:journey/break-glass-access` can close.
- New typed edges, if the steward wants them:
  - `mgmt:capability/service-standards-alignment` follows `mgmt:capability/service-agreement-management` for a realignment (mgmt3-036).
  - device-provisioning-and-lifecycle triggers offboarding (device not returned).
- mgmt3-035: no decision on an edge (option A: no edge; option B: an edge). Left as it is.

## Error codes needed

- **Retire:**
  - `mgmt.undecided.device-not-returned` (settled by P-45 and mgmt3-042). It is still cited in `domain-models/competency-questions.md`.
  - `mgmt.undecided.service-agreement-renewal-term` (settled by P-46).
- **Narrow:** `mgmt.undecided.purchase-without-confirmed-budget` to vendor sourcing only. It is still cited in `contracts/vendor-sourcing-and-selection.md`, `tools/operations/vendor-sourcing-and-selection.yaml` and the competency questions.
- **Add:**
  - `mgmt.not-ready.device-return-period-not-passed`: the return period has not passed since the return kit and reminders went out, so the device is not yet "not returned".
  - `mgmt.not-permitted.asset-status-carries-personal-detail`: what came back from Employment & separation carries more than the asset status.
  - `mgmt.not-ready.vendor-escalation-not-decided`: the Management Team has not decided the escalation with the vendor.
- **Widen "raised by":**
  - `mgmt.not-permitted.unapproved-method-made-binding-by-service-standard`: add service-standards-alignment (`check-realigned-agreement`).
  - `mgmt.not-ready.legal-hold-check-not-cleared`: add device provisioning, if it is not listed already.
- **For the Technical steward:** add `tech.declined.resubmission-without-response-to-reasons`, which Management files now cite. Retire `tech.undecided.standard-proposal-resubmission-after-decline` once the Technical files no longer cite it.

## Context-map links implied

- Workplace technology & support ⇄ Employment & separation (Management, both inside the team): make the row two-way, "Device not returned; the device's asset status back".
- Standards → Enterprise risk (Management): "Exception and shortfall risk" (mgmt3-018, R-26).
- Procurement → Disputes & claims (Management): "Contract facts for a vendor claim" (mgmt3-033).
- mgmt3-041: one row from each team's Responsibilities & TMLUs to Workplace technology & support, two-way, "Break-glass request and approval; custody record back". Product Team, Business Support and Technical Team each need it in both teams' maps.
- tech3-032: widen the Technical Team → Standards row to two-way intake (Management context map, the Standards intake row).
- mgmt3-040: the CI/CD practices & pipeline tooling row, two-way, "what gives way back". This needs checking with `tech-delivery-practices-tooling`. I did not edit `mandatory-cross-team-change-coordination.yaml`.

## Other domains' files

- **mgmt-risk-compliance:**
  - `tools/operations/enterprise-risk-register.yaml` record-risk-report should consume `mgmt:event/standards-exception-and-non-conformance-handling/exception-risk-reported` and `.../exception-lapse-reviewed`.
  - `tools/operations/lawsuit-and-claim-intake.yaml` propose-claim-record should consume `mgmt:event/corporate-vendor-management/contract-facts-handed-over` and `mgmt:event/shared-vendor-contract-ownership/contract-facts-handed-over`.
- **mgmt-human-resources:**
  - `tools/operations/offboarding.yaml` record-device-not-returned-decision should consume `mgmt:event/device-provisioning-and-lifecycle/device-not-returned`.
  - It should emit the asset status, with the Proposed id `mgmt:event/offboarding/device-asset-status-decided`.
  - Update the Q-074 text in `contracts/offboarding.md`, `offboarding.yaml` and the offboarding entry.
- **mgmt-strategy-governance:** in the `product-cover-arrangement` contract and tool design, replace the break-glass code with `mgmt.not-ready.emergency-access-not-authorised` (mgmt3-045).
- **bss-service-management:** `service-level-definition.yaml` propose-service-level should consume `service-agreement-made` (bss3-046), if it does not already.
- **Management steward:**
  - The glossary entry "Returned proposal" still says not decided.
  - The competency questions that cite the retired codes need a retest (mgmt3-021, not done).
- **Technical agents:** the Technical files that cite the old resubmission code.

## Collisions with points to confirm

- **R-16 and mgmt-081 (company software):** access changes in payroll, finance and billing are excluded from software setup. Check that this matches mgmt-081.
- **R-32:** the Access administrator (Business Support) records break-glass use, but the capability and its accountable role sit in Workplace technology & support.
- **mgmt3-037:** the CTO's part in vendor escalation needs `durion-cto`'s consent, which is still pending.
- **mgmt3-063:** the CTO's agreement is still pending.
- **E-0 to E-3 against service-agreement-management guarantee 9:** the guarantee still says a disagreement escalates to "Governance" and does not decide. Under E-2 the Management Team decides and binds, but Management is itself a party to the agreement. I left the guarantee unchanged.
- **mgmt3-034 and P-46:** the stage 6 gap is now answered by the 12-month term.

## Open points

- bss3-054 value 3 ("used across teams"): it names no file or capability of mine.
- P-30 (a cap on an unattended first fee) belongs to Finance's billing files, not mine.
- Whether the team limit for outside buying (P-31) binds the corporation's own purchases.
- Whether the Corporate buyer's approval of an order remains beside the capital decision.
- How long a device may stay "still pending", and what follows a missed service performance review. No decision gives a figure.
- Whether a realignment reaches `check-realigned-agreement` as an event or the check is started by hand.
- Which Business Support, Technical and Product Team contracts carry the mgmt3-041 rows.
- R2-4.3 and R-4.4 / A4 (guide 8 revisions to Standards): no file of mine changes.
- mgmt3-023: the TODO descriptions in `permissions.yaml` and `access-capabilities.yaml`. These are generated files; left for the steward.
- Not run: the tool and catalog checks, and regeneration for the new operations `record-device-asset-status` and `check-realigned-agreement`, their permissions and the new events.
