---
status: draft
agent: knowledge-steward (Technical)
---

# Stage 2: Technical knowledge steward

Source line for entries changed: `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)`. No generator was run. No W row of `register-technical.md` has the owner "none named (technical steward)"; the W rows are covered through the notes' rows below.

| Notes file | Item | Section | Row (short) | Applied / already done / not applied: reason |
| --- | --- | --- | --- | --- |
| tech-ai-agent-engineering, tech-knowledge-engineering | tech-040 | Graph | node `tech:capability/ambiguity-criteria-writing`, `part_of` Ontology engineering methods, `owned_by` Ontology methodologist, `relates_to` from Agent methods engineer | Applied. Sources carry the FINAL-SET line. |
| tech-ai-agent-engineering, tech-knowledge-engineering | tech-040 | Graph | `ambiguity-detection` `requires` the new capability | Applied. |
| tech-ai-agent-engineering | tech-040 | Graph | new capability `requires` `domain-modeling-and-context-mapping-method` | Not applied: the notes mark it "drop if the steward prefers" and the contract's related-capabilities table does not carry it. |
| tech-ai-agent-engineering, tech-knowledge-engineering | tech-040 | Graph | specification and contract Document nodes with `documented_by` | Applied with ids `tech:specification/...` and `tech:contract/...` (the form the graph uses; the KE row's `tech:spec/` is not a graph form). Two `governed_by` edges added (`pt:policy/domain-agents-propose-stewards-decide`, `tech:policy/product-teams-stay-accountable-for-their-ontologies`) because the contract enforces them. |
| tech-ai-agent-engineering, tech-knowledge-engineering | tech-040 | Graph | `tech:journey/domain-agent-method-release` stage 2 uses the new capability | Applied. |
| tech-ai-agent-engineering | tech-041, tech-071 (4) | Graph | new stage after stage 4 "Missed-ambiguity test of the ambiguity-detection method" (uses `ambiguity-detection`); stage 5 gap reworded; later stages and `uses` stage numbers shifted by one | Applied. "The approval of a version waits on it" is not drawn as an edge (no exact edge named). |
| tech-ai-agent-engineering | tech-071 (1) | Graph | `off-boarding-automation-release`: two stages after stage 4, "Documentation and adoption support" before the fitting stage, with the named `uses` edges | Applied (stages 5, 6, 8; old 5 and 6 are now 7 and 9; the release stage still uses `adoption-documentation`). Stage roles left empty: the roles are an R row ("Proposal wording", none named). |
| tech-ai-agent-engineering | tech-071 (2) | Graph | `generator-fault-correction` stage 2 gap | Applied. |
| tech-ai-agent-engineering | tech-071 (3) | Graph | `agent-evaluation-tooling-release` stage 1 renamed, `uses` `agent-requirements-drafting` removed | Applied. |
| tech-ai-agent-engineering | tech-039 | Graph | `agent-incident-learning` stage 4 renamed | Applied (`hands_to` unchanged). |
| tech-ai-agent-engineering, tech-delivery-practices-tooling | tech-034 (W) | Graph | `agent-incident-learning` stage 2: remove the gap and the `uses` of `pt:capability/innovation-sharing`; use `incident-practice-guidance` | Edge to `innovation-sharing` removed; the `incident-practice-guidance` use already existed (id checked). The stage 2 gap is not changed: the two notes conflict (AAE keeps a gap for the move to Automation & agent tooling; DPT removes the gap), and no exact new wording is named. |
| tech-delivery-practices-tooling | tech-034 (W) | Graph | `delivery-tooling-fault-response`: stage 1 gap reworded; stage 3 uses `pipeline-tooling-provision`, `monitoring-tooling-provision` | Applied. |
| tech-delivery-practices-tooling | tech-034 (W) | Graph | same journey: replace role `innovation-disseminator` with `observability-tooling-engineer` at stage 3 | Not applied: a role question (R rows are left open) and the owner's agreement is not recorded. |
| tech-ai-agent-engineering | tech-034 (W) | Graph | `delivery-tooling-fault-response` stage 3 (E&I 4) | Not applied by that agent; covered by the DPT row above. |
| tech-delivery-practices-tooling | tech-035 | Graph | `dependency-watch-tooling` `triggers` `bss:capability/vulnerability-tracking` | Already done (the notes confirm the edge is in the graph). |
| tech-delivery-practices-tooling | tech-074, 076, 077, 078 | Graph | none | No change needed. |
| tech-delivery-practices-tooling | tech-042 | Graph | `backup-and-recovery-practice` `precedes` `backup-and-recovery-requirements-proposal` | Applied. |
| tech-delivery-practices-tooling | tech-075 | Graph | `pt:capability/post-incident-review` `triggers` `tech:capability/release-and-roll-back-practice` | Not applied: Product Team graph (that steward's). |
| tech-architecture-standards | tech-050 | Graph | `reference-architecture-publication` `uses` `recommendation-and-adoption-register` (existing `precedes` kept) | Applied. |
| tech-architecture-standards | tech-049 | Graph | `reference-architecture-publication` `triggers` `pattern-catalog-curation`; journey stage 6 uses `pattern-catalog-curation` | Applied. |
| tech-architecture-standards, tech-knowledge-engineering | tech-043 | Graph | `product-ontology-guideline-drafting` `precedes` `standards-proposal-drafting` | Applied (no typed edge existed). |
| tech-architecture-standards | tech-048 | Graph | `design-system-maintenance` `precedes` `component-maintenance-and-release` | Applied. |
| tech-architecture-standards | tech-072 (b) | Graph | stage in `mgmt:journey/certification-and-external-audit` | Not applied: Management graph (that steward's). |
| tech-architecture-standards | tech-044, mgmt-055, mgmt-060, tech-045 | Graph | none | No change needed. |
| mgmt-shared-operations | tech-073 | Graph | `tech:journey/shared-vendor-reselection`: new stage 3 (exit decision, three roles named), `uses` of stages 3 and above shifted by one | Applied. |
| mgmt-shared-operations | mgmt-053 | Graph | `tech:capability/shared-vendor-selection` `precedes` `mgmt:capability/vendor-sourcing-and-selection` | Not applied: no decision for mgmt-053 in FINAL-SET, and the notes themselves say the register leaves it "draw it or drop it", needing agreement from `tech-architecture-standards`. |
| tech-experimentation-innovation | tech-073 | Graph | `shared-vendor-reselection` `uses` `technology-transfer-experiments` at "Integration to the new vendor's service" | Applied at stage 5 (after Management's stage insert above). |
| tech-experimentation-innovation | tech-046 | Graph | `adopter-fault-notification` `precedes` `innovation-packaging` | Applied. |
| tech-experimentation-innovation | tech-079, pt-075 | Graph | `innovation-generalization-and-validation` `uses` `product-team-innovation-intake` at stage 5, stage 5 gap closed, capability description widened (id unchanged) | Applied. |
| tech-experimentation-innovation | tech-054 | Graph | `portability-pattern-capture` `uses` `innovation-adoption-register` | Applied. |
| tech-experimentation-innovation | tech-081, mgmt-076 | Graph | Document node for the service-agreements contract | Not applied: the contract is not written (Management's). |
| tech-knowledge-engineering | tech-058 | Graph | `adr-and-ddr-practice` label "DDR practice" and description (id unchanged) | Applied. |
| tech-knowledge-engineering | tech-058 | Graph | stage 5 of `product-technology-transfer-support` renamed | Applied. |
| tech-knowledge-engineering | tech-056 | Graph | contract Document node for the "data catalog, stewardship" row with `documented_by` from `tech:subdomain/shared-semantic-model-registry` and `bss:subdomain/data-governance-stewardship` | Applied. |
| tech-knowledge-engineering | pt-007, pt-076 | Graph | Product Team graph edges | Not applied: Product Team graph (that steward's). |
| tech-talent-development | bss-038 | Graph | `talent-practice-review` stage 2 uses `learning-effectiveness-review`, gap removed | Applied. Roles not changed (the notes leave `capability-assessor` undecided). |
| tech-talent-development | mgmt-062 | Graph | stage note on stage 3 of `graduate-and-developing-employee-placement` | Applied in the journey `description` (the notes' fallback: a stage has no note field). |
| tech-talent-development | tech-063, bss-038 (Management), mgmt-062 (Management) | Graph | Management graph rows | Not applied: Management graph. |
| tech-team-management | tech-069 | Graph | `team-work-planning` `triggers` `commitment-matching` | Applied as an added edge: the graph held no edge between the two, so there was none to replace. |
| tech-team-management | tech-065 | Graph | reword the basis that cites `tech.undecided.work-plan-agreement-not-defined` | Applied (basis now cites FINAL-SET tech-065; the note's "undecided" clause removed). |
| mgmt-human-resources | mgmt-063 | Graph | `placed-person-admission` appears in the Technical graph only | Nothing for the Technical graph (the edge is Management's). |
| tech-ai-agent-engineering | tech-040 | Errors | `tech.not-found.ambiguity-criteria-not-found`, `tech.declined.outside-ambiguity-criteria-writing` | Applied (meanings from the contract). |
| tech-ai-agent-engineering, tech-knowledge-engineering | tech-040 | Errors | `ambiguity-criteria-not-approved`, `ambiguity-criteria-draft-not-accepted` (KE) versus `ambiguity-criteria-not-accepted` (AAE) | Applied the two names the contract uses. `tech.declined.ambiguity-criteria-not-accepted` not defined (conflicting name, not used). |
| tech-ai-agent-engineering | tech-040 | Errors | widen `tech.not-ready.ambiguity-criteria-not-written` to "reading criteria not yet approved" | Not applied: the contract raises `ambiguity-criteria-not-approved` for that case. |
| tech-ai-agent-engineering | tech-040 | Errors | retire `tech.undecided.ambiguity-criteria-not-defined` | Applied (retired, replacement `ambiguity-criteria-not-written`). |
| tech-ai-agent-engineering | tech-026 | Errors | retire `...agent-interview-method-pilot-before-offer-not-decided` | Applied (retired, replacement `agent-interview-method-not-piloted`, which is defined). |
| tech-architecture-standards | mgmt-055 | Errors | define `tech.not-ready.vendor-selection-returned-terms-not-agreed` | Applied. |
| tech-architecture-standards | tech-022 | Errors | retire `selected-vendor-fails-later-check` | Applied (replacement `vendor-selection-returned-checks-failed`). |
| tech-architecture-standards | tech-023 | Errors | reword `vendor-selection-withdrawn` | Applied (Procurement told on the existing selection row, L4). The two competency questions are not retested. |
| tech-architecture-standards | tech-025, tech-048 | Errors | retire `accessibility-practice-for-help-content`, `design-system-release-co-approval` | Applied (no replacement). |
| tech-architecture-standards | tech-028 | Errors | list and retire the 39 settled rows | Not applied: the notes give no codes, replacements or deciding records for them, and nothing may be invented. Those named in the other rows are retired. |
| tech-delivery-practices-tooling | tech-078 | Errors | define `tech.not-ready.mandatory-change-tooling-late` | Applied. |
| tech-delivery-practices-tooling | tech-075, tech-033 | Errors | retire `pipeline-tooling-release-practice-not-defined` | Applied (replaced by the two DPT 4 codes). The "used by" text of the two existing codes is not widened (the rows list contracts; no exact list was given). |
| tech-delivery-practices-tooling, tech-knowledge-engineering | tech-027 | Errors | retire `pipeline-ontology-checks-route-to-teams`, `ontology-check-failure-effect-not-defined`, `guideline-route-to-standards-not-agreed` | First retired (replacement `outside-pipeline-ontology-checks`, defined). The other two not applied: no replacement code is named (the register says "the declined code") and `pipeline-automation.md` still cites the second. |
| tech-delivery-practices-tooling | tech-078 | Errors | `fixed-date-cannot-be-met` stays | No change. |
| tech-experimentation-innovation | tech-046 | Errors | define `packaged-innovation-in-maintained-set`, `package-change-not-accepted` | Applied. |
| tech-experimentation-innovation | tech-053 | Errors | define `tech.not-ready.ontology-check-missing`; narrow `ontology-preservation-measure-not-defined` | Defined. The old code stays unretired and unchanged: four contracts and tool designs still use it. |
| tech-experimentation-innovation | tech-079, pt-075 | Errors | define `innovation-outcome-not-reported`; retire `findings-reply-to-origin-team-not-defined` | Applied. |
| tech-experimentation-innovation | tech-047 | Errors | retire `sandbox-records-on-retirement` | Applied (no replacement). |
| tech-experimentation-innovation | tech-030 | Errors | "Raised by" of 8 already-defined codes | Applied: each now names the one contract that uses it, and the caller's next step is taken from that contract's row. The placeholders the notes list as having no code named (cross-context-validation, practical-experimentation, sandbox-provisioning rows) are left. |
| tech-talent-development | tech-059 | Errors | define `advancement-criteria-do-not-match-role-and-pay-framework`; retire `advancement-criteria-pay-check-not-defined` | Applied. |
| tech-talent-development | tech-061 | Errors | define `member-has-not-agreed-to-join-experiment`, `training-purchase-limit-not-set`; retire `training-purchase-route-not-defined` | Applied. |
| tech-talent-development | tech-061 | Errors | retire `member-joining-experiment-agreement-not-defined` | Not applied: a cross-domain contract (Mentoring & skill growth to Technology research & experiments) still uses it in a row. |
| tech-talent-development | tech-021 | Errors | retire `placement-or-own-selection` | Applied (no Technical or Management contract uses it now; the three Technical contracts' "no longer used" sentences were removed, see below). |
| tech-team-management | tech-068 | Errors | define `team-risk-report-not-agreed`; retire `team-risk-report-agreement-not-defined` | Applied. |
| tech-team-management | tech-065 | Errors | retire `work-plan-agreement-not-defined` | Applied (no replacement). |
| tech-team-management | tech-029 | Errors | reword `no-team-risk-to-report` | Applied. |
| tech-team-management | tech-024 | Errors | retire `interest-identified-not-declared` | Not applied: the contract `conduct-and-conflict-of-interest-application` still names it and the decision fixes no replacement. |
| tech-team-management, tech-talent-development | mgmt-099 | Errors | the retirement rule | Applied to every retirement above (row kept, Status "retired", deciding record and replacement in the rule column). |
| tech-knowledge-engineering | tech-040 | Errors | four new codes for `ambiguity-criteria-writing` | Applied (see tech-040 rows above). |
| tech-ai-agent-engineering, tech-delivery-practices-tooling, tech-team-management | tech-032 (W) | Other files | TODO descriptions in `permissions.yaml`, `access-capabilities.yaml` | Already done: no TODO remains in either file. |
| tech-knowledge-engineering | tech-058 | Domain map | "ADR and DDR practice" becomes "DDR practice" | Already done (the Knowledge Engineering table reads "DDR practice (ADR practice sits in Architecture decision practice (ADRs))"). |
| tech-knowledge-engineering | mgmt-098 | Domain map | record the check of the 11 node types and 11 edge types | Applied as a recorded bullet; I re-checked the two lists (`_schemas/README.md` and the JSON Schema enums) and they are equal. |
| tech-team-management | mgmt-099 | Domain map | add the vocabulary rule for retired codes | Applied as a recorded bullet (the Management steward makes the single grouped entry in its own map). |
| tech-architecture-standards | tech-037 | Domain map | reword the Decisions row "not yet carried through" | Not applied: a Decisions-from-review row, not to be changed. |
| tech-talent-development | tech-059 to tech-064 | Domain map | close open questions TD 1, 2, 3, 8, 10, 11 | Not applied: the Technical domain map holds no such open-question text (they are in the Decisions rows and `decisions-steward-survey.md`, not to be changed). Same for tech-046, 047, 053, 054, 065 to 068, 079, 081 and tech-042 to 050, 074 to 078. |
| tech-team-management | tech-070 | Domain map | note the realization as build | Not applied: the notes say it is a proposal, not a decision. |
| tech-talent-development | tech-020 | Other files | three specifications: "the role holder has decided the person's placement" | Applied in `commitment-matching`, `responsibility-allocation` and `tmlu-negotiation` (the owner's agreement is not recorded; if the owner objects it becomes a T item). |
| tech-talent-development | tech-021 | Other files | remove the sentences naming `placement-or-own-selection` from the three contracts | Applied. The Management contract no longer cites it. |
| tech-knowledge-engineering | tech-041, tech-071 | Other files | `ambiguity-detection` entry, contract, specification, tool design | Already done in the entry and contract (they cite `ambiguity-criteria-writing`); the specification and tool design are not changed: no exact change is named. |
| tech-knowledge-engineering, tech-architecture-standards | tech-057, tech-043 | Other files | `adr-method-and-templates`, `business-decision-traceability`, `standards-proposal-drafting` | Already done (they carry the identifiers-only link and name `product-ontology-guideline-drafting`). |
| tech-knowledge-engineering | tech-053 | Other files | "ontology check missing" in E&I entries | Already done in the capabilities and contracts of `portability-pattern-capture`, `technology-transfer-experiments`, `pattern-catalog-curation`. |
| tech-experimentation-innovation | tech-045, tech-046 | Other files | `licence-clearance-record-keeping`, `component-advisory-and-withdrawal` entries | Already done (both name the packaged innovation). |
| tech-experimentation-innovation | tech-054 | Other files | `innovation-adoption-register` entry | Applied: a sentence on the register as the source for use in a product, the shared decision record as optional. |
| tech-delivery-practices-tooling | tech-077 | Other files | observability-patterns cross-domain contract: return flow, no one-way wording | Applied: Required and Permitted rows reworded, open question 2 closed. Open question 3 (a monitoring need coming back) stays. The context-map row is the cartographer's. |
| tech-architecture-standards | tech-078 | Other files | `mandatory-change-tooling` notice of late tooling | Already done in the contract and the cross-domain contract. |
| tech-knowledge-engineering | tech-056 | Other files | Business Support side of the new contract | Not applied: Business Support's file. |
| tech-talent-development | tech-061 | Other files | `budget-tracking` confirm no further approval | Not applied: a confirmation, no exact change named. |
| tech-talent-development | bss-061, tech-063, tech-059, tech-060 | Other files | Business Support, Management and Product Team files | Not applied: not Technical files. |
| tech-team-management | bss-118 | Other files | `tmlu-review`, `tmlu-negotiation` take the consensus-and-mediation rule | Not applied: FINAL-SET does not say the Technical Team takes it. |
| tech-team-management | tech-066 | Other files | slot's open question | Not applied: the Management catalog's. |
| tech-delivery-practices-tooling, tech-architecture-standards, tech-experimentation-innovation, tech-knowledge-engineering | tech-031 (W) | Other files | new operations in tool designs | Not applied: no exact operation is stated by the register, and the operations files that follow need the generator. |

## Check errors left in Technical files

- `python3 scripts/validate_graphs.py`: 0 errors, 0 warnings (4,996 nodes).
- `python3 scripts/validate_catalog.py`: 0 errors in Technical files (errors remain in other teams' files).
- `python3 scripts/validate_tools.py`: 29 errors in Technical files.
  - 28: tool-design permissions the generator has not assembled (`tech:permission/.../` missing from `permissions.yaml` and in no access capability; for example `mandatory-change-tooling/issue-late-tooling-notice`, `research-method-piloting/request-pilot-host`, `learning-effectiveness-review/record-member-feedback`). The main session's `generate_tools.py` clears them.
  - 1: `ontologies/technical/tools/operations/mandatory-change-tooling.yaml`, operation `query-tooling-check-result`: the verb of a query must be one of check, list, read. Not changed: the new name is the owning agent's, and renaming needs the generator.
- Competency questions and review notes that cite the retired codes or old stage numbers are not retested (flagged for retest by the rule).
