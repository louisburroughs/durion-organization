---
id: mgmt:review/open-register-4/apply-4/tech-ai-agent-engineering
status: draft
owner: tech-ai-agent-engineering
date: 2026-12-11
---

# Apply 4, step 1: AI & Agent Engineering (Technical Team)

Notes from the `tech-ai-agent-engineering` domain agent. Only this domain's files were changed. No check or generator was run (no shell in this pass), so the steward's run must run every check in `CLAUDE.md`.

## Changed

All paths are under `ontologies/technical/` unless stated.

**tech4-046 and tech4-047 (Agent framework evaluation)**
- `knowledge-catalog/contracts/agent-framework-evaluation.md`: licence input now comes from Contract counsel (`bss:role/contract-counsel`, Contract support) only, not Open-source licence advice, carried on a two-way row Automation & agent tooling to Contract support (tech4-046; row still to be drawn). The declined row now reads "judge a licence for any use other than evaluation, judge a vendor's security" (tech4-047). Next step for unclear terms names Contract support. Open question 2 records the decisions; C45 stays parked. Sources added.
- `knowledge-catalog/capabilities/agent-framework-evaluation.md`: Exceptions keep the trial-owner exception (tech4-047), Contract counsel only (tech4-046), personal-data line cites P-78, source added.
- `knowledge-catalog/specifications/agent-framework-evaluation.feature`: header source and scenario wording follow the two decisions.
- `tools/operations/agent-framework-evaluation.yaml`: note on the Contract counsel input updated.

**tech4-052 (security-relevant generator fault referral)**
- New `knowledge-catalog/contracts/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault.md` (cross-domain, MCP tool generation to Security operations & incident response; event `tech:event/generator-fault-notification/security-relevant-finding-referred`; receiving operation `bss:operation/vulnerability-tracking/record-advisory`).
- `knowledge-catalog/contracts/generator-fault-notification.md`, `capabilities/generator-fault-notification.md`, `specifications/generator-fault-notification.feature` (two new scenarios), `tools/operations/generator-fault-notification.yaml` (new `events.emits`; undecided error removed).
- `knowledge-catalog/contracts/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding.md`: open question 2 marked decided.

**tech4-062, option A (stale permission entry in catalog refresh)**
- `knowledge-catalog/contracts/tool-catalog-refresh-in-pipelines.md` (guarantee 5 extended), `capabilities/tool-catalog-refresh-in-pipelines.md`, `specifications/tool-catalog-refresh-in-pipelines.feature` (new scenario "A stale permission entry is reported and gets no tool"), `tools/operations/tool-catalog-refresh-in-pipelines.yaml` (undecided error removed).

**P-26 (tech4-078, Ambiguity detection test)**
- `knowledge-catalog/contracts/ambiguity-detection.md` (input and guarantee 8 name the three seeded kinds: contradiction, rule with no actor, unnamed jurisdiction), `capabilities/ambiguity-detection.md`, `specifications/ambiguity-detection.feature` (new scenario), `tools/operations/ambiguity-detection.yaml`.

**R-07 (tech4-085, method selection for agent tooling)**
- `tools/operations/agent-tooling-from-methods.yaml` (record-method-selection: Agent tooling engineer prepares, Agent methods engineer approves; caller `tech:role/agent-tooling-engineer` added; undecided error removed), `knowledge-catalog/contracts/agent-tooling-from-methods.md`, `capabilities/agent-tooling-from-methods.md`, `specifications/agent-tooling-from-methods.feature` (new scenario).

**R-08 (tech4-086, who receives a model change notice)**
- `knowledge-catalog/contracts/model-provider-watch.md`, `capabilities/model-provider-watch.md`, `specifications/model-provider-watch.feature` (new Scenario Outline "The notice reaches the receiving role by task"), `tools/operations/model-provider-watch.yaml`, `knowledge-catalog/contracts/automation-agent-tooling-to-product-engineering-model-change-notice.md`. The route is unchanged: the notice goes to Product engineering, which passes it on inside the team; the receiving roles are now named by task.

**P-16 (bss4-070, shared vendors list; my agreement)**
- `knowledge-catalog/contracts/model-integration.md`: guarantee 6 adds that Model integration reads nothing from the shared vendors list. Agreed from this side.

**tech4-018 (competency retests)**: `domain-models/competency-questions.md`, flags in this domain's sections replaced by "Retested (fourth open register, 11 December 2026, tech4-018)" lines: tech-agent-method-release-01, tech-generator-fault-01, tech-generator-fault-03, tech-agent-incident-02, tech-agent-incident-03, tech-model-integration-01, tech-model-integration-03, tech-vendor-exit-01, tech-data-disposition-02, tech-agent-framework-01 (one of its two flags), tech-agent-tooling-01, tech-existing-product-agents-01, -04, -05, tech-scouting-01, tech-model-change-01, tech-catalog-first-04, tech-method-development-agents-01, -04, the trail and observability question near the agent-action section, tech-evaltool-01 to -04, tech-mcp-change-uptake-02 (both flags), tech-mcp-change-uptake-03.

## Graph changes needed

