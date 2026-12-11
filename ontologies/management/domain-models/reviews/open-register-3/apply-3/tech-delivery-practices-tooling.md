---
id: mgmt:review/open-register-3-apply/tech-delivery-practices-tooling
status: draft
owner: Technical Team (Delivery Practices & Tooling)
---

# Apply 3: tech-delivery-practices-tooling

Items that touch this domain: mgmt3-040 and conflict A1 (with its duplicate tech3-033), tech3-028, tech3-035, tech3-042, tech3-043, pt3-043.4, mgmt3-050 (T); tech3-010, tech3-011, tech3-012, tech3-016, tech3-017 (W); R-45 (tech3-068) and R-50 (tech3-073; another domain's capability); P-14 (bss3-061, the test for a security-relevant finding). Escalation (E-0 to E-3): no catalog entry, specification, contract or tool design in this domain sends a matter to Governance or The Board, or records a board referral, so nothing changes here for the escalation path.

Checks were **not run**: this agent has no shell. The steward should run `generate_tools.py`, `validate_tools.py`, `validate_catalog.py` and `generate_catalog_index.py --check` after the apply.

## Changed

| File (under `ontologies/technical/`) | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/contracts/backup-and-recovery-practice.md` | Input "approved requirements" now names the drawn row from Standards (context map line 303); error row `tech.undecided.approved-backup-requirements-route-to-practice` removed; open question 4 partly closed (the check-definitions route from Technical standards stays open); source added | tech3-010 |
| `tools/operations/backup-and-recovery-practice.yaml` | Code removed from `propose-backup-recovery-practice` errors; input notes and `open_note` name the drawn row; open question reworded | tech3-010 |
| `knowledge-catalog/capabilities/backup-and-recovery-practice.md` | Open question 4 updated the same way | tech3-010 |
| `knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md` | `carries` and "Context-map link realized" widened to "pipeline tooling, CI checks and release practice; lessons from release incidents back", two-way; 9 Exposed rows added (documentation and permissions checks, component inventory tooling, catalog refresh step, mandatory change tooling, release and roll-back practice and tooling, contract compatibility checks, OpenAPI generation tooling, permissions file tooling), each citing its capability contract and event; `graph_nodes`, sources and Links extended; open question 1 closed | tech3-011 |
| `knowledge-catalog/specifications/openapi-specification-generation.feature` | Scenario for guarantee 6 (release reaches a Product Team only through DevOps on the pipeline tooling row) | tech3-012 |
| `knowledge-catalog/specifications/permissions-file-tooling.feature` | Same scenario, for guarantee 6 | tech3-012 |
| `knowledge-catalog/specifications/contract-compatibility-checking.feature` | Scenario for guarantee 6 (an incompatible change is a finding the team weighs; the team sets blocking; non-conformance only under an approved standard) | tech3-012 |
| `knowledge-catalog/specifications/monitoring-tooling-provision.feature` | Two scenarios for guarantee 10 (finding sent once to Security operations; a doubtful finding is sent), using P-14's tests | tech3-012, P-14 |
| `knowledge-catalog/specifications/release-and-roll-back-practice.feature` | Scenario: an accepted practice reaches DevOps on the widened row | tech3-012 |
| `knowledge-catalog/contracts/openapi-specification-generation.md`, `permissions-file-tooling.md`, `contract-compatibility-checking.md` | Guarantee 6 now cites its new scenario instead of "no scenario states it" | tech3-012 |
| `knowledge-catalog/contracts/monitoring-tooling-provision.md` | Guarantee 10 cites its scenarios and P-14's tests (replacing "What counts as security-relevant is not recorded"); the finding output names the graph edge of tech3-028; source added | tech3-012, tech3-028, P-14 |
| `tools/operations/monitoring-tooling-provision.yaml` | `issue-fault-warning` finding output comment and the open question cite P-14 and tech3-028 | P-14, tech3-028, tech3-035 |
| `knowledge-catalog/contracts/agent-action-observability.md` | New output "A security-relevant finding about recommended observability or monitoring tooling" (Q-085 row only, not the Automation & agent tooling row); new guarantee 9 with P-14's tests; source added | tech3-035, P-14 |
| `knowledge-catalog/specifications/agent-action-observability.feature` | Scenario for guarantee 9 | tech3-035 |
| `tools/operations/agent-action-observability.yaml` | New operation `refer-security-relevant-finding` (command, Observability tooling engineer, AI with a person, approval before effect, guarantee 9, `tech.not-found.agent-observability-tooling-not-found`), `open: true` | tech3-035 |
| `tools/permissions.yaml` | New described permission `tech:permission/agent-action-observability/refer-security-relevant-finding`, placed after `list-agent-observability-tooling` (the generator's order); description written for `mandatory-change-tooling/issue-fault-warning` (was TODO) | tech3-035, tech3-017 |
| `tools/access-capabilities.yaml` | New permission added to the described bundle `tech:access/agent-observability-tooling-stewardship`; the TODO bundle with the duplicate id `tech:access/mandatory-change-tooling` (only `issue-fault-warning`) removed and its permission merged into the described bundle of the same id, label and description widened | tech3-035, tech3-017 |
| `knowledge-catalog/contracts/observability-pattern-adoption.md` | New output: a security-relevant finding about tooling it recommends; while `tech.undecided.observability-tooling-split` is open it recommends none, so nothing is sent; source added | tech3-035 |
| `tools/operations/observability-pattern-adoption.yaml` | Open question: no operation sends a finding until the split is settled | tech3-035 |
| `knowledge-catalog/contracts/mandatory-change-tooling.md` | New input "What gives way" from Shared services management on the two-way late-notice row; guarantee 9, the `mandatory-change-tooling-late` error row and open questions 7 and 9 reworded (the notice leaves from CI/CD practices & pipeline tooling, not "on the same row as for a late method"); source added | mgmt3-040 B, A1, tech3-016 |
| `tools/operations/mandatory-change-tooling.yaml` | Input "What gives way" (conditional, input fact, no event) on `propose-change-tooling`; `issue-late-tooling-notice` purpose reworded; open question replaced | mgmt3-040 B, A1, tech3-016 |
| `knowledge-catalog/capabilities/mandatory-change-tooling.md` | Settled paragraph and open questions 8 and 9 reworded to the same route | mgmt3-040 B, tech3-016 |
| `knowledge-catalog/specifications/mandatory-change-tooling.feature` | Scenario "told when the tooling will be late" reworded; new scenario "What gives way comes back to CI/CD practices & pipeline tooling" | mgmt3-040 B, tech3-016 |
| `knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change.md` | Late-tooling error row reworded to the separate two-way late-notice row; new open question 5; source added | mgmt3-040 B, A1 |
| `tools/operations/pipeline-tooling-provision.yaml` | Stale open question on the CI-checks contract replaced; note that the Pipeline tooling engineer warns adopters (R-45) | tech3-011, R-45 |

## Graph changes needed

| Change | Exact ids | Source |
| --- | --- | --- |
| Stage 3 ("Warning of adopters") of `tech:journey/delivery-tooling-fault-response`: remove `tech:role/innovation-disseminator`; roles become `tech:role/pipeline-tooling-engineer`, `tech:role/observability-tooling-engineer`, `tech:role/api-contract-steward` (whichever supplied the faulty tooling warns its adopters) | journey node, graph line about 3640 | R-45 (tech3-068) |
| New edge `tech:capability/monitoring-tooling-provision` `relates_to` `bss:subdomain/security-operations-incident-response`, `props.role: "destination of a security-relevant finding about recommended observability or monitoring tooling, once, for vulnerability tracking"`, `basis: "open-register-2 ROUND-2-OUTCOME Q-085; open-register-3 tech3-028"` | as stated | tech3-028 |
| No new role node is needed. | | |

## Error codes needed

| Code | Action | Source |
| --- | --- | --- |
| `tech.undecided.approved-backup-requirements-route-to-practice` | **Retire**, no replacement. No contract table or tool design in this domain cites it now (removed from `backup-and-recovery-practice` contract and tool design). It is still mentioned in `decisions-steward-survey.md` and `competency-questions.md`, which are not contract tables or tool designs. The check-definitions route it also covered has no row and now no code (see Open points) | tech3-010 |
| `tech.not-ready.mandatory-change-tooling-late` | **Reword** (narrow the route wording): "...Shared services management has been told from CI/CD practices & pipeline tooling on the two-way late-notice row, which brings what gives way back; ..." in place of "on the same row as for a late method" (errors.md line 1185) | mgmt3-040 B, A1 |
| `tech.undecided.catalog-refresh-stale-input-handling-not-defined` | **Narrow** to stale permission entries (owned by `tech-ai-agent-engineering`'s `tool-catalog-refresh-in-pipelines`; this agent consented) | tech3-042 |
| `tech.undecided.migration-method-route-not-agreed` | **Narrow**: drop the clause on the declared change (owned by `tech-experimentation-innovation`; this agent consented) | tech3-043 |
| `tech.undecided.mandatory-change-tooling-route` | **Keep** unchanged: mgmt3-040 settles only the late-notice row; how the declared change and the method reach CI/CD practices & pipeline tooling still has no row | mgmt3-040 |
| No new code | `refer-security-relevant-finding` uses the existing `tech.not-found.agent-observability-tooling-not-found` | tech3-035 |

## Context-map links implied

| From (team, subdomain) | To (team, subdomain) | Label | Source |
| --- | --- | --- | --- |
| Technical, CI/CD practices & pipeline tooling | Management, Shared services management | Two-way: "Notice that tooling for a mandatory change cannot be ready by the fixed date; what gives way back (the date, never one set by law; the scope; or teams proceeding with their own method or proof), decided by the Management Team by consensus (C-16)". Replaces the Technical row at line 295 (now Project management, one-way); the Management mirror at line 460 names this sending subdomain and becomes two-way. A late method stays on the existing Technology portability & migration methods row (Technical line 279) | mgmt3-040 option B, A1, tech3-033 |
| None new for tech3-028 or tech3-035: both ride on the existing Q-085 finding row (Technical line 252) | | | |

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/management/tools/operations/mandatory-cross-team-change-coordination.yaml`, `record-what-gives-way` outputs (line 251 to 254) | Add a separate output "What gives way" to `tech:subdomain/ci-cd-practices-pipeline-tooling` (note: when the notice was about the tooling, on the two-way late-notice row, mgmt3-040 B), and drop "And to CI/CD practices & pipeline tooling when the notice was about the tooling" from the note of the output to Technology portability & migration methods | `mgmt-shared-operations` |
| Same file, `record-readiness-notice` (line 189) | Wording "on the context-map row ..." can stay; the row now starts in CI/CD practices & pipeline tooling for tooling (no change needed beyond confirming) | `mgmt-shared-operations` |
| `ontologies/technical/knowledge-catalog/contracts/team-work-planning.md` line 59, `capabilities/team-work-planning.md` line 77, `specifications/team-work-planning.feature` (scenario on a mandatory change), and `contracts/team-risk-reporting.md` line 65 | They send the late notice from Team work planning (Project management) on the Technical row at line 295. Under mgmt3-040 option B that row starts in CI/CD practices & pipeline tooling; Project management's own notice for the method or tooling work it plans needs rewording (for example: the tooling notice goes from CI/CD practices & pipeline tooling, the method notice from Technology portability & migration methods; Project management replans) | `tech-team-management` |
| `ontologies/technical/knowledge-catalog/contracts/errors.md` lines 793, 371/374 and 1185; line 1026 retirement | As in Error codes needed | Technical steward |
| `ontologies/technical/tools/lexicon.yaml` | Regenerate (`generate_tools.py`) for the new operation; never hand-edit | Technical steward |
| `ontologies/product-team/...` `api-documentation` mode reason and the retired PT code of pt3-043.4 | Reword the mode reason to "generated from the implementation metadata and checked against the contracts"; retire the code | `pt-product-ontology`, `pt-product-development` |

## Collisions with points to confirm

- None of the section 9 points (R-16, R-17, R-13, R-27, R-03, E-2 against reserved matters, CLAUDE.md wording) touches this domain's files.
- R-45 changes the roles of a journey stage (stage 3 of `delivery-tooling-fault-response`). FINAL-SET section 9 point 11 does not list it among the stage or role changes The Board confirms; if such role changes need confirmation as tech3-025's did, add it there.

## Open points

1. **API contract tooling has no fault-warning operation.** R-45 names the API contract steward as the role that warns adopters of faulty contract tooling, but `contract-compatibility-checking.yaml` and `openapi-specification-generation.yaml` say no operation warns teams, and stage 3 of the journey `uses` only `pipeline-tooling-provision` and `monitoring-tooling-provision`. No source names the operation or a stage 3 `uses` edge for an API tooling capability, so none was added.
2. **Edge for Agent action observability.** tech3-035 makes Agent action observability send findings on the Q-085 row, but names no graph edge. Whether it gets a `relates_to` edge to `bss:subdomain/security-operations-incident-response` shaped like tech3-028's is not decided (noted in the new operation's `open_note`). Needs agreement from `bss-data-management-security`.
3. **Check definitions route.** With `approved-backup-requirements-route-to-practice` retired, no row and no code covers check definitions reaching Reliability & observability practices from Technical standards (`backup-and-recovery-practice` input and open question 4). Needs `tech-architecture-standards`.
4. **No cross-domain contract** realizes the two-way late-notice row (mgmt3-040) or the Q-085 finding row; "What gives way" and both findings are input or output facts, not events.
5. **mgmt3-050 condition** (contract tooling reads emitters from the operations files, never from the id prefix) names no capability or file; it was not written into `contract-compatibility-checking`. It bears on `validate_tools.py` and any future contract tooling.
6. **tech3-017** in this domain: the permission and the access bundle for `mandatory-change-tooling/issue-fault-warning` are now described; the other TODO descriptions in the Technical tool files belong to other domains.
7. **Role mismatch seen, not changed:** `release-and-roll-back-practice` has the Pipeline tooling engineer accept a practice (role *Proposed*), while the role map lists the Reliability practice engineer as a contributor; nothing in this register settles it.
8. **Journey `hands_to`** of `delivery-tooling-fault-response` says "Security incident response (Business Support) if the fault has a security effect"; Q-085 and P-14 send a finding to Security operations & incident response for vulnerability tracking. Wording only; for the Technical steward to check.
