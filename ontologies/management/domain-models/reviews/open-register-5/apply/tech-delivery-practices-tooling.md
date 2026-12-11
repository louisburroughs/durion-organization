---
id: mgmt:review/open-register-5-apply/tech-delivery-practices-tooling
status: draft
owner: Technical Team, Delivery Practices & Tooling
---

# Fifth open register, apply step 1: tech-delivery-practices-tooling

Items: tech5-031, tech5-047, tech5-053, tech5-061, tech5-062, tech5-063, tech5-064 (with X20), tech5-068 (The Board, P-22), mgmt5-026. W rows: tech5-012, tech5-013, tech5-015, tech5-016, tech5-024, tech5-025, tech5-084 (two-boards sweep), pt5-004, pt5-027. Paths are under `ontologies/technical/` unless stated otherwise.

## Changed

- **tech5-062** (load and usage metrics tooling is offered in Monitoring tooling provision):
  - `knowledge-catalog/capabilities/capacity-planning-practice.md`: a new settled bullet; the bullet removed from "Not settled"; open question 3 closed.
  - `knowledge-catalog/contracts/capacity-planning-practice.md`: the input "Load and usage metrics tooling" is needed when a practice needs it, as a released version in Monitoring tooling provision; the `capacity-usage-metrics-tooling-split` error row removed; open question 2 closed.
  - `tools/operations/capacity-planning-practice.yaml`: the input is `required: conditional` with a new note; the code is gone from `errors`; `open_note` and the open question reworded.
  - `knowledge-catalog/capabilities/monitoring-tooling-provision.md` and `contracts/monitoring-tooling-provision.md` (guarantee 11): one sentence each saying the load and usage metrics tooling is included.
