---
id: mgmt:review/open-register-5/apply/pt-product-development
status: draft
owner: pt-product-development
---

# Fifth open register apply, step 1: `pt-product-development`

Product Development (Product design & UX, Product engineering, DevOps, SRE). Own files only. No scripts run (the main session runs the generators and checks).

## Changed

| Item | Files (under `ontologies/product-team/`) | Change |
| --- | --- | --- |
| pt5-047 | `knowledge-catalog/capabilities/recovery-exercising.md` | Removed "which uses no capability of this team" (Roles); added stage 8 to "Used by"; closed the stage 8 part of open question 2; source added |
| pt5-030 (recovery results) | New `knowledge-catalog/contracts/sre-to-enterprise-risk-recovery-results.md` (cross-domain, draft); `tools/operations/recovery-exercising.yaml`; `knowledge-catalog/contracts/recovery-exercising.md` | Event `pt:event/recovery-exercising/recovery-results-reported` (Proposal) emitted by `approve-recovery-result`, under the new contract on the row SRE to Enterprise risk (mgmt4-056 row 3). Contract Links and open question 1 updated |
| pt5-062 | `knowledge-catalog/contracts/backup-and-restore-operation.md`; `specifications/backup-and-restore-operation.feature`; `tools/operations/backup-and-restore-operation.yaml` | Guarantee 9: records disposed of after a backup was taken are disposed of again before a restore is recorded as taken effect. New scenario "A restore does not bring back records disposed of after the backup was taken". Open question 2's "Not stated" sentence closed. `approve-restore` cites guarantee 9 |
| pt5-059, bss5-041, X16, R-06, P-14 | `tools/operations/sandbox-environment-provisioning.yaml`; `knowledge-catalog/contracts/sandbox-environment-provisioning.md`; `specifications/sandbox-environment-provisioning.feature`; `knowledge-catalog/capabilities/sandbox-environment-provisioning.md` | New operation `pt:operation/sandbox-environment-provisioning/hand-over-product-material` (Proposal name; verb hand-over; deterministic, no approval block; callers Site reliability engineer and Product engineer, `with_person`). One operation masks (P-14 method version, inside the team's environment), states the masking (bss5-041 statement plus masking record id) and hands over; nothing unmasked leaves. Contract: four inputs, two outputs, precondition 4 (P-21 conditions, approved method version), guarantee 8 (Site reliability engineer accountable and masks, R-06; Product engineer contributes), two error rows, open question 7. One scenario |
| pt5-061 (X17) | `tools/operations/usability-testing.yaml`; `knowledge-catalog/contracts/usability-testing.md`; `specifications/usability-testing.feature`; `knowledge-catalog/capabilities/usability-testing.md` | New operation `pt:operation/usability-testing/dispose-research-material`: scope "session material, including customer discovery material kept in the product research repository", a legal-hold check before each disposal, a content-free disposal record, P-53's method. Contract precondition 3, guarantee 7, two error rows. One scenario |
| pt5-058 | Same four usability files | New operation `pt:operation/usability-testing/record-new-use-consent` (Proposal name), references the Consensus facilitator's record (P-42). Contract guarantee 8, input, output, error row (existing code). One scenario |
| pt5-064 (X4) | `knowledge-catalog/contracts/usability-testing.md` guarantee 6, Rules enforced, input row; capability entry; tool design note | Guarantee 6 now cites `bss:catalog/capability/retention-schedule-management`, "Research records", and states no period of its own. Open questions no longer say no operation disposes of session material |
| pt5-027 (tech5-033 contract 2) | New `knowledge-catalog/contracts/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions.md` (cross-domain, draft); `knowledge-catalog/contracts/shipped-component-inventory.md` Links; `tools/operations/shipped-component-inventory.yaml` open note | The shipped-component record, read for adoption, and adoptions recorded by the Product engineer in the register. No event (read, not reported) |
| pt5-018 | `tools/permissions.yaml` (9 entries); `tools/access-capabilities.yaml` (5 entries) | TODO descriptions written and `described: true` for this domain: architecture-and-framework-selection, customer-environment-and-data-migration, imposed-change-assessment, plan-service-level-confirmation, production-ai-agent-oversight |
| pt5-015 | `domain-models/competency-questions.md` | Retest notes added: `pt-prodenv-05` (still partly), `pt-designsystem-04` (now yes from the contract), `pt-envsetup-02` (still partly), `pt-envsetup-03` (now partly). Grades in "Answered today" left for the steward |
| pt5-091 | All entries, specifications, contracts and tool designs of this domain's 33 capabilities | Grep for "The Board", "the Board", "to the board": every hit is a decision citation (who decided). No human-team step names The Board. No change |

## Graph changes needed

- Add edge `pt:journey/backup-and-recovery-assurance` `uses` `pt:capability/recovery-exercising`, `stage: 8` (pt5-047).
- `documented_by` edges for the two new cross-domain contracts, if the steward keeps them for cross-domain contracts: `pt:catalog/contract/sre-to-enterprise-risk-recovery-results` (nodes `pt:subdomain/sre`, `mgmt:subdomain/enterprise-risk`), `pt:catalog/contract/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions` (nodes `pt:subdomain/product-engineering`, `tech:subdomain/reusable-frameworks-components`).
- pt5-049: none (option B, no edge).
- No new role: R-06's masking role is `pt:role/site-reliability-engineer` (already in the graph).

## Error codes needed

Add (Product Team `errors.md`):

| Code | Meaning | Contract |
| --- | --- | --- |
| `pt.not-ready.product-material-not-masked` | Product material is to be handed over and its personal data is not masked by an approved version of the masking method (P-14). Nothing is handed over. | `sandbox-environment-provisioning` |
| `pt.declined.product-material-outside-sandbox-copy-conditions` | Product material is a database copy, backup or log from a running environment, still holds a secret, key or production address, or lacks the owning team's agreement (P-21). Nothing is handed over. | `sandbox-environment-provisioning` |
| `pt.not-ready.research-material-retention-period-not-passed` | Session material is to be disposed of before its period in the schedule entry "Research records" ends. It is kept. | `usability-testing` |
| `pt.declined.research-material-under-legal-hold` | Session material is to be disposed of and a legal hold covers it. It is kept. | `usability-testing` |

Widen: `pt.not-permitted.research-use-beyond-safeguards`: add `pt:catalog/contract/usability-testing` to its contracts (pt5-058).

Retire: none from this domain. `pt.undecided.failed-migration-or-unaccepted-setup` (pt5-021) is still named in prose only in `customer-environment-and-data-migration.md` (guarantee 8, open question 5) and its specification comment, not in a table; the steward may retire it once `pt-customer-experience` changes its row.

## Context-map links implied

- SRE (Product Team) to Tools-development sandboxes (Technical Team): "Masked product material for a sandbox, with its masking statement (C-05, P-21; fifth open register, pt5-059, bss5-041)". Out to the Technical Team / Into the Technical Team.
- SRE (Product Team) to Ontology engineering methods (Technical Team): "Masked product material for reverse engineering, with its masking statement; tooling reads inside the team's environment (C-05, P-69; pt5-059)". Out / Into. `pt-product-ontology` notes the drafts come back to Knowledge acquisition & practitioner research (row 403), not to SRE.
- Both rest on pt5-059 and bss5-041, which name the Product Team side; neither names the Technical receiving subdomain. I used the subdomains of `tech:capability/sandbox-provisioning` and `tech:capability/reverse-engineer-existing-product` from the Technical graph. The cartographer should confirm.

## Other domains' files

| Owner | File | Change |
| --- | --- | --- |
| `mgmt-risk-compliance` | `ontologies/management/tools/operations/corporate-continuity-planning.yaml` (and `continuity-plan-exercising.yaml` if it takes the same input) | Add `consumes` `pt:event/recovery-exercising/recovery-results-reported`, cross-domain contract `pt:catalog/contract/sre-to-enterprise-risk-recovery-results`, counterpart `pt:subdomain/sre`, on the input "A Product Team's recovery results". Agree or rename the Proposal ids (pt5-030) |
| `tech-delivery-practices-tooling` | `ontologies/technical/tools/operations/contract-compatibility-checking.yaml` (`issue-fault-warning`) | Name the fault-warning event id (Technical prefix; for example `tech:event/contract-compatibility-checking/fault-warning-issued`, a Proposal) and the cross-domain contract it travels under. Then this domain adds the `consumes` on `delivery-pipeline-operation.yaml` (pt5-030, second half) |
| `tech-knowledge-engineering` | `ontologies/technical/tools/operations/reverse-engineer-existing-product.yaml` and its contract | Input "Masked product material, with its masking statement" from `pt:subdomain/sre`, sent by `pt:operation/sandbox-environment-provisioning/hand-over-product-material`. `tech.not-ready.product-artifacts-not-masked` stays |
| Technical owner of `sandbox-provisioning` | `ontologies/technical/tools/operations/sandbox-provisioning.yaml` and its contract | The same input from `pt:subdomain/sre`. `tech.declined.data-not-allowed-in-sandbox` stays |
| `tech-delivery-practices-tooling`, `tech-architecture-standards` | `tech:catalog/contract/recommendation-and-adoption-register` | Link the new cross-domain contract `product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions` in place of "No cross-domain contract is written" for the Product Team adoption row |
| `pt-customer-experience` | `customer-discovery-research.yaml` | Its own `record-new-use-consent` (pt5-058), not done here |

## W rows done and not done

- Done: pt5-015 (this domain's four questions), pt5-018 (this domain's TODOs), pt5-027, pt5-030 (recovery results half), pt5-091 (no change needed).
- Not done:
  - pt5-030, fault-warning half. The id is the Technical Team's to name (template: the emitting team's prefix). See Other domains' files.
  - pt5-034. `pt:access/go-live-readiness-check` is generated with `basis: owned_by`, so it groups every permission under the capability's owner (Site reliability engineer). The tool design is right: the Delivery engineer approves and declines (R-35, pt3-075). The fix is the generator's grouping (a separate access capability for the approver) or the capability's owner; both are the main session's. Also, `access-capabilities.yaml` holds two entries with id `pt:access/production-ai-agent-oversight` (lines about 3279 and 3288), a generator issue to check.
  - pt5-017. The generator runs are the main session's. After `generate_tools.py`, the three new permissions (`hand-over-product-material`, `record-new-use-consent`, `dispose-research-material`) will need descriptions: this domain writes them in stage 2.
  - pt5-021. `pt-customer-experience` changes its row first; this domain's files cite the code only in prose.
  - pt5-015, other questions. `pt-designsystem-01` (asked of Customer experience design) and `pt-catalogfirst-03` (help content timing) are not this domain's. The emergency referral questions belong to `pt-management`.

