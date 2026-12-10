---
id: mgmt:review/open-register-2-confirm-apply-2-tech-delivery-practices-tooling
status: draft
owner: tech-delivery-practices-tooling
---

# Apply 2, step 1: tech-delivery-practices-tooling (10 December 2026)

Delivery Practices & Tooling only: CI/CD practices & pipeline tooling, Reliability & observability practices, API documentation & contract tooling. Sources used: `BOARD-ANSWERS.md` (C-16; the confirmation of round 2 and round 3 consent), `ROUND-2-OUTCOME.md` (Q-006, Q-085, Q-126; work items W-09, W-36, W-59), this agent's round-1 and round-2 files. No item of `ROUND-3-OUTCOME.md` touches this domain. No new capability and no new command (C-06) falls in this domain. Nothing was run: this agent has no shell, so `validate_catalog.py`, `validate_tools.py`, `generate_tools.py` and `generate_catalog_index.py` are for the steward or the main session.

## Changed

| File (under `ontologies/technical/`) | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/capabilities/documentation-and-permissions-checks.md` | Open question 2 closed and reworded as in the round-1 file (a rejection is a finding the team weighs; the team sets whether it blocks; non-conformance only where an approved standard requires the check; `pt.declined.blocking-check-failed` where it blocks); the `pt.undecided.ci-rejection-of-stale-documentation` mention removed; "Ends when" and "Not settled" lines updated; source added | Q-006, W-36 |
| `knowledge-catalog/contracts/documentation-and-permissions-checks.md` | New guarantee 9 (the rule above); error row `tech.undecided.documentation-check-rejection-effect-not-defined` removed; "Not promised", two "Not `requires`" reasons and open question 2 updated; source added | Q-006, W-36, W-59 |
| `knowledge-catalog/specifications/documentation-and-permissions-checks.feature` | New scenario "A rejection is a finding the team weighs, and blocks only where the team or an approved standard makes it blocking"; header "Not covered" no longer lists it; source added | Q-006 |
| `tools/operations/documentation-and-permissions-checks.yaml` | `check-documentation-and-permissions`: code removed from `errors`, guarantee 9 added, `when_not_to_use` and `open_note` reworded; file open question reworded as settled | Q-006, W-36 |
| `knowledge-catalog/capabilities/contract-compatibility-checking.md` | Open question 3 closed on the Technical side (same reading as Q-006); "Not settled" line removed; source added. `pt.undecided.incompatible-contract-change` noted as the Product Team's, not retired | Q-126, W-59 |
| `knowledge-catalog/contracts/contract-compatibility-checking.md` | New guarantee 6; error row `tech.undecided.compatibility-failure-effect-not-defined` removed; "Not promised", one edge reason and open question 3 updated; source added | Q-126, W-59 |
| `knowledge-catalog/specifications/contract-compatibility-checking.feature` | Header comment: no longer lists what follows an incompatible change as undecided (no new scenario) | Q-126 |
| `tools/operations/contract-compatibility-checking.yaml` | `check-contract-versions`: code removed, guarantee 6 added, `when_not_to_use` and `open_note` reworded | Q-126, W-59 |
| `knowledge-catalog/capabilities/openapi-specification-generation.md` | Open question 1 closed (tech2-032 extended: only the row "pipeline tooling, CI checks" to DevOps); settled bullet added; sources added | Q-126 (tech2-032 extended), W-59 |
| `knowledge-catalog/contracts/openapi-specification-generation.md` | New guarantee 6 (the route); output row, precondition 2, Links and open question 1 updated; error row `tech.undecided.api-contract-tooling-route-to-teams` removed; sources added | same |
| `knowledge-catalog/specifications/openapi-specification-generation.feature` | Header comment: route no longer listed as undecided | same |
| `tools/operations/openapi-specification-generation.yaml` | `publish-openapi-generation-tooling`: code removed, new output to `tech:subdomain/ci-cd-practices-pipeline-tooling`, guarantee 6, `when_not_to_use`, `open_note`; `issue-openapi-document`: input `from: "open"` becomes `pt:subdomain/devops`; file open question reworded | same |
| `knowledge-catalog/capabilities/permissions-file-tooling.md` | Open question 1 closed for Product Teams (Business Support route, open question 6, stays open); settled bullet added; sources added | same |
| `knowledge-catalog/contracts/permissions-file-tooling.md` | New guarantee 6; output row, precondition 2, Links and open question 1 updated; error row for the code removed; sources added | same |
| `knowledge-catalog/specifications/permissions-file-tooling.feature` | Header comment: route no longer listed as undecided | same |
| `tools/operations/permissions-file-tooling.yaml` | `publish-permissions-file-tooling`: code removed, new output to `tech:subdomain/ci-cd-practices-pipeline-tooling`, guarantee 6, `when_not_to_use`, `open_note`; `check-permissions-file`: input `from: "open"` becomes `pt:subdomain/devops`; file open question reworded | same |
| `knowledge-catalog/capabilities/agent-action-observability.md` | Open question 2: route closed (each holder's own observability, published security-event format, nothing forwarded at run time); sources added | Q-126 (with tech-076; still holds under Q-085 A) |
| `knowledge-catalog/contracts/agent-action-observability.md` | Export output row and guarantee 8 state the route and that nothing is forwarded at run time; error row `tech.undecided.agent-activity-route-to-security-monitoring` removed; edge reason, Links (now names the inward row and the Q-085 finding row) and open question 2 updated; sources added | Q-126, Q-085 |
| `tools/operations/agent-action-observability.yaml` | `approve-agent-observability-tooling`: code removed, `open_note` extended; file open question reworded | Q-126 |
| `knowledge-catalog/contracts/monitoring-tooling-provision.md` | New output "A security-relevant finding about recommended observability or monitoring tooling" to Security operations & incident response, once, for vulnerability tracking; new guarantee 10 (finding about tooling, never run-time events); sources added | Q-085 A (this agent gave the agreement Experimentation & Innovation 5 names), W-09 |
| `knowledge-catalog/capabilities/monitoring-tooling-provision.md` | Exception bullet for the finding; sources added | Q-085 |
| `tools/operations/monitoring-tooling-provision.yaml` | `issue-fault-warning`: new output to `bss:subdomain/security-operations-incident-response`, guarantee 10, `when_to_use` extended; file open question added (no event, no cross-domain contract for the row) | Q-085 |
| `knowledge-catalog/contracts/release-and-roll-back-practice.md` | Practice output now to DevOps on the row widened to "pipeline tooling, CI checks and release practice"; guarantee 3 reworded; error row `tech.undecided.release-practice-route-to-devops` removed; open question 2 closed; source added | Q-126, W-59 |
| `knowledge-catalog/capabilities/release-and-roll-back-practice.md` | Open question 2 closed; source added | same |
| `knowledge-catalog/specifications/release-and-roll-back-practice.feature` | Header comment updated (no new scenario) | same |
| `tools/operations/release-and-roll-back-practice.yaml` | `publish-release-practice`: practice output `to: "open"` becomes `pt:subdomain/devops`, code removed, `when_to_use` and `open_note` reworded; file open question reworded | same |
| `knowledge-catalog/contracts/mandatory-change-tooling.md` | Guarantee 9 and the late-tooling error row: the Management Team decides by consensus what gives way (date, never one set by law; scope; or teams proceed with their own method or proof); `mandatory-change-tooling-route` error row and open question 4 marked narrowed to the inward half; new open question 9 (closed, C-16); sources added | C-16; Q-126 |
| `knowledge-catalog/capabilities/mandatory-change-tooling.md` | Open question 4 notes the narrowing; new open question 9 (C-16) | same |
| `tools/operations/mandatory-change-tooling.yaml` | `issue-late-tooling-notice` `when_not_to_use` names the C-16 outcome; `propose-change-tooling` input note names the narrowed code; file open question added (no operation takes in what gives way) | same |

Not changed, and why: `backup-and-recovery-practice` keeps `tech.undecided.approved-backup-requirements-route-to-practice`, because Q-126 retires it only "once the cartographer confirms the row Standards to Reliability & observability practices", and neither the Technical nor the Management context map has that row today (see Context-map links and Other domains' files).

## Graph changes needed

None required by a source. One candidate, for the Technical steward to apply only if it agrees it is implied (Q-085 names the row, not an edge): `tech:capability/monitoring-tooling-provision` `relates_to` `bss:subdomain/security-operations-incident-response`, `props.role: "destination of a security-relevant finding about the offered tooling, once, for vulnerability tracking"`, `basis: "open-register-2 ROUND-2-OUTCOME Q-085"` (the same shape as the existing edge at Technical `graph.yaml` line 25453). No journey stage of this domain changes.

## Error codes needed

Technical `contracts/errors.md` (steward; no contract table or tool-design `errors` list in this domain cites them after this apply; prose "no longer raised" mentions remain):

| Code | Action | Basis |
| --- | --- | --- |
| `tech.undecided.documentation-check-rejection-effect-not-defined` | Retire, no replacement (where it blocks, the Product Team's `pt.declined.blocking-check-failed`) | Q-006, W-36 |
| `tech.undecided.compatibility-failure-effect-not-defined` | Retire, no replacement | Q-126, W-59 |
| `tech.undecided.api-contract-tooling-route-to-teams` | Retire, no replacement (tech2-032 extended) | Q-126, W-59 |
| `tech.undecided.release-practice-route-to-devops` | Retire, no replacement, once the cartographer has widened the row label (below) | Q-126, W-59 |
| `tech.undecided.agent-activity-route-to-security-monitoring` | Retire, no replacement | Q-126 (tech-076), W-59 |
| `tech.undecided.mandatory-change-tooling-route` | Narrow the meaning to the inward half: "The declared change or the method is to reach CI/CD practices & pipeline tooling and no agreed context-map link carries it." (drop "or the tooling is to reach the Product Teams") | Q-126, W-59 |
| `tech.undecided.approved-backup-requirements-route-to-practice` | Keep until the cartographer confirms or draws the Standards row; then retire, no replacement | Q-126 |

Still cited outside this domain's files: `tool-catalog-refresh-in-pipelines` (contract open question 3, entry line 112) cites `pt.undecided.ci-rejection-of-stale-documentation` in prose; that capability is `tech-ai-agent-engineering`'s (Q-006). Technical `competency-questions.md` lines 974, 1958, 2177 and 2556 cite codes retired above and need the retest flag (mgmt-099 rule; steward).

## Context-map links implied

| From (team, subdomain) | To (team, subdomain) | Label | Basis |
| --- | --- | --- | --- |
| Technical, Reliability & observability practices | Business Support, Security operations & incident response | "A security-relevant finding about recommended observability or monitoring tooling, once, for vulnerability tracking" (out to the team; both maps) | Q-085 A, W-09 |
| Technical, CI/CD practices & pipeline tooling | Product Team, DevOps | Widen the existing two-way row label "pipeline tooling, CI checks" to "pipeline tooling, CI checks and release practice" (Technical `context-map.md` line 200; Product Team `context-map.md` line 372 mirror) | Q-126 |
| Management, Standards | Technical, Reliability & observability practices | "The approved backup and recovery requirements in force, for a revision" (into the Technical Team). Confirm or draw; if drawn, the steward applies the conditional row under Other domains' files | Q-126 (tech2-030; `mgmt-shared-operations` and `tech-architecture-standards` can live with it) |

## Other domains' files

| File | Change | Condition |
| --- | --- | --- |
| `ontologies/technical/knowledge-catalog/contracts/backup-and-recovery-practice.md` (this domain's; for the Technical steward) | Remove the error row at line 100 (`tech.undecided.approved-backup-requirements-route-to-practice`); name the drawn row in the input from `mgmt:subdomain/standards`; mark entry open question 4 closed (Q-126) | Only if the cartographer draws or confirms the Standards to Reliability & observability practices row |
| `ontologies/technical/tools/operations/backup-and-recovery-practice.yaml` line 62 | Remove the same code from `errors` | Same |
| `ontologies/technical/knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md` (this domain's cross-domain contract) | Not changed here: its Exposed table still lists only the dependency watch tooling; adding the documentation checks, the compatibility check, OpenAPI generation, permissions file tooling and release practice is work for the next apply, not named by a source | none |
| Product Team `pt:catalog/contract/api-documentation` open question 3; `pt:catalog/contract/release-planning-and-rollback` open question 5 | Close from the Product Team side, citing Q-126 (route only on "pipeline tooling, CI checks (and release practice)") | `pt-product-ontology` / `pt-product-development`; not named by the source as a change |

## Open points

1. **C-16, the outcome's route.** `mgmt-shared-operations`' `record-what-gives-way` sends the outcome "to the Technical Team" without a subdomain or row; no input is designed in `mandatory-change-tooling`. Also: its `record-readiness-notice` takes the notice from `tech:subdomain/ci-cd-practices-pipeline-tooling` (our `issue-late-tooling-notice` outputs to `mgmt:subdomain/shared-services-management`), while the Technical context map row at line 290 carries the late notice from Project management. The cartographer or `tech-team-management` should say which Technical subdomain the row starts in.
2. `pt.undecided.incompatible-contract-change` (Product Team) asks the same question the Technical code did; Q-126 does not retire it. For `pt-product-ontology`.
3. Guarantees 6 (openapi, permissions, compatibility) and 10 (monitoring) and the widened release-practice route have no scenario yet.
4. What counts as security-relevant for monitoring tooling stays policy content (Q-082 P, kept with Management open question 13).
5. Which other capabilities of Reliability & observability practices (Observability pattern adoption, Agent action observability) also send findings on the Q-085 row is not stated; only `monitoring-tooling-provision` was given the output.