- **tech5-063** (code for an acceptance attempted without the Reliability practice engineer's input):
  - `knowledge-catalog/contracts/release-and-roll-back-practice.md`: a new error row `tech.not-ready.release-practice-reliability-input-not-given`; open question 1 now cites the code.
  - `tools/operations/release-and-roll-back-practice.yaml`: `publish-release-practice` lists the code and is `open: false` with an empty `open_note`. The old note is kept as a comment.
  - The existing scenario "The Reliability practice engineer's judgement is a required input before acceptance" already covers the code's case, so no scenario was added.
- **tech5-064 and X20** (a security-relevant finding from API documentation & contract tooling goes to Security operations & incident response):
  - New cross-domain contract `knowledge-catalog/contracts/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding.md`, modelled on the tech4-052 contract.
  - `contracts/contract-compatibility-checking.md` and `contracts/openapi-specification-generation.md`, in each: a new output row, a new guarantee 8 (P-14 tests; the warning to adopters is not held back for the referral), the new contract in Links, and a closed open question.
  - Each matching `.feature` gets a new scenario, "A security-relevant fault is referred once to Vulnerability tracking".
  - Both tool designs: an output to `bss:subdomain/security-operations-incident-response` on `issue-fault-warning` (`guarantees: [7, 8]`), and a new event, `tech:event/contract-compatibility-checking/security-relevant-finding-referred` and `tech:event/openapi-specification-generation/security-relevant-finding-referred`, each `emits`, operation `issue-fault-warning`. The open-question line in `contract-compatibility-checking.yaml` that said "no event is emitted" is reworded.
- **tech5-068, The Board P-22** (the method and the tooling do not wait for the vendor choice):
  - `capabilities/mandatory-change-tooling.md`: a draft settled bullet.
  - `contracts/mandatory-change-tooling.md`: a new guarantee 11; the vendor-integration input row now says only the parts that depend on the vendor wait.
  - `specifications/mandatory-change-tooling.feature`: a new scenario, "The tooling does not wait for the vendor choice".
  - `tools/operations/mandatory-change-tooling.yaml`: the input note on `propose-change-tooling`; guarantee 11 added to `propose-change-tooling` and `issue-late-tooling-notice`.
  - No figure is set: no source gives a minimum time between vendor selection and the fixed date.
- **mgmt5-026** (the tools go directly to the Product Teams; Shared services management does not pass them on):
  - `capabilities/mandatory-change-tooling.md`: a new bullet, and open question 5 confirmed.
  - `contracts/mandatory-change-tooling.md`: guarantee 3.
  - `contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md`: `carries` widened with "the tooling for a mandatory change, as help to meet it", and a note under "Context-map link realized".
  - `contracts/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change.md`: open question 3 confirmed (this row carries the tooling for tracking only).
- **tech5-047** (Project management to CI/CD practices & pipeline tooling, "method or tooling for a mandatory change cannot be ready in time"):
  - `capabilities/mandatory-change-tooling.md`: a new bullet.
  - `contracts/mandatory-change-tooling.md`: a new input row from `tech:capability/team-work-planning`.
  - `mandatory-change-tooling.yaml`: a conditional input on `issue-late-tooling-notice` from `tech:subdomain/project-management`.
- **tech5-031**, receiving side only: the input "Check definitions for the approved requirements" in `contracts/backup-and-recovery-practice.md` and the input note in `tools/operations/backup-and-recovery-practice.yaml` now name the new contract `tech:catalog/contract/technical-standards-to-reliability-observability-practices-backup-and-recovery-check-definitions`, which `tech-architecture-standards` drafts as sender.
- **tech5-012 and tech5-013**: retest lines added in `domain-models/competency-questions.md` for 11 questions:
  - `tech-mandatory-change-01`, `-02` and `-03`: still partly.
  - `tech-incident-01`: still partly.
  - `tech-catalog-first-04`: still partly.
  - `tech-production-release-01`: now **yes**.
  - `tech-backup-recovery-01`: still partly.
  - `tech-capacity-practice-01`: still partly.
  - `tech-production-environment-01` and `-03` (cite the retired `observability-tooling-split`): still partly.
  - `tech-vendor-reselection-04` (cites the retired `mandatory-change-tooling-route`): still partly.
  - The "Answered today" fields are not changed; each result is in its "Retested" line.

## Graph changes needed (exact ids)

1. tech5-025: reword the description of `tech:capability/observability-pattern-adoption` to: "Turn the observability patterns in the reference architectures into practices teams can use, pointing to a released version of the tooling in Monitoring tooling provision." (tech4-061).
2. tech5-064: add the node `tech:contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding` (type Document; label "API documentation & contract tooling to Security operations & incident response, security-relevant finding: cross-domain contract"; props status draft, kind contract, contract_kind cross-domain; sources the catalog id). Add the edge `tech:subdomain/api-documentation-contract-tooling` `documented_by` that node, as was done for the tech4-052 contract.
3. tech5-031: the matching node and `documented_by` edge for `tech-architecture-standards`'s new contract are that agent's or the steward's, not this domain's.

## Error codes needed (retire, add with meaning, widen)

- **Add** `tech.not-ready.release-practice-reliability-input-not-given`: "A drafted release and roll-back practice is to be accepted and the Reliability practice engineer has not given the deployment-risk judgement and roll-back criteria (fourth open register, R-09). It is not accepted and no team is offered it." Raised by `tech:catalog/contract/release-and-roll-back-practice`; cited by `tech:operation/release-and-roll-back-practice/publish-release-practice`. Recovery: ask the Reliability practice engineer for the judgement and criteria, then try again. Fifth open register, tech5-063.
- **Retire** `tech.undecided.capacity-usage-metrics-tooling-split`, with no replacement (tech5-062). No contract table and no tool design `errors` list cites it now. Only prose that says "no longer raised" is left.
- **Retire** `tech.undecided.pipeline-automation-failure-effect-not-defined`, replaced by `tech.declined.outside-pipeline-automation` (tech5-061). No file of this domain cites it. `tech-ai-agent-engineering` changes the citing files.
- **Widen** `tech.declined.vulnerability-handling-sits-in-security-operations`: add the new tech5-064 contract to its raising contracts.

## Context-map links implied (both subdomains, both teams, label)

1. tech5-064: Technical Team API documentation & contract tooling to Business Support Team Security operations & incident response. Label: "A security-relevant fault in, or finding about, the contract compatibility check or the OpenAPI generation tooling, once, to Security operations & incident response for vulnerability tracking (Experimentation & Innovation 5; fifth open register, tech5-064)". Out to the team. Mirror it in the Business Support map, into Business Support.
2. mgmt5-026: widen the Technical map's Product Teams row "CI/CD practices & pipeline tooling | pipeline tooling, CI checks and release practice (Q-126); ..." with "; the tooling for a mandatory change, as help to meet it". Mirror it in the Product Team map's DevOps row.
3. tech5-047: inside the Technical Team, Project management to CI/CD practices & pipeline tooling, "method or tooling for a mandatory change cannot be ready in time". The second row, to Technology portability & migration methods, is `tech-experimentation-innovation`'s side.
4. tech5-053: no new row (consent). The existing row "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling" covers it.

## Other domains' files (exact file and change)

1. `ontologies/business-support/tools/operations/vulnerability-tracking.yaml`, operation `record-advisory` (`bss-data-management-security`): add two `consumes` entries.
   - The events are `tech:event/contract-compatibility-checking/security-relevant-finding-referred` and `tech:event/openapi-specification-generation/security-relevant-finding-referred`.
   - The contract for both is `tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding`.
   - The counterpart is `tech:subdomain/api-documentation-contract-tooling`.
2. `ontologies/management/knowledge-catalog/contracts/mandatory-cross-team-change-coordination.md` (`mgmt-shared-operations`): close open question 4 with the mgmt5-026 route. The tools go directly from the Technical Team to the Product Teams on the widened "pipeline tooling, CI checks and release practice" row. Shared services management keeps the declared change, the late-tooling notice and readiness tracking.
3. `ontologies/technical/knowledge-catalog/contracts/technical-standards-to-reliability-observability-practices-backup-and-recovery-check-definitions.md` (`tech-architecture-standards`, tech5-031): the receiver is `tech:capability/backup-and-recovery-practice`, whose input row now cites the contract id. Use that id exactly.
4. `ontologies/_templates/tool-operations.yaml` and `scripts/validate_tools.py` (tech5-015; main session or steward). The template comment is already there (tech4-054). Proposed wording for the check rule: "For an `events` entry with `direction: emits`, the `operation` must be an operation of the same file; who emits an event is read from the file that lists it, never from the id prefix (mgmt3-050), so an id with another team's prefix is not an error".
5. `scripts/generate_tools.py` (tech5-016; main session; generator owned by `tech-ai-agent-engineering`): a new access-capability bundle must not reuse the id of a bundle that already has a description, and described text must never be dropped. This domain has no file in it.

## W rows done and not done

- tech5-012: **done** for the eight Delivery lines (now `tech-mandatory-change-01` to `03`, `tech-incident-01`, `tech-catalog-first-04`, `tech-production-release-01`, `tech-backup-recovery-01`, `tech-capacity-practice-01`; the line numbers have moved).
- tech5-013: **done** for this domain's retired codes.
  - Retested: `observability-tooling-split` (`tech-production-environment-01`, `-03`), `mandatory-change-tooling-route` (`tech-vendor-reselection-04`) and `release-practice-checks-before-acceptance` (`tech-production-release-01`).
  - Of the other retired codes, `catalog-refresh-stale-input-handling-not-defined` is cited by no question.
  - Not done here, belonging to other domains: `generator-fault-security-referral`, `ambiguity-detection-check-not-defined` and `method-tooling-selection-not-defined` (AI & Agent Engineering, Knowledge Engineering), and the Talent and Team Management codes (lines 106, 279, 281, 540, 671).
- tech5-015: **not done** (outside the domain's files); wording given above.
- tech5-016: **not done** (script); described above.
- tech5-024: **done** for this domain. Every guarantee added here has a scenario (release error row: existing scenario; `mandatory-change-tooling` guarantee 11; guarantee 8 of both API tooling contracts). **Still without one:** the earlier guarantee 10 of `contracts/mandatory-change-tooling.md` ("no scenario states it").
- tech5-025: **not done** in the file. The graph is not this domain's to edit; the wording is under Graph changes needed 1.
- tech5-084 (two-boards sweep): **done, nothing to change**. A grep over this domain's 81 catalog, specification and tool-design files found "The Board" only in decision citations ("(The Board, R-09 ...)", "The Board's answer C-16"). None describes a step of a human team "to The Board".
- pt5-004: **nothing to do**. This domain's files cite the Product Team codes only in "no longer cited" prose.
- pt5-027: **nothing for this domain's files**. `pt-product-development` writes the contract, and the receiver is Reusable frameworks & components (Architecture & Standards).
- tech5-002, tech5-006: settled earlier; nothing to do.

## Open points

1. tech5-061 is applied by `tech-ai-agent-engineering`: `pipeline-automation` is its capability, under Automation & agent tooling. Its retest of `tech-evaltool-04` is already in `competency-questions.md`. No file of this domain cited the code.
2. `issue-fault-warning` on both API tools has no approval step (deterministic; the steward's own call), so the new referral has none either, as in the tech4-052 pattern. No source names a role that confirms security relevance. Draft.
3. P-22 sets no minimum time between vendor selection and the fixed date. No source gives one; it is for The Board to set if wanted.
4. The new contract's open question 2: whether any law or customer contract requires notice of such a fault is not in the research library (US federal and Canadian federal law not checked).
5. `tech-production-release-01` is now answered **yes**, but its "Answered today" field still reads "partly". The field was left as it is, following the retest convention the other agents use.

## Stage 2

Rows applied:
- pt5-030, fault-warning half (`apply/pt-product-development.md`) (applied). `tools/operations/contract-compatibility-checking.yaml`: a new `emits` event `tech:event/contract-compatibility-checking/fault-warning-issued` (a Proposal until `pt-product-development` agrees), operation `issue-fault-warning`, counterpart `pt:subdomain/devops`. It travels under `tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks`, the row the output already named (tech4-056). The open question saying only one event is emitted is reworded. That contract's Exposed table gets a matching row. `pt-product-development` now adds the `consumes` on `delivery-pipeline-operation.yaml`.
- tech5-031, backup-and-recovery practice (`apply/tech-architecture-standards.md`) (applied). The input row already cited the contract in Stage 1. In Stage 2 the contract is also added to Links in `knowledge-catalog/contracts/backup-and-recovery-practice.md`.
- tech5-064, the finding row (`apply/bss-data-management-security.md`) (applied in Stage 1). The events and the contract are named in "Other domains' files" 1. `bss-data-management-security` adds the `consumes`.

Rows not applied:
- pt5-027, the link in `tech:catalog/contract/recommendation-and-adoption-register` (not applied: the register belongs to Reusable frameworks & components, `tech-architecture-standards`, not to this domain. The pt contract `product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions` exists; the "No cross-domain contract is written" text is in the capability entry line 112 and in the yaml `open_note`).
- mgmt5-026, widening the context-map row (not applied: context-map tables are the cartographer's).
- tech5-013, the flags left by `tech-talent-development` (not applied: lines 1511 and 3014–3015 cite Talent and sandbox codes, which are not this domain's. The codes at lines 1809–1810 belong to this domain, but no retired code is cited there: `api-tooling-sandbox-not-available` is still live).

Still needed:
- The other fault-warning operations whose output goes to DevOps have no event id yet: `openapi-specification-generation`, `pipeline-tooling-provision`, `mandatory-change-tooling` and `monitoring-tooling-provision`, all `issue-fault-warning`. No row names them. If The Board wants one event per tool, the same pattern applies (open point).
- Steward or graph: nothing new from Stage 2.