## Open points

- pt5-059: the operation name and the two Technical receiving routes are Proposals; the masked output's `personal_data: false` rests on P-14's method and waits for Privacy & data protection.
- P-14: no approved masking method version exists yet, so `hand-over-product-material` cannot complete until the Privacy officer approves one.
- pt5-058: `record-new-use-consent` is a Proposal name; P-42 is draft and needs evidence (pt5-083).
- pt5-030: the recovery-results event and contract ids are Proposals until `mgmt-risk-compliance` agrees.
- The tool check will report errors for the four new codes until the steward adds them in step 2.
- No figure added. No personal data recorded.

## Stage 2

Paths under `ontologies/product-team/`. No commit, push or branch switch.

### Rows applied

- (applied) `mgmt-risk-compliance` row, pt5-030: `knowledge-catalog/contracts/sre-to-enterprise-risk-recovery-results.md` loses the Proposal mark (intro, Links) and open question 1 is closed: the receiving side agrees and `mgmt:operation/corporate-continuity-planning/propose-continuity-plan` consumes the event (checked in `corporate-continuity-planning.yaml`). Same wording carried into `tools/operations/recovery-exercising.yaml` (event comment; its open question removed) and `knowledge-catalog/contracts/recovery-exercising.md` (Links, open question 1).
- (applied) `bss-data-management-security` row, P-14: `hand-over-product-material` in `tools/operations/sandbox-environment-provisioning.yaml` cites privacy requirements point 15 (`bss:catalog/policy/privacy-requirements-published-once-for-every-team`) on the method input, and its hand-over record now carries the masking method version used; the contract's hand-over record row says the same.
- (applied, already done in step 1) `bss-data-management-security` rows pt5-061 (`dispose-research-material`: legal-hold check before each disposal, content-free disposal record) and pt5-062 (backup and restore guarantee 9 and its scenario). Checked; no change.
- (applied) Steward's retired-code prose: `knowledge-catalog/capabilities/usability-testing.md` open question 5 now names `pt.not-permitted.discovery-research-outside-safeguards`, replacing the retired `pt.undecided.research-with-non-customers` (pt5-057).
- (applied) pt5-017, this domain's part: descriptions written and `described: true` in `tools/permissions.yaml` for `hand-over-product-material`, `usability-testing/record-new-use-consent`, `usability-testing/dispose-research-material`.
- Steward's proposed "What the caller does next" and "Retry" for the four new codes in `errors.md`: read; they follow the meanings given. No objection.

