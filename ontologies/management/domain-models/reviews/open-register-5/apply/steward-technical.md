---
id: mgmt:review/open-register-5/apply/steward-technical
status: draft
owner: knowledge-steward
date: 2026-12-11
---

# Apply 5, step 2: steward for the Technical Team

Read: the brief in `APPLY.md`, all 30 notes in `apply/`, and the W rows in `README.md`. Only `ontologies/technical/` was changed. `python3 scripts/validate_graphs.py`: 4 graph files, 0 errors, 0 warnings. `scripts/generate_agents.py` was run once after the sweep (it rewrote the 29 agents and `.claude/README.md`). Nothing was committed.

## Applied

**1. `knowledge-catalog/contracts/errors.md`** (new paragraph in the header; rows edited in place).
- Added (1): `tech.not-ready.release-practice-reliability-input-not-given` (tech5-063; wording from the contract row and the tool design).
- Retired (4), row kept, marked "retired", with replacement and "fifth open register, 11 December 2026". A search of `ontologies/` found no contract table and no tool design `errors` list in any team citing them; only "no longer raised" prose, competency questions and review notes remain:
  - `tech.undecided.pipeline-automation-failure-effect-not-defined`, replaced by `tech.declined.outside-pipeline-automation` (tech5-061);
  - `tech.undecided.capacity-usage-metrics-tooling-split`, no replacement (tech5-062);
  - `tech.undecided.migration-method-route-not-agreed`, no replacement (tech5-014; the three routes are drawn);
  - `tech.undecided.tmlu-record-retention-period`, no replacement (P-24; disposal stops on `tech.not-ready.tmlu-retention-period-not-passed`).
- Widened or reworded (rows kept):
  - `outside-pipeline-automation` (meaning, tech5-061); `outside-agent-framework-evaluation`, `trial-awaits-licence-clearance`, `customer-data-in-early-trial` (new licence-terms contracts, tech5-023);
  - `data-not-allowed-in-sandbox` (public data about a person stays out; public data that relates to no person may enter; P-21, marked needs evidence);
  - `mandatory-change-not-declared` (replacement vendor request, new contract, tech5-032); `outside-cross-team-migration-method` (new contract); `scouted-work-share-used-up` (policy added);
  - `vulnerability-handling-sits-in-security-operations` (tech5-064 contract); `outside-semantic-model-registration` (meaning and contract, tech5-059);
  - `outside-shared-model-fault-notification` (label in prose only; code kept);
  - `escalated-issue-resolved-in-team` (reworded) and `no-escalated-issue` (widened) with the escalated-matters contract (tech5-038);
  - five hand-over codes get the Management hand-over contract and "tech5-045" (`member-declined-move`, `hand-over-content-not-agreed-by-member`, `member-not-selected-by-receiving-team`, `member-not-taking-part-in-hand-over`, `hand-over-content-not-defined`).
- Retired codes the notes asked to keep, and why: `tech.undecided.development-plan-and-first-tmlu-relation` and `tech.undecided.advancement-decision-not-defined` are still cited by Team Management contracts and `tools/operations/tmlu-review.yaml`; `registered-model-versioning-not-defined` and `permission-mapping-standard-not-approved` stay until Standards approves.

**2. Other domains' files (steward rows, exact file and change)**
- `domain-models/competency-questions.md`: the answer of the shared-model question now says "Shared model notification" (earlier label named). tech-knowledge-engineering row.
- `domain-models/domain-map.md`: parked line on C11 now records the settlement (tech5-044: requests are in `tools/operations/member-selection.yaml`). tech-team-management row.
- `domain-models/README.md`: lists the `standards-proposals/` folder (tech5-052). The folder already existed with five files: `contract-template.md`, `error-scheme.md`, `graph-node-and-edge-types.md` (all `proposed`), `guide-8-and-versioning.md` (`proposed`) and `permission-mapping.md` (front matter `draft`, not `proposed`). Confirmed as the place for Standards proposals; the folder was named by the main session or `tech-architecture-standards`, not by a source, so The Board has not named it.

**3. Graph (`knowledge-graph/graph.yaml`)**
- Seven new `Document` nodes (contract, cross-domain) with `documented_by` edges from the sending subdomain; both subdomains for the two Technical-to-Technical contracts (tech5-031, tech5-032):
  - `advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over` (tech5-045);
  - `api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding` (tech5-064);
  - `automation-agent-tooling-to-contract-support-unclear-licence-terms` and `technology-research-experiments-to-contract-support-unclear-licence-terms` (tech5-023);
  - `shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry` (tech5-059);
  - `technical-standards-to-reliability-observability-practices-backup-and-recovery-check-definitions` (tech5-031);
  - `technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request` (tech5-032).
