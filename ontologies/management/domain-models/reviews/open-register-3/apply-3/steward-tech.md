---
id: mgmt:review/open-register-3-apply-3-steward-tech
status: draft
owner: knowledge-steward (Technical Team)
---

# Apply 3, step 2: Technical Team steward

Sources: `APPLY-3.md`, `FINAL-SET.md`, `BOARD-ANSWERS.md`, `REVISIT.md` and the seven `tech-*` notes in this folder (and the rows other agents addressed to Technical files). Nothing was invented. No context-map table and no generated file was edited (capability, role and journey maps, `index.md`, `permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`, diagrams, agents).

## Applied

### 1. `ontologies/technical/knowledge-catalog/contracts/errors.md`

- Intro paragraph added for the third open register.
- **Added (5):** `tech.declined.data-not-allowed-in-sandbox` (P-78; 13 contracts), `tech.declined.upkeep-outside-unattended-limits` (P-76), `tech.not-ready.validation-contexts-too-few` (P-70), `tech.declined.resubmission-without-response-to-reasons` (tech3-046), `tech.undecided.availability-for-cover-or-redeployment-not-defined` (tech3-038).
- **Retired (7), rows kept, replacement and source given:** `tech.undecided.validation-contexts-not-defined`, `tech.undecided.topic-selection-outside-agreed-agenda`, `tech.undecided.artifact-personal-data-handling-not-defined`, `tech.undecided.standard-proposal-resubmission-after-decline`, `tech.undecided.approved-backup-requirements-route-to-practice`, `tech.undecided.long-unselected-not-defined`, `tech.undecided.training-purchase-limit-not-set`. For each, grep found no contract table, tool-design `errors` list or specification in any team that cites it; the only mentions left are narrative ("no longer raised", "replaces") and competency questions, which the retirement rule allows.
- **Narrowed (12):** `ambiguity-detection-check-not-defined`, `method-tooling-selection-not-defined`, `catalog-refresh-stale-input-handling-not-defined`, `generator-fault-security-referral`, `sandbox-data-rules-not-stated`, `sandbox-upkeep-limits-not-set`, `sandbox-record-retention-period`, `migration-method-route-not-agreed`, `member-does-not-agree-to-hand-over`, `readiness-review-conduct-not-defined`, `mentor-sufficiency-not-defined`, `tech.not-found.no-escalated-issue` (the board's answer is dropped: E-0).
- **Widened:** `tech.not-ready.trial-awaits-licence-clearance` (R-52), `tech.declined.outside-reverse-engineer-existing-product` (P-69), `tech.declined.escalation-outcome-not-the-teams-decision` (E-2, E-3); raised-by widened for `tech.declined.vulnerability-handling-sits-in-security-operations`, `tech.not-ready.rule-correction-method-not-approved` and `tech.declined.outside-ontology-rule-correction-method`.
- **Reworded:** `tech.not-ready.transfer-selection-not-received` (tech3-041), `tech.not-ready.mandatory-change-tooling-late` (mgmt3-040 B). The retired TMLU negotiation row carries a note that its Governance and Board route is superseded by E-0.
- **Kept:** `tech.undecided.mandatory-change-tooling-route` (mgmt3-040 settles only the late-notice row) and `tech.undecided.allocation-hand-over-to-payroll-not-defined` (contract and event not written, tech3-040).
- **Completeness check:** every `tech.*` code cited by a contract, specification or tool design in any team's files is now defined (grep over `ontologies/`; before the change five were missing).

### 2. Rows addressed to Technical files

- `contracts/rule-correctness-review-method.md`, `capabilities/rule-correctness-review-method.md`, `tools/operations/rule-correctness-review-method.yaml` (row from `pt-product-ontology`, P-61): the selection criteria are written (a signal, high risk, or 12 months, draft); the outcome is the Product Team's review entry in the rule's Domain Decision Record (its contract, guarantee 10); the two `pt.undecided.rule-review-*` rows and error entries are removed and open questions 1 and 2 closed.
- `tools/operations/tmlu-record-keeping.yaml` (row from `mgmt-human-resources`, tech3-015): `hand-over-tmlu-original` now consumes `mgmt:event/termination-decision/case-start-notified` on `mgmt:catalog/contract/employment-separation-to-tech-responsibilities-tmlus-case-start-notice` (counterpart `mgmt:subdomain/employment-separation`).
- `domain-models/competency-questions.md`: 14 questions that cite a narrowed or retired code carry a retest flag (tech3-018; the owning agents retest).
- Already done by the domain agents and checked: the replacement of `standard-proposal-resubmission-after-decline` in Technical and Management files; `hiring-within-corporate-procedures.yaml` consumes the three hire-outcome events (A7); `escalation-to-management.yaml` has no `record-board-referral` or `record-board-answer`; the Management files that named them were changed.

### 3. Graph `ontologies/technical/knowledge-graph/graph.yaml` (`validate_graphs.py`: 0 errors)

- Journey stages: `mcp-generator-release` stage 3 (tech3-025: Standards proposer out, Security risk architect contributes); `off-boarding-automation-release` stages 5, 6, 8 (R-46); `technical-standard-proposal` stage 1 (gap removed, `uses` `standards-proposal-drafting`, tech3-026); `ontology-method-development` stage 8 (gap removed, stage note, two `uses` edges, tech3-024; the validator accepted the second `uses` edge between each pair, so the fallback was not needed); `talent-practice-review` stage 2 (R-48); `delivery-tooling-fault-response` stage 3 (R-45); `innovation-generalization-and-validation` stage 3 (gap removed, tech3-021); `research-partnership` stage 2 (gap removed) and stage 3 (gap narrowed), tech3-022 and tech3-023; `unselected-ready-member` stage 1 (gap removed, P-80); `external-training-and-certification` stage 3 (gap removed, P-82).
- `unresolved-issue-escalation`: outcome rewritten to E-0 to E-3; stage 3 renamed "Decision by the Management Team" with its gap narrowed to R-20; stage 4 renamed "Recording and carrying out of the Management Team's decision" and `uses` `escalation-to-management` at stage 4; `tech:role/consensus-facilitator` description extended. tech3-027 not applied (below).
- New edges: `monitoring-tooling-provision` `relates_to` `bss:subdomain/security-operations-incident-response` (tech3-028); R-51, R-47, R-52, R-50, R-28 and R-54 `relates_to` edges; `pt:capability/member-exchange` `precedes` `tech:capability/member-transfer-handover` (tech3-029); `tech:capability/transfer-candidate-availability` `parallel_with` `mgmt:capability/product-team-rebuilding` (tech3-030).
- Three new `Document` nodes with `documented_by` from their subdomain: `tech:contract/advancement-transfer-pathways-to-product-portfolio-management-members-available-for-forming-or-rebuilding`, `tech:contract/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method`, `tech:contract/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding`.
- No new role node was needed.

### 4. Domain map

`domain-models/domain-map.md`: the "Consensus decisions & escalation" row now carries the path of E-0 to E-3 and cites `open-register-3/REVISIT.md`; a decision row records it and what it supersedes; the old hiring-route row is annotated; open points added (hiring after direction, Guide 8 `human:<id>` parked under Knowledge Engineering, which Management subdomain receives an escalated matter).

### 5. Decisions

`domain-models/decisions-steward-survey.md`: new section "The third open register (10 December 2026)" with E-0 to E-3 (and what they supersede), 14 role rows, 20 policy and evidence rows, and 22 consent rows.

## Not applied, and why

- **tech3-027** (new stage 4 for referral to the board through Governance): superseded by E-0 (a team never sends a matter to The Board). FINAL-SET section 9, point 11 lists it for The Board; the Board's confirmation should treat it as superseded.
- **mgmt3-035 / A2** (edge `mcp-tool-catalog-generation` `requires` `mgmt:capability/standards-publication-and-versioning`): both options have every consent and none is recorded as chosen, so no edge was drawn.
- **Edges from `tech:role/...` for R-53** and any new role node: R-53 says no new role.
- **Journey gap "mentor measure" in `tech:journey/mentor-capacity`** (P-81): that journey has no gap; nothing to remove.
- **`tech.undecided.sandbox-data-rules-not-stated` in `ontology-coverage-measurement`, `ontology-freshness-measurement` and `architecture-demonstration`** (contract tables and tool designs): left citing the narrowed code. Whether a product's ontology entering a sandbox is public or non-personal data (still undecided) or other data (declined by P-78) is a design choice for `tech-knowledge-engineering` and `tech-architecture-standards`, not stated in the notes.
- **`team-work-planning` and `team-risk-reporting`** (late-notice wording after mgmt3-040 B): the note offers an example wording only and names no exact change; left to `tech-team-management`.
- **`pt:capability/member-exchange` edge, R-28 and R-54 role edges** are in the Technical graph because the notes place them there; the convention elsewhere is that an edge sits in its source's graph. If the Product Team and Management stewards also add them, remove the duplicate from one graph.
- **`generate_tools.py`, `generate_catalog_index.py`, `generate_capability_maps.py`, `generate_agents.py`**: not run (generated files). The checks report them stale (see below).

## Checks

- `validate_graphs.py`: 0 errors (two warnings, both in the Management graph).
- `validate_catalog.py`: 11 errors, all Product Team error codes (`pt.*` not defined: for the Product Team steward). No Technical error.
- `validate_tools.py`: 40 errors. One is Technical: `tech:operation/agent-action-observability/refer-security-relevant-finding` uses the verb "refer", which the command-verb rule does not allow (approve, decline, dispose, hand-over, issue, propose, publish, record, request, withdraw). The operation id is already in the generated `permissions.yaml` and `access-capabilities.yaml` (written by `tech-delivery-practices-tooling`), so renaming it (for example `hand-over-security-relevant-finding`) needs `generate_tools.py` and a decision on the id; not changed here. The others are Product Team and Management error codes, a Product Team operation over the sentence limit, and permissions missing from generated Management, Product Team and Technical files (run `generate_tools.py`).
- Stale generated files, to regenerate by the main session: Technical `contracts/index.md` and `index.md`; Technical `permissions.yaml` and `access-capabilities.yaml` (the two board permissions drop out; new operations); role, journey and capability maps; four agents (`tech-team-management`, `mgmt-team-management`, `bss-team-management`, `bss-coaching-advice`; the Technical domain map changed).

## Still open

1. **Hiring after direction:** nothing says what happens if the team still cannot agree after the Management Team's direction on a hiring decision (open in the escalation contract, the hiring contract, member selection and consensus decision-making).
2. **Section 9 points that touch this team:** tech3-021, tech3-025 (stage and role changes for The Board to confirm); R-28 against "read, not reported"; R-49 against the AI-autonomous mode of `business-decision-traceability`; R-52 against "evaluation makes no licence judgement" and against Open-source licence advice; P-78 against conflict A6 (public data and non-personal artifacts); P-80 (the finding lapses and the wait counts after the same 12 months); E-2 against reserved matters; R-41 asked for the Product Team and applied to the Technical Team; A9 (whether a Technical member may move into the Management Team).
3. **R-48:** whether the Reward and retention specialist stays on stage 2 of `talent-practice-review` (kept).
4. **R-46** applies only to `off-boarding-automation-release` here; the Management journey `certification-and-external-audit` stage 5 and `architecture-decision-recording` stage 3 are the owners' to settle.
5. **Contracts not written:** research partnership rows to Strategy and Contract support (tech3-013); the escalated-matter and Management Team decision contract (tech3-015; it replaces the board contracts that are no longer wanted); profit-share allocation event `tech:event/profit-share-allocation/bonus-allocations-agreed` (tech3-040); contracts for the late-notice row and the Q-085 finding row (no events); no Technical operation asks for emergency access (R-32) or `request-screening` and `request-training` (bss3-028: `member-selection` is a binding entry with no tool design).
6. **Evidence:** P-69, P-71, P-72, P-74, P-78 and P-79 are marked "needs evidence" in FINAL-SET; no research note was added; state and provincial law waits on E-01 (parked). The monthly spending cap (P-76), the record kinds beyond write-ups and agent logs (P-71), how "20% of planned research capacity" is measured (P-75) and which three of the six ambiguity kinds must always be found (P-84) are not given.
7. **No-row points:** which Management subdomain receives an escalated matter (stays Governance until the maps change); the hand-over to a Product Team's Membership & hiring; how check definitions reach Reliability & observability practices (no row, no code since `approved-backup-requirements-route-to-practice` retired); the corporate adoption into the register (R-28) has no row.
8. **Guide 8** step 2 and the `human:<id>` wording (R2-4.3, A4) need Standards; the three proposals of mgmt3-063 and the permission-mapping standard of P-79 are not drafted.
9. **Tool-design TODOs** (tech3-017) and the personal-data flag review (tech3-020) are not done; competency questions flagged for retest are not retested (tech3-018).
