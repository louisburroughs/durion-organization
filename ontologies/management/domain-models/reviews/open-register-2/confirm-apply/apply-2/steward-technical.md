---
id: mgmt:review/open-register-2-confirm-apply-2-steward-technical
status: draft
owner: knowledge-steward (Technical Team)
---

# Apply 2, step 2: the Technical steward (10 December 2026)

Read: `APPLY-2.md`, `BOARD-ANSWERS.md` (with "Asked during the apply", C-32), the three outcome files, and the seven `tech-*.md` notes in this folder (other teams' notes were searched for rows addressed to Technical files). Only `ontologies/technical/` was edited, plus this note. No context map, generated file or other team's file was touched. Nothing invented.

## Applied

1. **`knowledge-catalog/contracts/errors.md`**
   - Retired 17 codes (row kept, status `retired`, replacement and "second confirmation cycle, 10 December 2026" in the decision column). A grep over contract tables and tool-design `errors` lists in every team found no remaining citation (prose mentions only): `rule-proposal-method-receiver-not-agreed`, `standards-consultation-before-submission`, `billing-integration-release-not-approved` (replaced by `component-release-not-approved`), `documentation-check-rejection-effect-not-defined`, `compatibility-failure-effect-not-defined`, `api-contract-tooling-route-to-teams`, `release-practice-route-to-devops`, `agent-activity-route-to-security-monitoring`, `trial-licence-terms-not-defined` (replaced by `trial-awaits-licence-clearance`), `validation-in-product-team-sandbox`, `migration-method-development-for-mandatory-change` (replaced by `outside-migration-method-development`), `guideline-retirement-drafting-not-defined`, `ontology-method-change-notice-not-defined`, `reverse-engineering-run-by-technical-team-not-agreed`, `availability-outside-receiving-teams`, `hand-over-outside-receiving-teams`, `tmlu-negotiation-not-concluded` (replaced by `tmlu-not-agreed-by-team`).
   - Added `tech.not-ready.method-version-not-trialled`.
   - Widened: `trial-awaits-licence-clearance`, `customer-data-in-early-trial`, `tmlu-not-agreed-by-team`, `no-escalated-issue`, `outside-migration-method-development`, `member-not-selected-by-receiving-team`; "raised by" of `no-shared-vendor-selected`, `integration-is-provided-not-run`, `billing-integration-checks-before-release`, `billing-integration-release-uptake`.
   - Narrowed: `agent-tooling-notice-without-corrected-version`, `experiment-findings-handover-not-agreed`, `mandatory-change-tooling-route`.
   - A paragraph at the head of the file lists all of this.
2. **Other domains' files (rows naming exact file and change):** `tools/operations/profit-share-allocation.yaml` (the `consumes` entry for `bss:event/profit-participation-calculation/profit-participation-issued` on `record-allocation-proposal`; the input note and open question reworded; the Business Support contract exists) and `knowledge-catalog/contracts/profit-share-allocation.md` (input row and open question 6), from `bss-financial-advisory`'s notes. Other rows addressed to Technical files (`rule-proposal-for-stewards.yaml`, `documentation-and-permissions-checks`, `tool-catalog-refresh-in-pipelines`, `security-policy-incorporation`) had already been changed by the Technical agents in step 1.
3. **Graph (`knowledge-graph/graph.yaml`):**
   - Removed `tech:capability/mcp-tool-catalog-generation` `precedes` `tech:capability/security-policy-incorporation` (C-30 item 3, Q-119 B); no `requires` drawn.
   - `tech:journey/mcp-generator-release` stage 3: added `uses` `mcp-tool-catalog-generation` (stage 3), removed `uses` `security-policy-incorporation`; the `uses` of `bss:capability/security-policy-and-standards` stays.
   - `tech:journey/technology-scouting-to-experiment` stage 3: added `uses` `bss:capability/vendor-security-requirements` (C-27; `uses` only); removed the stage 3 `gap` (Q-118, C-10, W-56).
   - Added `tech:capability/tmlu-record-keeping` `precedes` `mgmt:capability/tmlu-procedure-stewardship`, with the merged props text of Q-038 (W-23). The `pt:` and `bss:` edges are their stewards'.
4. **C-32** (The Board's answer on a hire: direction, the team still reaches consensus): added to `escalation-to-management` guarantee 11, its "Closed" open question, the spec header, a new scenario and the first scenario's wording, the entry and `record-board-answer`'s tool design. C-02 stands for every other matter. No other Technical file had to change: the 5 December hiring rule is already in the hiring files.
5. **Decisions:** new section "The second open register: questions left by the carry-through (10 December 2026)" in `ontologies/technical/domain-models/decisions-steward-survey.md` (14 rows for The Board's answers incl. C-32; 24 rows for round-2 and round-3 items).
6. **Competency questions** (`domain-models/competency-questions.md`): 14 retest-flag lines added after the questions that cite a retired code, each stating the decided answer. The four rewordings the notes ask for (lines 997, 1114, 1773, 2332) were done as flags, not by rewriting the recorded test results, because the question has not been retested.

Checks: `validate_graphs.py` 0 errors, 0 warnings. `validate_catalog.py` and `validate_tools.py` report no error in a Technical file. The remaining errors there are other teams' codes and the generated permission files below.

## Not applied

- **Journey stages with no Board answer or consent behind the exact change:**
  - `tech:journey/innovation-generalization-and-validation` stage 3 gap (willing Product Team's sandbox): the question Q-126 settled, but no source names the gap. Proposed by `tech-experimentation-innovation`, "steward confirms".
  - `tech:journey/research-partnership` stage 2 and 3 gaps (Q-084): stage 2 closes once the row is drawn; the stage 3 wording is the agent's Proposal; stage roles and a `uses` edge to `strategic-partnership-planning` are not named.
  - `tech:journey/ontology-method-development` stage 8 gap: the wording is `tech-knowledge-engineering`'s suggestion; no `uses` edge is named.
  - `tech:journey/unresolved-issue-escalation`: a stage for the board's answer (`tech-team-management`): no source names the exact change.
  - `tech:journey/mcp-generator-release` stage 3: whether `tech:role/standards-proposer` leaves the roles, and whether the stage name changes: no source names it. Roles unchanged.
  - Stage-1 gaps of `tech:journey/technical-standard-proposal` and `mgmt:journey/standard-retirement` naming `standards-proposal-drafting` as the intake: not named by a source.
- **Graph, candidate edges:** `monitoring-tooling-provision` `relates_to` `bss:subdomain/security-operations-incident-response` (Q-085 names the row, not an edge); edges between `member-transfer-handover` and `pt:capability/member-exchange`, and `transfer-candidate-availability` and `mgmt:capability/product-team-rebuilding`; `mcp-tool-catalog-generation` `requires` a Standards capability (parked, two names not agreed).
- **Codes:** `tech.undecided.approved-backup-requirements-route-to-practice` stays: it is retired only once the cartographer confirms the row Standards to Reliability & observability practices, and `backup-and-recovery-practice` (contract row, tool design) still cites it. `tech.undecided.catalog-refresh-stale-input-handling-not-defined`: no source says narrow or retire. `tech.undecided.migration-method-route-not-agreed` and `tech.undecided.member-does-not-agree-to-hand-over`: no source retires or narrows them.
- **`release-practice-route-to-devops`** is retired on the condition that the cartographer widens the row label "pipeline tooling, CI checks" to "pipeline tooling, CI checks and release practice" (not yet done when this was written). If the cartographer does not draw it, revert the row to `draft`.
- **Contract text of a code for a third raiser:** `agent-conducted-practitioner-interviews` was left raising `agent-interview-method-not-piloted`; `method-version-not-trialled` lists only two raisers.
- Other agents' rows with no exact change: `membership-change-handling` ("no agreed move"), the cross-domain contract `ci-cd-practices-pipeline-tooling-to-devops-...-ci-checks` (add the other tools), `innovation-packaging` wording done by its agent.
- Context-map rows (all in the notes' "Context-map links implied") are the cartographer's. Roles are parked (Management open question 13).

## Left for the main session

- `python3 scripts/generate_tools.py` (new permissions `escalation-to-management/record-board-answer` and `standards-proposal-drafting/record-standard-request`; the removed `standard-billing-integration/publish-integration-release`), `generate_catalog_index.py`, `generate_capability_maps.py` (the graph changed).
- The Product Team's `billing-integration-operation.yaml` consumed event id (Product steward) so the old `tech:event/standard-billing-integration/...` warning clears.

## For The Board

1. Whether the Technical Team's `agent-interview-method-not-piloted` stays beside `method-version-not-trialled`, or retires in its favour (tech-ai-agent-engineering open point 1).
2. Q-122 event form: the specific event `component-maintenance-and-release/billing-integration-released` was applied; the other consented form (consume `component-release-published` filtered to the component) was not. Confirm.
3. Whether the two inside-Technical findings rows (Technology research & experiments to Component sourcing and to Automation & agent tooling) are agreed, so that `experiment-findings-handover-not-agreed` can retire.
4. Q-004 left: `standards-publication-and-guidance` precondition 2, when a proposal may be shown, is still open.
