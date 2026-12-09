---
id: mgmt:domain-model/review/open-register/apply/tech-experimentation-innovation
status: draft
owner: Management Team (Governance)
---

# Open register apply: tech-experimentation-innovation

Items: tech-046, tech-047, tech-053, tech-054, tech-073, tech-079, tech-081 (decisions); tech-045, pt-075 and mgmt-076 (decisions that change files of this domain); tech-071 (condition on change 1 only); and the W row tech-030 (placeholders in this domain's contracts). Paths relative to `ontologies/technical/` unless shown. All files keep `status: draft`. No shell was available: `validate_catalog.py` and `validate_tools.py` were not run, and `generate_tools.py` must be run for the two new operations of `innovation-packaging` and the new operation of `product-team-innovation-intake`. The P, R and E items naming this agent (tech-084, tech-085, tech-096) were left open. tech-017 is settled and tech-006 and tech-016 are settled rows: nothing to do. tech-031 names this agent last (E&I 4 warn operation for a fault in delivery tooling); not applied here, see Open points.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| tech-046 | knowledge-catalog/capabilities/innovation-packaging.md | Source lines; Exceptions: correct and withdraw a packaged innovation outside the maintained reusable set, each approved by a role holder; the edge `adopter-fault-notification` precedes this capability; no new capability |
| tech-046 | knowledge-catalog/contracts/innovation-packaging.md | Guarantees 9 and 10 added (approval before correction or withdrawal; inside the maintained set goes to Component advisory and withdrawal); two error rows (new codes); Related-capabilities row for the new `precedes` edge; sources |
| tech-046 | knowledge-catalog/specifications/innovation-packaging.feature | 3 scenarios added (corrected only on approval; withdrawn only on approval; in the maintained set not corrected here); header source |
| tech-046 | tools/operations/innovation-packaging.yaml | Operations `propose-package-correction` (ai-led, approval before effect by `tech:role/innovation-disseminator`) and `withdraw-package` (approval before effect) added; open-question line replaced |
| tech-045 | knowledge-catalog/capabilities/innovation-packaging.md; contracts/innovation-packaging.md | Option A recorded: a packaged innovation entering the maintained set needs a record in `tech:capability/licence-clearance-record-keeping`, kept there not here (guarantee 11); sources |
| tech-047 | knowledge-catalog/capabilities/sandbox-upkeep.md | Record store decided: Tools-development sandboxes, under the retention schedule of Records management & retention, restricted where personal data is in it; open question 1 closed; source line |
| tech-047 | knowledge-catalog/contracts/sandbox-upkeep.md | Output and guarantee 7 name the store; "not promised" clause and open question 1 closed; the error row for `tech.undecided.sandbox-records-on-retirement` removed; sources |
| tech-047 | knowledge-catalog/specifications/sandbox-upkeep.feature | Records scenario names the store and the restricted store; header |
| tech-047 | tools/operations/sandbox-upkeep.yaml | `withdraw-sandbox` outputs records to `tech:subdomain/tools-development-sandboxes`; the undecided code removed from its errors; notes updated |
| tech-047 | knowledge-catalog/policies/tools-development-sandboxes-are-non-production.md | Point 3 names the store; source line |
| tech-053 | knowledge-catalog/capabilities/technology-transfer-experiments.md; contracts/technology-transfer-experiments.md; specifications/technology-transfer-experiments.feature; tools/operations/technology-transfer-experiments.yaml | A trial on a sample application is marked "ontology check missing" (code `tech.not-ready.ontology-check-missing`, proposed); scenario added; the old undecided code replaced in the tool design; who runs the check in a Technical Team trial stays open |
| tech-053, tech-054 | knowledge-catalog/capabilities/portability-pattern-capture.md; contracts/portability-pattern-capture.md; specifications/portability-pattern-capture.feature; tools/operations/portability-pattern-capture.yaml | Open question 1 closed (marked "ontology check missing"); use in a product is the adopting team's own record read through `tech:capability/innovation-adoption-register` (the input `from: open` is now `tech:subdomain/reusable-frameworks-components`), a shared architecture decision record optional and never the only record; scenarios added; the old undecided code replaced; sources |
| tech-073 | knowledge-catalog/capabilities/technology-transfer-experiments.md | "Used by": `tech:journey/shared-vendor-reselection` at "Integration to the new vendor's service" |
| tech-079, pt-075 | knowledge-catalog/capabilities/product-team-innovation-intake.md | Widened: sends the origin team the outcome of generalization and validation and the credit back to Local innovation; used at stage 5 of `tech:journey/innovation-generalization-and-validation`; open question 2 closed for the outcome (the findings of an experiment stay open); sources |
| tech-079, pt-075 | knowledge-catalog/contracts/product-team-innovation-intake.md | Input and output rows, guarantee 8, error row `tech.not-ready.innovation-outcome-not-reported` replaces `tech.undecided.findings-reply-to-origin-team-not-defined`, open question 2 closed |
| tech-079, pt-075 | knowledge-catalog/specifications/product-team-innovation-intake.feature | 2 scenarios added (outcome and credit sent by intake only; nothing sent before an outcome is reported) |
| tech-079, pt-075 | tools/operations/product-team-innovation-intake.yaml | Operation `hand-over-outcome-and-credit` added (output to `pt:subdomain/local-innovation`); the undecided reply code removed from `record-early-generalization-view`; notes updated |
| tech-079 | knowledge-catalog/capabilities/innovation-generalization.md; contracts/innovation-generalization.md; tools/operations/innovation-generalization.yaml | The reply to the origin team is sent by Product Team innovation intake, not here; the fourth output replaced; the meaning check with the origin team stays open |
| tech-081, mgmt-076 | knowledge-catalog/capabilities/technical-service-offering.md; contracts/technical-service-offering.md | The Technical party of the service-agreements row is `tech:subdomain/packaging-dissemination` through this capability (single contact point); the agreement names the subdomain that provides each service; the cross-domain contract is to be written by `mgmt-shared-operations` |
| tech-030 | knowledge-catalog/contracts/adoption-support.md (2 rows), cross-context-validation.md (1), cross-team-migration-method.md (2), innovation-packaging.md (1), portability-pattern-capture.md (1), research-agenda-setting.md (1) | Placeholder "Code to be defined" replaced with the code the survey knock-on notes proposed, each already defined in `contracts/errors.md` |
| tech-030 | tools/operations/portability-pattern-capture.yaml; innovation-packaging.yaml | `tech.not-ready.portability-pattern-not-generalized` and `tech.declined.packaging-drafts-no-standard-proposal` added to the errors of the operations that raise them |

## Graph changes needed

| Item | Team graph | Change (exact ids) |
| --- | --- | --- |
| tech-046 | Technical | Add edge `tech:capability/adopter-fault-notification` `precedes` `tech:capability/innovation-packaging`. No node change; mode (`ai-led-human-approved`) and provider unchanged. |
| tech-073 | Technical | In `tech:journey/shared-vendor-reselection`, add edge `tech:journey/shared-vendor-reselection` `uses` `tech:capability/technology-transfer-experiments`, `props.stage` = the stage "Integration to the new vendor's service" (stage 4 now; stage 5 once `mgmt-shared-operations` inserts the exit-decision stage as stage 3, and the later `uses` edges shift by one). Applied together with the Management row. |
| tech-079, pt-075 | Technical | Add edge `tech:journey/innovation-generalization-and-validation` `uses` `tech:capability/product-team-innovation-intake`, `props.stage: 5`; replace the gap of stage 5 ("No capability covers telling the origin team the outcome and crediting its discovery.") with nothing (the gap is closed). Widen the `description` of `tech:capability/product-team-innovation-intake`: append "Sends the origin team the outcome of generalization and validation and the credit back to Local innovation." Mode (`ai-assisted`), provider and `owned_by` (`tech:role/technology-researcher`) unchanged. No new capability `innovation-outcome-reporting`. |
| tech-054 | Technical | Add edge `tech:capability/portability-pattern-capture` `uses` `tech:capability/innovation-adoption-register` (the former `from: open` input). |
| tech-081, mgmt-076 | Technical | When the cross-domain contract for the service-agreements row is written, add its `Document` node with `documented_by` edges naming `tech:capability/technical-service-offering` and `tech:subdomain/packaging-dissemination` (the node belongs to whoever writes the contract; no node is added here). |
| tech-071 (1, condition) | Technical | Not mine to write (owner `tech-ai-agent-engineering`). Condition for it: the two inserted innovation-path stages in `tech:journey/off-boarding-automation-release` (uses of `tech:capability/cross-context-validation`; `reuse-readiness-assessment`, `vendor-and-licence-assessment`, `component-intake`; then `adoption-documentation`, `component-adoption-support`) are worded as the hand-off into the innovation path (generalize, validate, package), not as a second route; the stage names given in the final set already read so. |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| tech-046 | Technical | `tech.declined.packaged-innovation-in-maintained-set` (new) | A correction or withdrawal is asked for in Innovation packaging for a packaged innovation that is in the maintained reusable set; nothing is corrected or withdrawn there; it goes through Component advisory and withdrawal. Contract `innovation-packaging`. |
| tech-046 | Technical | `tech.declined.package-change-not-accepted` (new) | The Innovation disseminator declines a correction or withdrawal of a packaged innovation; it stays as it is. Contract `innovation-packaging`. |
| tech-053 | Technical | `tech.not-ready.ontology-check-missing` (new) | A result of a trial or pattern on a sample application, which has no product catalog, is to be shown as preserving the ontology; it is marked "ontology check missing" and not shown as preserving it. Contracts `technology-transfer-experiments`, `portability-pattern-capture`. |
| tech-053 | Technical | `tech.undecided.ontology-preservation-measure-not-defined` (narrow, not retired) | No longer used by `technology-transfer-experiments` or `portability-pattern-capture`; still used by `migration-method-development`, `ontology-consistency-checking`, `ontology-coverage-measurement` and `pattern-catalog-curation` (other owners' contracts, and competency questions); retire by the mgmt-099 rule once none uses it, replacement `tech.not-ready.ontology-check-missing`; flag the Technical competency questions that cite it (lines 1099 and 1624) for retest. |
| tech-079, pt-075 | Technical | `tech.not-ready.innovation-outcome-not-reported` (new) | The outcome is to be reported to the origin team and Innovation generalization has reported none; nothing is sent. Contract `product-team-innovation-intake`. |
| tech-079, pt-075 | Technical | `tech.undecided.findings-reply-to-origin-team-not-defined` (retire) | No longer used by a contract or tool design of this domain; replacement `tech.not-ready.innovation-outcome-not-reported`; retire when `grep` finds no file outside `errors.md` and notes using it (competency questions and review notes may still cite it: flag for retest). |
| tech-047 | Technical | `tech.undecided.sandbox-records-on-retirement` (retire) | The store is decided (Tools-development sandboxes); no longer used by the contract or tool design of `sandbox-upkeep`; no replacement needed; retire when no other file uses it (competency questions and review notes may cite it: flag for retest). |
| tech-030 | Technical | `tech.declined.architecture-demonstrated-elsewhere`, `tech.not-ready.demonstration-not-confirmed-honest`, `tech.declined.migration-method-trial-declined`, `tech.declined.migration-method-offered-not-required`, `tech.declined.packaging-drafts-no-standard-proposal`, `tech.not-ready.portability-pattern-not-generalized`, `tech.not-ready.scouted-work-share-used-up`, `tech.not-ready.steward-meaning-check-missing` | Already defined in `errors.md`, whose "Raised by" column says "none yet": update it to the contracts `adoption-support`, `cross-team-migration-method`, `innovation-packaging`, `portability-pattern-capture`, `research-agenda-setting` and `cross-context-validation` (the last for `steward-meaning-check-missing`). |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| tech-079, pt-075 | Technical, Generalization & validation | Product Team, Local innovation | "Outcome of generalization and validation, and credit back" (reply to the origin team; sent through `tech:capability/product-team-innovation-intake`); a row from Technology research & experiments is not needed | Open host service from the Technical side, customer-supplier; in both teams' maps and diagrams (cartographer) |
| tech-081, mgmt-076 | Technical, Packaging & dissemination | Management, Shared services management | Existing two-way row "service agreements: research, tools, methods": name the party as Packaging & dissemination through Technical service offering, and state that the agreement names the subdomain that provides each service; Business Support's end of the related rows stays Service catalog & service levels | Existing pattern, wording only; both maps (cartographer) |
| tech-047 | none | none | The record store sits inside Tools-development sandboxes; no row is implied. The retention schedule's route from Records management & retention to Tools-development sandboxes remains a hand-over with no row (contract `sandbox-upkeep` open question 4). | none |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| tech-047 | Technical | Any open question on which subdomain keeps a retired sandbox's record store: closed, Tools-development sandboxes. |
| tech-046 | Technical | Any open question on which capability corrects or withdraws a packaged innovation outside the maintained reusable set: closed, Innovation packaging (widened). |
| tech-053, tech-054 | Technical | Open questions on how the ontology measure applies to a trial or pattern on a sample application and on which record shows a pattern used in a product: closed. |
| tech-079, pt-075 | Technical | Open question on the reply to the origin team and credit back to Local innovation: closed, Product Team innovation intake. |
| tech-081, mgmt-076 | Technical | Open question on the Technical party of the service-agreements row: closed, Packaging & dissemination through Technical service offering. |
| tech-084, tech-085, tech-096 | Technical | Stay open (P and R items): reserved share size, sandbox upkeep limits, role that confirms a demonstration honestly shows the value. |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| tech-081, mgmt-076 | `mgmt-shared-operations` | Management catalog `contracts/` (new cross-domain contract for the service-agreements row) | Write it, naming `tech:capability/technical-service-offering` as the Technical side and `bss:subdomain/service-catalog-service-levels` as Business Support's side; the Management Team owns what the row exposes. |
| tech-073 | `mgmt-shared-operations` | `tech:journey/shared-vendor-reselection` (graph, stage insert) | Add the exit-decision stage as new stage 3 so that the use of `technology-transfer-experiments` lands on the integration stage (now stage 5). |
| tech-079, pt-075 | `pt-product-evolution` | Product Team journey `pt:journey/local-innovation-sharing` | Remove stages 6 and 7 and reword the outcome (their side of the same decision). |
| tech-045 | `tech-architecture-standards` | `tech:capability/licence-clearance-record-keeping` entry and contract | State that a packaged innovation entering the maintained set needs a record there, like any other component. |
| tech-046 | `tech-architecture-standards` | `tech:capability/component-advisory-and-withdrawal` entry | State that a packaged innovation inside the maintained reusable set is corrected or withdrawn there. |
| tech-054 | `tech-architecture-standards`, `pt-product-development` | `tech:capability/innovation-adoption-register` entry; `pt:capability/architecture-and-framework-selection` | Say that the register is the source the pattern capture reads for use in a product; a shared architecture decision record is an optional supplementary source. |
| tech-053 | `tech-knowledge-engineering` | `ontology-coverage-measurement`, `ontology-consistency-checking` contracts | Replace `tech.undecided.ontology-preservation-measure-not-defined` with `tech.not-ready.ontology-check-missing` where the cause is a sample application. |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| tech-046 | The accountable role for the two new operations is the existing candidate `tech:role/innovation-disseminator`; whether a different role approves a withdrawal is a role question (parked). The new operations are closed (`open: false`) but still need `generate_tools.py`. |
| tech-047 | "Restricted store": what restriction applies is not stated; sandbox record retention periods remain unpublished (policy content, tech-085). Contract `sandbox-upkeep` open questions 2 to 6 stay open. |
| tech-053 | Who runs the ontology check in a Technical Team trial is not decided; the new code `tech.not-ready.ontology-check-missing` is proposed here, not named in the decision. `migration-method-development` contract still uses the retiring code for the case of a method recorded as preserving the ontology. |
| tech-054 | Which capability of Generalization & validation generalizes a pattern (entry open question 2 of `portability-pattern-capture`) is not decided. |
| tech-073 | The stage number depends on Management's insertion; the graph edge cannot be written exactly until it exists. |
| tech-079, pt-075 | The report of an experiment's findings (stage 6 gap of `tech:journey/innovation-intake-and-experiment`) is not decided by this answer; the meaning check with the origin team (`innovation-generalization` open question 2) stays open. Roles on stage 5 of the Technical journey (`tech:role/innovation-generalizer`, `pt:role/innovation-liaison`) were not changed; whether the Technology researcher should be named there is a role question (parked). |
| tech-081, mgmt-076 | The cross-domain contract is written by `mgmt-shared-operations` (the Management Team owns what the row exposes); not written here. Which pair of subdomains is the party for the "service catalog" row is not asked. |
| tech-030 | Placeholders left because no code was proposed: `cross-context-validation` (tooling not in use beyond its origin team), `cross-team-migration-method` (method cannot be ready by the fixed date; see tech-078 for the related late-tooling decision), `practical-experimentation` (researcher not agreed to host: `tech.not-ready.researcher-has-not-agreed-to-host` exists in `errors.md` for `experiment-based-learning` and could be reused if the steward agrees), `sandbox-provisioning` (2 rows, no code named). Tool designs of `adoption-support`, `cross-context-validation`, `cross-team-migration-method` and `research-agenda-setting` were not updated with the newly named codes. |
| tech-031 | The E&I 4 warn operation for a fault in delivery tooling is not applied: the register names `tech-delivery-practices-tooling` first and the operation belongs to its capability. |
| tech-045 | The licence record is kept by `licence-clearance-record-keeping` (Architecture & Standards); only the sentence in this domain's `innovation-packaging` entry and contract was changed. |