- New Rule node `tech:policy/scouted-work-share-of-planned-research`, `governed_by` from `research-agenda-setting` and `team-work-planning` (tech5-040).
- `tech:capability/shared-model-fault-notification`: label "Shared model notification" and the new description (tech5-060 B). Id unchanged.
- `tech:capability/observability-pattern-adoption`: description reworded (tech5-025, tech4-061).
- `tech:role/capability-assessor` `relates_to` `tech:capability/mentor-capacity-monitoring` (R-08, evidence that a proposed Mentor is not in development).
- `tech:role/membership-coordinator` `relates_to` `bss:capability/team-usage-reporting` (R-01; gives the member count). Tech side of bss5-070.
- `bss5-028`: `documented_by` edges from `tech:subdomain/membership-hiring` (two BSS contracts: screened candidates; hiring-practice training), `tech:subdomain/consensus-decisions-escalation` (consensus facilitation) and `tech:subdomain/team-budget-profit-share-allocation` (usage reports) to the four `bss:contract/...-to-tech-...` nodes.
- Already in the graph, nothing to add: `tech:capability/recommendation-and-adoption-register` `relates_to` `mgmt:subdomain/workplace-technology-support` (mgmt5-084); `mentor-capacity-monitoring` `owned_by` `talent-pathway-steward` (R-08 first edge). No new role node was needed (all role answers name existing roles).

**4. W rows with no owning agent: two-boards sweep (tech5-084, steward check)**
- `domain-map.md` (line 89 and 145 prose, and the "earlier route" clause), `capabilities/research-agenda-setting.md` (open item on failed consensus) and `errors.md` (two retired or narrowed rows): "sends it to The Board" for a human-team step now reads "the board of directors". Decision citations "(The Board, ...)" are kept.
- Grep check over `ontologies/technical/` (md, yaml, feature) for "to The Board" and similar: nothing left except decision citations and the agent-team text in `domain-models/reviews/` and the older review notes (records, not live files).
- `context-map.md` prose: only decision citations; no change.
- No glossary fix was addressed to the Technical steward. The Technical `glossary.md` has no "direction" wording to change (mgmt5-082 is Management's).

**5. Stray files:** none found in the Technical catalog or tools folders (`*.tmp-unused`, `*.orig`, `*~`).

## Not applied (with reason)

- **R-09 edge** `tech:role/tmlu-steward` to a capability, and the R-08 edge for `tech:role/consensus-facilitator`: no source names the capability (`tech-talent-development` marks Responsibility allocation as its reading). Left to `tech-team-management` or The Board.
- **Edge `documented_by` for the new Business Support contract `advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over`**: it is not yet a node in the Business Support graph (Business Support steward runs in parallel). The Technical sender edge is for me to add once the node exists.
- **Mirror edges** from `bss:subdomain/contract-support`, `bss:subdomain/security-operations-incident-response`, `mgmt:subdomain/membership-hiring`, `pt:subdomain/catalog-stewardship-change-control` to the new Technical contracts: those graphs belong to the other stewards.
- **`standards-proposals/*.md` status to `approved`**: the record of Standards' decision on mgmt5-023, 024, 025 does not exist yet (`mgmt-shared-operations` writes it into the Management domain map). `permission-mapping.md` still waits for the evidence row tech5-076.
- **`ontologies/_templates/contract.md`, `_templates/errors.md`, `_templates/tool-operations.yaml`, `_schemas/README.md`, `scripts/validate_tools.py`, `scripts/generate_tools.py`**: outside `ontologies/technical/`; main session (tech5-015, tech5-016, mgmt5-039).
- **Rows addressed to domain agents for Stage 2** (tool designs and contracts of Technical, Management, Business Support and Product Team): not mine. Technical-file rows among them, listed for the Technical agents: `backup-and-recovery-practice.md` input row (tech-delivery-practices-tooling); `team-work-planning` contract and capability, guarantee 11 and open question 9 (tech-team-management, tech5-040); `build-or-buy-evaluation` yaml and contract (tech-architecture-standards); `recommendation-and-adoption-register.yaml` (tech-architecture-standards, mgmt5-080); `responsibility-cover-planning.yaml` emits entry (tech-team-management); `member-selection.yaml` emits (tech-team-management); `contract-compatibility-checking.yaml` fault-warning event id (tech-delivery-practices-tooling, pt5-030); `reverse-engineer-existing-product` and `sandbox-provisioning` inputs (pt5-059, bss5-041); `automation-agent-tooling-to-contract-support...` event for Contract counsel's answer (bss-legal); `placed-person-admission.yaml` note on the date employment ended (mgmt-human-resources).
- **Competency-question retests** (tech5-012, tech5-013): the domain agents retest; the steward does not judge the answers. `tech-vendor-reselection-04` still cites the retired migration-route code and needs a retest flag from `tech-experimentation-innovation`. The other three retired codes are cited only in older answer lines kept as history.

## Still open

1. Which capability the R-09 role (TMLU steward) and the R-08 Consensus facilitator role attach to (see above).
2. Competency lines for the four codes retired here still cite them in history; the owning agents flag them.
3. `tech.not-ready.release-practice-reliability-input-not-given`: the contract text says "new", and the `release-and-roll-back-practice` tool design cites it; `generate_tools.py` and the eight checks are for the main session.
4. P-21 and P-24 stay "needs evidence" (US federal and Canadian federal law; E-03 keeps states parked); the code rows say so.
5. The new Technical contracts need `generate_catalog_index.py` (index) from the main session; I did not run it.
6. `permission-mapping.md` has front matter `status: draft`; the other four say `proposed`. Standards or `tech-architecture-standards` to align.
