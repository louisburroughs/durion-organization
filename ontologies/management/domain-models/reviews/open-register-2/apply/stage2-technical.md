---
id: mgmt:domain-model/review/open-register-2/apply/stage2-technical
status: draft
owner: Management Team (Governance)
---

# Second open register, stage 2: Technical knowledge steward

Stage 2 of `../APPLY.md` for the Technical Team, on 10 December 2026. Read: every `apply/*.md` notes file, `FINAL-SET.md`, `BOARD-ANSWERS.md` and `register-technical.md`. Changed only files under `ontologies/technical/`. No generator was run (`generate_*.py`); the `--check` modes were run to find what is stale. "Governance" is written as a Management subdomain throughout. Decisions-from-review rows were not changed.

Counts (rows below, `n/a` rows not counted): **60 applied, 27 already done, 25 not applied**.

| Notes file | Item | Section | Row (short) | Applied / already done / not applied: reason |
| --- | --- | --- | --- | --- |
| tech-ai-agent-engineering.md | tech2-002 | Changed | Contract states two codes stay (narrow and not-approved) | Already done: in `contracts/ambiguity-detection.md` |
| tech-ai-agent-engineering.md | tech2-025 | Changed | Contract: draw no edge, reason stated | Already done |
| tech-ai-agent-engineering.md | tech2-004 | Changed | Contract and entry open question 1 states the decision | Already done |
| tech-ai-agent-engineering.md | tech2-004 | Graph | Stage 2 gap of `tech:journey/agent-incident-learning` replaced with the agreed wording; keep `uses incident-practice-guidance`, add no `uses innovation-sharing` | Applied: gap replaced; the stage 2 `uses` edge was already there; no new `uses` |
| tech-ai-agent-engineering.md | tech2-001 | Graph | No `requires` edge `ambiguity-criteria-writing` to `domain-modeling-and-context-mapping-method` | Already done: no such edge in the graph (searched); none drawn |
| tech-ai-agent-engineering.md | tech2-025 | Graph | Draw no edge | Already done: none drawn |
| tech-ai-agent-engineering.md | tech2-034 | Error codes | `tech.not-ready.agent-tooling-not-used-beyond-origin` (new, Proposal) | Applied: row added to `errors.md` |
| tech-ai-agent-engineering.md | tech2-002 | Error codes | Both codes stay; may add the FINAL-SET source to both rows | Not applied: optional, no meaning changes |
| tech-ai-agent-engineering.md | tech2-034 | Other domains | `cross-context-validation` contract row and tool-design error | Already done: contract row and yaml already carry the code |
| tech-ai-agent-engineering.md | tech2-027 | Other domains | Component sourcing proposal for `ambiguity-criteria-writing.yaml` realization | Not applied: names no proposal; a realization proposal is Component sourcing's design (still "build, unconfirmed") |
| tech-ai-agent-engineering.md | tech2-037 | Other domains | `consumes` mirrors on Product Team tool designs (knowledge acquisition, customer environment closure, mcp catalog generation, live product maintenance: four rows) | Not applied: Product Team files (Product Team steward); two of them name a counterpart the notes themselves leave open |
| tech-ai-agent-engineering.md | tech2-037 | Other domains | `consumes` of `tech:event/pipeline-automation/pipeline-automation-released` on `ontology-check-integration/propose-pipeline-steps` | Applied |
| tech-ai-agent-engineering.md | tech2-037 | Other domains | `consumes` of `tech:event/tool-catalog-refresh-in-pipelines/catalog-refresh-step-released` on `mcp-catalog-refresh/publish-refresh-step` | Applied |
| tech-ai-agent-engineering.md | tech2-004 | Other domains | Technical competency questions citing the old stage 2 gap flagged for retest | Applied: one question flagged (line 2339 area) |
| tech-architecture-standards.md | tech2-047 | Graph | Remove edge `product-ontology-guideline-drafting` `relates_to` `mgmt:subdomain/standards`; keep the two `precedes` | Applied: removed (the same row is in the Knowledge Engineering notes, applied once) |
| tech-architecture-standards.md | mgmt2-052 | Graph | Do not draw `shared-vendor-contract...` edge `shared-vendor-selection` `precedes` `vendor-sourcing-and-selection` | Already done: not in the Technical graph; none drawn |
| tech-architecture-standards.md | tech2-028 | Graph | `design-system-maintenance` `precedes` `component-maintenance-and-release` already exists | Already done |
| tech-architecture-standards.md | tech2-034 | Error codes | `tech.declined.innovation-not-a-proven-pattern` (new, Proposal) | Applied |
| tech-architecture-standards.md | tech2-034 | Error codes | `tech.not-ready.binding-teams-not-heard` (new, Proposal) | Applied |
| tech-architecture-standards.md | tech2-034 | Error codes | Retire `tech.undecided.innovation-to-standard-route-not-decided` | Applied: no file cites it; replacement named |
| tech-architecture-standards.md | tech2-034 | Error codes | Put `tech.undecided.standards-consultation-before-submission` on the retirement list (not yet retirable) | Applied: noted on its row; stays defined, four contracts, entries and tool designs still use it |
| tech-architecture-standards.md | tech2-030 | Error codes | Reword `tech.undecided.backup-requirements-input-route`; defining contract becomes `backup-and-recovery-practice` | Applied: meaning narrowed, "Raised by" now the practice only (also the delivery agent's row) |
| tech-architecture-standards.md | tech2-013 | Domain map | Reword the Decisions row ending "not yet carried through" | Not applied: a Decisions-from-review row; only suggested wording; needs the main session or The Board |
| tech-architecture-standards.md | tech2-028, tech2-030, tech2-034, tech2-047, mgmt2-052 | Domain map | Nothing to close in the Technical domain map | Not applied: no open-question text to close |
| tech-architecture-standards.md | pt2-018 | Other domains | Product Team `product-purchasing.yaml` (`approve-order`) adoption output removed | Not applied: Product Team file (its notes say already done) |
| tech-architecture-standards.md | tech2-030 | Other domains | `backup-and-recovery-practice` contract and tool design take over inputs and errors | Already done: inputs, `backup-requirements-input-route` and `continuity-plan-not-set-here` present |
| tech-architecture-standards.md | tech2-047 | Other domains | `product-ontology-guideline-drafting` entry and contract name the route through `standards-proposal-drafting` | Already done |
| tech-architecture-standards.md | mgmt2-052 | Other domains | Dropped note mgmt-053 | Already done: no file change |
| tech-architecture-standards.md | tech2-034 | Other domains | `product-ontology-guideline-drafting` still raises `standards-consultation-before-submission`; whether Product Ontology 18 replaces it | Not applied: for Knowledge Engineering to decide; the code stays defined |
| tech-delivery-practices-tooling.md | tech2-030, tech2-021, tech2-032 | Graph | None (operations are not graph nodes) | Already done: nothing to do |
| tech-delivery-practices-tooling.md | tech2-030 | Error codes | Reword `tech.undecided.backup-requirements-input-route`; add `backup-and-recovery-practice` to its "Used by" | Applied: one edit with the Architecture & Standards row |
| tech-delivery-practices-tooling.md | tech2-030 | Error codes | Add `backup-and-recovery-practice` to `tech.declined.continuity-plan-not-set-here` | Applied |
| tech-delivery-practices-tooling.md | tech2-009 | Error codes | Retire `tech.undecided.ontology-check-failure-effect-not-defined` once `pipeline-automation.md` is reworded | Applied: entry reworded first; code retired, replacement `tech.declined.outside-pipeline-ontology-checks`; 4 competency questions flagged |
| tech-delivery-practices-tooling.md | tech2-009 | Error codes | Retire `tech.undecided.guideline-route-to-standards-not-agreed` | Applied: no replacement code; route decided by tech2-047; 1 competency question flagged |
| tech-delivery-practices-tooling.md | all | Domain map | None | n/a: no row |
| tech-delivery-practices-tooling.md | tech2-030 | Other domains | `backup-and-recovery-requirements-proposal.yaml`: remove the drafting operation, re-point the inputs, remove the notes | Already done in the yaml; its permission is removed only when `generate_tools.py` runs (listed below) |
| tech-delivery-practices-tooling.md | tech2-030 | Other domains | Requirements-proposal contract, entry and specification state the capability only submits | Already done |
| tech-delivery-practices-tooling.md | tech2-009 | Other domains | `capabilities/pipeline-automation.md` line 95 reworded | Applied: reworded, source line added |
| tech-delivery-practices-tooling.md | tech2-022 | Other domains | `pipeline-ontology-checks` entry and contract name the three publish operations | Already done |
| tech-delivery-practices-tooling.md | tech2-022 | Other domains | `model-adoption-record.yaml` gets `record-shared-non-adoption` | Already done |
| tech-experimentation-innovation.md | tech2-044 | Graph | Add `uses` `product-team-innovation-intake` at stage 6 of `innovation-intake-and-experiment`; gap becomes "How long experiment records are kept is not stated."; optional description widening | Applied: edge added, gap replaced, description widened |
| tech-experimentation-innovation.md | tech2-010 | Graph | Remove the stale stage 4 gap of `tech:journey/migration-method-development` | Applied: Experimentation & Innovation 9 (recorded 7 December 2026) defines the measure; roles unchanged. To confirm: the notes made this conditional on the steward reading that decision as settling it |
| tech-experimentation-innovation.md | tech2-006 | Graph | Management node `mgmt:contract/shared-services-management-to-packaging-dissemination-service-agreements` and four `documented_by` edges | Not applied: Management graph row ("Management steward"); the Technical-side edges point at that node and would fail validation until it exists |
| tech-experimentation-innovation.md | tech2-041, tech2-042 | Graph | None; edge `portability-pattern-capture` `requires` `innovation-generalization` exists | Already done |
| tech-experimentation-innovation.md | tech2-034 | Error codes | `migration-method-late-for-fixed-date` (new, Proposal) | Applied |
| tech-experimentation-innovation.md | tech2-034 | Error codes | `person-sandbox-access-not-granted-here` (new, Proposal) | Applied |
| tech-experimentation-innovation.md | tech2-034 | Error codes | `lab-access-not-granted` (new, Proposal) | Applied |
| tech-experimentation-innovation.md | tech2-034 | Error codes | `agent-tooling-not-used-beyond-origin` (same as the AI agent engineering row) | Applied once |
| tech-experimentation-innovation.md | tech2-034 | Error codes | `researcher-has-not-agreed-to-host` raised also by `practical-experimentation` | Applied: also by the Mentoring to Technology research contract |
| tech-experimentation-innovation.md | tech2-010 | Error codes | `ontology-check-missing` raised also by `migration-method-development` | Applied: and by the three contracts that now use it |
| tech-experimentation-innovation.md | tech2-044 | Error codes | `experiment-findings-not-confirmed` raised also by `product-team-innovation-intake` | Applied |
| tech-experimentation-innovation.md | tech2-044 | Error codes | Retire `tech.undecided.meaning-check-with-origin-team-route` | Applied: no replacement; 1 competency question flagged |
| tech-experimentation-innovation.md | tech2-010 | Error codes | Narrow, then retire `tech.undecided.ontology-preservation-measure-not-defined` | Applied: the three remaining contracts and tool designs were changed (next rows), then the code retired with replacement `tech.not-ready.ontology-check-missing`; 4 competency questions flagged |
| tech-experimentation-innovation.md | all | Domain map | None | n/a: no row |
| tech-experimentation-innovation.md | tech2-010 | Other domains | Knowledge Engineering contracts, tool designs and entry that cite the preservation code (consistency checking, coverage measurement) | Applied: contract rows and tool designs now use `tech.not-ready.ontology-check-missing`; open question closed in the consistency entry |
| tech-experimentation-innovation.md | tech2-010 | Other domains | `pattern-catalog-curation` contract and tool design | Applied |
| tech-experimentation-innovation.md | tech2-041 | Other domains | State in the two Knowledge Engineering entries that they run the check in a trial or pattern where a catalog exists | Applied: both entries; the note says the owning agent's agreement is needed and its notes record it as agreed |
| tech-experimentation-innovation.md | tech2-044 | Other domains | Product Team `innovation-sharing` contract inputs and outputs | Not applied: Product Team file (its notes say already done) |
| tech-knowledge-engineering.md | tech2-047 | Graph | Remove `product-ontology-guideline-drafting` `relates_to` `mgmt:subdomain/standards` | Applied once (same row as Architecture & Standards) |
| tech-knowledge-engineering.md | pt2-006 | Graph | Remove the stale `parallel_with` `pt:capability/rule-correctness-review` | Applied |
| tech-knowledge-engineering.md | pt2-006 | Graph | Remove the stale `precedes` `pt:capability/catalog-error-correction` | Applied |
| tech-knowledge-engineering.md | pt2-006 | Graph | Add `pt:capability/rule-correctness-review` `precedes` `tech:capability/ontology-rule-correction-method` | Already done: the Product Team steward has it in the Product Team graph; not drawn twice |
| tech-knowledge-engineering.md | pt2-006 | Graph | Add `tech:capability/ontology-rule-correction-method` `parallel_with` `pt:capability/catalog-error-correction` | Applied: in the Technical graph (not in the Product Team graph when checked); the Product Team steward should not add it again |
| tech-knowledge-engineering.md | tech2-063 | Graph | `bss:journey/vulnerability-remediation` stage 5 gap | Not applied: Business Support graph (Business Support steward) |
| tech-knowledge-engineering.md | tech2-049 | Error codes | Retire `tech.undecided.pilot-practitioner-recruitment-not-defined` | Applied: no replacement; 2 competency questions flagged |
| tech-knowledge-engineering.md | tech2-049 | Error codes | Reword `tech.undecided.pilot-participation-shortfall-or-withdrawal` to "pilot incomplete" | Applied |
| tech-knowledge-engineering.md | tech2-052 | Error codes | `tech.not-ready.alignment-fields-not-exposed` (new) | Applied |
| tech-knowledge-engineering.md | tech2-052 | Error codes | Retire `tech.undecided.registry-knowledge-format-not-defined` | Applied: replacement `alignment-fields-not-exposed`; 1 competency question flagged |
| tech-knowledge-engineering.md | tech2-052 | Error codes | Retire `bss.undecided.data-catalog-format` | Not applied: Business Support error vocabulary (Business Support steward); no Technical file cites it as a code now |
| tech-knowledge-engineering.md | tech2-051 | Other domains | Mirror two events in Business Support `data-catalog-maintenance.yaml` | Not applied: Business Support file |
| tech-knowledge-engineering.md | tech2-052 | Other domains | Business Support contract and tool design stop citing `bss.undecided.data-catalog-format` | Not applied: Business Support files |
| tech-knowledge-engineering.md | tech2-064, tech2-066 | Other domains | `ontologies/_schemas/README.md` "Branches" first bullet (two wording changes) | Not applied: outside `ontologies/technical/` (shared file); exact wording is in the notes row, for the Management steward or the main session |
| tech-knowledge-engineering.md | tech2-024 | Other domains | `ambiguity-detection` specification and tool design | Already done: nothing needed, both already carry the test |
| tech-talent-development.md | tech2-055 | Graph | `advancement-criteria-definition` `precedes` `advancement-and-transfer-reporting` | Applied |
| tech-talent-development.md | tech2-056 | Graph | Node `tech:contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria`, `documented_by` from the subdomain, `relates_to` `mgmt:term/published-role` | Applied |
| tech-talent-development.md | tech2-056 | Graph | Management edge `mgmt:subdomain/talent-acquisition` `documented_by` that node | Not applied: Management graph (Management steward) |
| tech-talent-development.md | bss2-042 | Graph | Node `tech:contract/mentoring-skill-growth-to-people-practice-training-materials-materials-and-training-feedback` and `documented_by` from the subdomain | Applied |
| tech-talent-development.md | bss2-042 | Graph | Business Support edge `bss:subdomain/people-practice-training-materials` `documented_by` that node | Not applied: Business Support graph (Business Support steward) |
| tech-talent-development.md | tech2-034 | Error codes | Widen `tech.not-ready.member-has-no-mentor`; add `tmlu-negotiation` | Applied |
| tech-talent-development.md | tech2-034 | Error codes | `development-plan-not-agreed` raised also by `tmlu-negotiation` (and the three unlisted uses) | Applied |
| tech-talent-development.md | tech2-034, tech2-011 | Error codes | `researcher-has-not-agreed-to-host` raised also by `practical-experimentation` and the Mentoring contract | Applied once |
| tech-talent-development.md | tech2-011 | Error codes | `member-has-not-agreed-to-join-experiment` raised also by the Mentoring contract | Applied |
| tech-talent-development.md | tech2-011 | Error codes | Retire `tech.undecided.member-joining-experiment-agreement-not-defined` | Applied: replacement `member-has-not-agreed-to-join-experiment`; 1 competency question flagged |
| tech-talent-development.md | bss2-042 | Error codes | `outside-learning-effectiveness-review` and `coaching-content-not-used` raised also by the new contract | Applied |
| tech-talent-development.md | tech2-056 | Error codes | Three codes raised also by the new Talent acquisition contract | Applied |
| tech-talent-development.md | all | Domain map | None | n/a: no row |
| tech-talent-development.md | tech2-034 | Other domains | `practical-experimentation` contract and tool design | Already done |
| tech-talent-development.md | tech2-034 | Other domains | `tmlu-negotiation` contract cites the codes; tool design lists both | Already done |
| tech-talent-development.md | tech2-016 | Other domains | `budget-tracking` entry and contract: procurement advice is advice, not a gate; source line | Already done: sentence and tech-061 source line already present |
| tech-talent-development.md | bss2-042 | Other domains | Business Support `people-practice-materials-feedback` contract and tool design | Not applied: Business Support files |
| tech-talent-development.md | bss2-040 | Other domains | Business Support glossary "Training gap" | Not applied: Business Support file |
| tech-talent-development.md | tech2-056 | Other domains | Management `role-and-pay-frameworks` contract and tool design | Not applied: Management files |
| tech-team-management.md | all | Graph | None | n/a: no row |
| tech-team-management.md | tech2-012 | Error codes | Retire `tech.undecided.interest-identified-not-declared` | Applied: no replacement; the only remaining mention is the Management entry that records the retirement |
| tech-team-management.md | pt2-039 | Error codes | Retire `tech.undecided.escalation-outcome-for-other-matters` | Applied: no replacement; 1 competency question flagged |
| tech-team-management.md | tech2-034 | Error codes | `tech.not-ready.too-few-members-to-decide` (new, Proposal) | Applied |
| tech-team-management.md | tech2-034 | Error codes | `tech.declined.move-not-agreed-by-member` (new, Proposal) | Applied |
| tech-team-management.md | tech2-034 | Error codes | `work-plan-not-agreed-by-team` and `responsibilities-not-reallocated`: raised by and next | Applied |
| tech-team-management.md | tech2-034 | Error codes | `transfer-handover-not-made`: raised by and next | Applied |
| tech-team-management.md | tech2-034 | Error codes | `allocation-not-agreed` raised also by `team-work-planning` | Applied |
| tech-team-management.md | tech2-034 | Error codes | `development-plan-not-agreed` and `member-has-no-mentor` raised also by `tmlu-negotiation` | Applied once (same as the Talent Development rows) |
| tech-team-management.md | tech2-017 | Error codes | Reword `tech.undecided.tmlu-negotiation-not-concluded` to the decided rule | Applied: meaning and next step reworded, id kept (the decision names no replacement) |
| tech-team-management.md | tech2-034 | Error codes | Check `tech.declined.too-few-members-to-select` | Not applied: no decision retires it; no contract uses it; left defined, listed as a point to confirm |
| tech-team-management.md | tech2-012 (Board answer 9) | Domain map | Mark Technical Team Management 8 superseded in the Decisions row | Not applied: a Decisions-from-review row, not changed; Board answer 9 is already recorded in `decisions-steward-survey.md`; the Technical files that relied on it were already reworded |
| tech-team-management.md | tech2-018 | Other domains | Management slot entry, contract and specification: close the second-escalation question | Not applied: Management files (the contract is already closed there) |
| tech-team-management.md | tech2-036 | Other domains | Write the 23 TODO permission descriptions and access-capability labels, mark `described: true` | Applied: 14 permission descriptions and 9 access capabilities, text taken from the operations' purposes; the bundles may gain permissions when the generator runs, so re-read them then |
| tech-team-management.md | tech2-019 | Other domains | Description of `record-board-referral` after the generator run | Not applied: the permission does not exist until `generate_tools.py` runs; suggested text is in the notes |
| tech-team-management.md | pt2-039 | Other domains | Product Team and Business Support escalation contracts and `errors.md` | Not applied: other teams' files |
| bss-data-management-security.md | tech2-052 | Other domains | Technical `data-governance-stewardship...` contract and `registry-and-data-catalog-alignment` (entry, contract, tool design): stop citing the Business Support code; reword precondition 3 | Already done: precondition 3 reads "both sides expose those fields"; the code is cited only as no longer cited |
| bss-people-enablement.md | bss2-042 | Other domains | New cross-domain contract and the `learning-effectiveness-review` entry, contract and tool design | Already done: contract exists (graph node added); the operation `hand-over-materials-feedback` is in the tool design |
| mgmt-risk-compliance.md | mgmt2-046 | Other domains | Technical `emergency-referral-and-response` contract and tool design: delete the error row and remove `mgmt.undecided.emergency-closure` | Applied: row deleted, code removed from the yaml, closure input and open question 4 rewritten, entry updated; the Management vocabulary row is the Management steward's |
| mgmt-strategy-governance.md | tech2-012 | Other domains | `conduct-and-conflict-of-interest-application` contract line 74 | Already done: the contract states the one shape (guarantee 8); no "no source says" wording remains |
| pt-product-evolution.md | tech2-044 | Other domains | `innovation-generalization` contract and entry: close open question 2, add the pt-076 sentence, retire the code | Applied: the sentence was missing from the contract and was added; code retired |
| pt-product-evolution.md | tech2-044 | Other domains | `product-team-innovation-intake` entry, contract and tool design name the findings and meaning query as outputs | Already done |
| pt-product-ontology.md | tech2-049 | Other domains | `research-method-piloting` contract and tool design: close open question 3, retire the recruitment code, reword the shortfall code | Already done for the files; Applied for the two codes |
| register-technical.md | tech2-008 | W | List and retire the 39 settled Technical error-code rows | Not applied: the final set does not name them ("not enumerated"); the ten codes named by notes rows were retired, the rest are not listed here |
| register-technical.md | all W rows with owner "none named (Technical steward)" | W | None exist in the four registers for Technical | n/a |

## Files changed (all under `ontologies/technical/`)

- `knowledge-graph/graph.yaml`: stage 2 gap of `agent-incident-learning` replaced; edge `product-ontology-guideline-drafting` `relates_to` `mgmt:subdomain/standards` removed; two stale `ontology-rule-correction-method` edges removed and `parallel_with` `pt:capability/catalog-error-correction` added; `innovation-intake-and-experiment` stage 6 `uses` `product-team-innovation-intake`, stage 6 gap shortened, intake description widened; stage 4 gap of `migration-method-development` removed; two contract nodes (Talent acquisition, People-practice training & materials) with their Technical-side edges; `advancement-criteria-definition` `precedes` `advancement-and-transfer-reporting`; two `governed_by` edges (`mandatory-change-tooling`, `ontology-check-integration` to `one-register-of-recommendations-and-adoptions`) that `validate_catalog.py` reported missing.
- `knowledge-catalog/contracts/errors.md`: nine new codes, ten codes retired, one on the retirement list, four rows reworded or widened (backup requirements route, pilot shortfall, TMLU negotiation not concluded, member has no mentor), "Raised by" columns completed, one paragraph on this register's retirements.
- Contracts and entries: `ontology-consistency-checking`, `ontology-coverage-measurement`, `pattern-catalog-curation` (contracts), `ontology-consistency-checking` and `ontology-coverage-measurement` (entries), `pipeline-automation` (entry), `innovation-generalization` (contract), `emergency-referral-and-response` (contract, entry), `conduct-and-conflict-of-interest-application` and `membership-change-handling` (wording that said the new codes were still to be defined), `research-method-piloting` (entry). Source lines added where the file has front matter.
- `tools/operations/`: `ontology-consistency-checking`, `ontology-coverage-measurement`, `pattern-catalog-curation` (code replaced), `emergency-referral-and-response` (code removed, closure input and notes), `ontology-check-integration` and `mcp-catalog-refresh` (a `consumes` event each).
- `tools/permissions.yaml` (14 descriptions) and `tools/access-capabilities.yaml` (9 labels and descriptions), all marked `described: true`.
- `domain-models/competency-questions.md`: 17 retest flags (16 for retired codes, 1 for the old stage 2 gap).

## Points to confirm

1. The stage 4 gap of `tech:journey/migration-method-development` was removed on the strength of Experimentation & Innovation 9 (recorded 7 December 2026); the notes made this conditional on that reading.
2. `ontology-rule-correction-method` `parallel_with` `catalog-error-correction` was added in the Technical graph because it was in neither graph when checked; the Knowledge Engineering and Product Ontology notes name different graphs for it. The Product Team steward should not add a second copy.
3. `tech.undecided.tmlu-negotiation-not-concluded` keeps its id and its `undecided` prefix although the rule is decided (tech2-017; the decision names no replacement). `tech.declined.too-few-members-to-select` is defined, used by no contract and not retired by any decision.
4. `tech.undecided.standards-consultation-before-submission` is still used by four capabilities (entries, contracts, tool designs); whether Product Ontology 18 replaces it in `product-ontology-guideline-drafting` is for `tech-knowledge-engineering`.
5. The access-capability descriptions written for `product-team-innovation-intake` and the other eight bundles describe only the permissions now in them; after `generate_tools.py` adds the new permissions (three for the innovation intake, one fault-warning each for mandatory change tooling and ontology check integration, one hand-over for learning effectiveness review) the bundle texts may need widening.
6. Not applied, outside `ontologies/technical/`: the `ontologies/_schemas/README.md` "Branches" wording of tech2-064 and tech2-066.
7. tech2-008 (retire 39 settled codes) is not applied as a whole; only the ten codes that notes rows name were retired. A search for the rest would need the final set to say which codes are "settled".

## Check errors left in Technical files

`validate_graphs.py`: 0 errors, 0 warnings. `validate_catalog.py`: 0 errors. `validate_tools.py`: no error that a Technical contract or tool design can fix; 24 error lines in Technical files, all of one kind, and all cleared by running the generator:

- `tools/permissions.yaml` and `tools/access-capabilities.yaml` lack twelve permissions the operations files define (run `python3 scripts/generate_tools.py`): `component-intake/withdraw-pending-intake`, `design-system-maintenance/record-design-quality-check`, `escalation-to-management/record-board-referral`, `learning-effectiveness-review/hand-over-materials-feedback`, `mandatory-change-tooling/issue-fault-warning`, `model-adoption-record/record-shared-non-adoption`, `observability-pattern-design/withdraw-observability-pattern`, `ontology-check-integration/issue-fault-warning`, `product-team-innovation-intake/hand-over-experiment-findings`, `product-team-innovation-intake/hand-over-meaning-query`, `product-team-innovation-intake/record-origin-team-advice`, `reference-architecture-publication/withdraw-reference-architecture`. The same run removes `backup-and-recovery-requirements-proposal/propose-backup-requirements-draft` (its operation is gone) and will give `record-board-referral` a TODO description (text suggested in `apply/tech-team-management.md`).
- Stale generated files (checks only, not regenerated): `knowledge-catalog/index.md` (`generate_catalog_index.py`), `domain-models/capability-map.md` and `domain-models/journey-map.md` (`generate_capability_maps.py`), `tools/permissions.yaml` and `tools/access-capabilities.yaml` (`generate_tools.py`).
- `validate_tools.py` warnings left in Technical files: 70 (69 events no tool design consumes, 1 other); no TODO description is left.