### Rows not applied

- (not applied: the id is not named) pt5-030, fault-warning half. `tech-delivery-practices-tooling` named no fault-warning event id or contract for `issue-fault-warning` (its note covers only the security-finding referral, tech5-064), so no `consumes` was added on `delivery-pipeline-operation.yaml`.
- (not applied: no exact change named) `tech-ai-agent-engineering` open point 2 (tech5-061): whether `delivery-pipeline-operation` needs a line that a failed automation step is a result reported to the team, and that the team sets whether it stops its own pipeline or release. FINAL-SET tech5-061 states the rule; neither file nor wording is named, and the contract has no such line today. Left open for this domain to propose with the Product Team steward.
- (not applied: files not this domain's) `pt.undecided.failed-migration-or-unaccepted-setup` prose in `customer-environment-and-data-migration.md` and its specification: `pt-customer-experience`'s files.

### Still needed

- Steward (Product Team) / graph: nothing new. `documented_by` for the two cross-domain contracts stays the steward's call.
- `tech-delivery-practices-tooling`: name the fault-warning event and its cross-domain contract; then this domain adds the `consumes`.
- Main session: pt5-034 (`pt:access/go-live-readiness-check` grouping) and the duplicate `pt:access/production-ai-agent-oversight` remain generator issues.
- Validators: `validate_catalog.py` 0 errors. `validate_tools.py` 2 errors, neither in this domain's files (Business Support `quote-comparison.yaml` approval; Management `break-glass-access-custody.yaml` verb `reassign`). Run started before the permission descriptions were written; those touch only `description`.