Technical graph (`ontologies/technical/knowledge-graph/graph.yaml`):
1. R-07: add `tech:role/agent-tooling-engineer` to the roles of stage 1 of `tech:journey/domain-agent-tooling-release`. Widen `props.role` on the edge `tech:role/agent-tooling-engineer` `relates_to` `tech:capability/agent-tooling-from-methods` to add "prepares the method selection and the evidence of use beyond the origin (R-07)". `owned_by` `tech:role/agent-methods-engineer` stays.
2. tech4-052: add a `Document` node for the new contract `tech:catalog/contract/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault`, with `documented_by` edges following the pattern of the other cross-domain contracts (from `tech:capability/generator-fault-notification`; the Business Support side, `bss:capability/vulnerability-tracking`, if the pattern draws both).
3. tech4-051: no change. The off-boarding engineer is already only on stages 5, 6 and 8 of `tech:journey/off-boarding-automation-release`.
4. R-08, P-26, tech4-046, tech4-047, tech4-062: no graph change.

## Error codes needed

In `ontologies/technical/knowledge-catalog/contracts/errors.md`:
- Retire (no longer cited by this domain's contracts or tool designs): `tech.undecided.generator-fault-security-referral` (tech4-052), `tech.undecided.catalog-refresh-stale-input-handling-not-defined` (tech4-062), `tech.undecided.ambiguity-detection-check-not-defined` (P-26), `tech.undecided.method-tooling-selection-not-defined` (R-07). Older review notes still cite them; the steward should grep before removing.
- Widen: add the new cross-domain contract to "Raised by" of `tech.declined.vulnerability-handling-sits-in-security-operations`.
- Still pending from apply 3 if not done: widening `tech.not-ready.trial-awaits-licence-clearance` to the Contract counsel source.

## Context-map links implied

1. tech4-046: **Automation & agent tooling** (Technical Team, AI & Agent Engineering) to **Contract support** (Business Support Team, Legal), two-way, "unclear licence terms for an evaluation trial; Contract counsel's answer back". In both teams' context maps. No cross-domain contract yet.
2. tech4-052: widen the Technical context-map row "MCP tool generation | Referral of a mapping that grants more than `permissions.yaml` allows, to Security operations & incident response" to "Referral of a security-relevant generator fault (P-14), an over-granting mapping among them, to Security operations & incident response", and its mirror in the Business Support context map. Contract: the new one above.
3. tech4-074: pair 2 (Experimentation & Innovation with AI & Agent Engineering) is not agreed; this domain gives its side only. Pair 4 is already covered by an existing row.

## Other domains' files

- `ontologies/business-support/tools/operations/vulnerability-tracking.yaml` (`bss-data-management-security`): on record-advisory add `consumes` of `tech:event/generator-fault-notification/security-relevant-finding-referred`, `cross_domain_contract` the new contract, counterpart `tech:subdomain/mcp-tool-generation` (tech4-052); and the tech3-039 consumes for the agent-tooling security finding (bss4-031).
- tech4-053, option B: a comment in `ontologies/_templates/tool-operations.yaml` (`tech-knowledge-engineering`, tech4-054) and a check rule in `scripts/validate_tools.py` (`tech-delivery-practices-tooling`). Nothing changed here.
- Run `python3 scripts/generate_tools.py`: callers and error lists changed in agent-tooling-from-methods, generator-fault-notification, tool-catalog-refresh-in-pipelines and ambiguity-detection.
- Run `python3 scripts/generate_catalog_index.py`: one new contract.
- Competency flags at the experimentation sections (about lines 888 and 890) belong to `tech-experimentation-innovation`; not touched.

## W rows done and not done

- **tech4-018:** done for this domain's questions (listed under Changed). Not done: the second flag of tech-agent-framework-01 (licence clearance, waits for the error-code widening above), the tech-mcp-change-uptake-01 flag if it is a separate one, and the two other `ontology-check-failure-effect` flags (about lines 1569 and 1919), which sit in other domains' sections.
- **tech4-017:** nothing of this domain's is TODO in `permissions.yaml` or `access-capabilities.yaml` (the TODO entries are agent-action-observability, learning-effectiveness-review, product-team-innovation-intake and tmlu-record-keeping, none owned here).
- **tech4-026:** not done. The permission-mapping standard goes through standards-proposal drafting, which is `tech-architecture-standards`' capability, and needs the evidence of tech4-094; `tech.not-ready.permission-mapping-standard-not-approved` stays.
- **tech4-001, tech4-004, tech4-010, tech4-012:** settled; nothing to apply.

## Open points

1. C45 stays parked (agent-framework-evaluation open question 2).
2. Possible cross-team conflict, P-16 against Technical AI & Agent Engineering 7: AI & Agent Engineering 7 has Procurement hold every shared model contract; P-16 lets the first team's account stay its own until the vendor is listed. Files: `ontologies/technical/domain-models/decisions-steward-survey.md` and the P-16 row in `open-register-4/BOARD-ANSWERS.md`. It could change a capability's owner (who holds a model contract at first use), so it should go to the steward; needs agreement from `bss-procurement-advice` and `mgmt-shared-operations`.
3. tech4-046 row has no cross-domain contract; one is needed before the trial input is final.
4. `tech.undecided.pipeline-automation-failure-effect-not-defined` is still open (`tech-delivery-practices-tooling`).
5. C-05 masking rule is a privacy policy of Data Management & Security. This domain's sandboxes already bar personal data (P-78); no change made.
6. tech4-094 evidence for P-79 not added (for `research-librarian`).
7. No check was run in this pass.
