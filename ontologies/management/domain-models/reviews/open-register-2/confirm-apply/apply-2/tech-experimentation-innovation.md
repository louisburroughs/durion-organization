---
id: mgmt:review/open-register-2-confirm-apply-2-tech-experimentation-innovation
status: draft
owner: tech-experimentation-innovation
---

# Apply 2, step 1: `tech-experimentation-innovation`

10 December 2026. Carries through, for the Experimentation & Innovation domain only, what touches it in [`../BOARD-ANSWERS.md`](../BOARD-ANSWERS.md) (C-10, C-22 condition, C-27 / J11, C-30 item 4 / J5), [`../ROUND-3-OUTCOME.md`](../ROUND-3-OUTCOME.md) (nothing for this domain) and [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md) (Q-084, Q-111, Q-118, Q-123, Q-126; W-18, W-32, W-56, W-59, W-71). No new capability and no new command is in this domain. No personal data. Nothing invented: where a source names no exact change, it is listed under Open points.

## Changed

**Q-118 / C-10 (trial rule for every technology trial; W-56, W-59)**

- `ontologies/technical/knowledge-catalog/contracts/practical-experimentation.md`: new input "Whether the licence allows evaluation use without signing" (from Vendor and licence assessment, with Open-source licence advice); the vendor and licence assessment input is now conditional; new precondition 6 and guarantee 6 (AI & Agent Engineering 9 extended to every technology trial); error row `tech.undecided.trial-licence-terms-not-defined` replaced by `tech.not-ready.trial-awaits-licence-clearance` and `tech.declined.customer-data-in-early-trial`; "Not promised" no longer lists the trial wait; the `vendor-and-licence-assessment` precedes row's reason reworded; open question 1 marked decided (whether a given licence allows evaluation use stays evidence, E). Sources added.
- `ontologies/technical/knowledge-catalog/specifications/practical-experimentation.feature`: two scenarios added ("A trial starts before the full checks only where the licence allows evaluation use without signing"; "A trial waits for licence clearance where the licence needs someone to sign for Durion"), mirroring Agent framework evaluation's; header "Not covered" updated.
- `ontologies/technical/tools/operations/practical-experimentation.yaml`: `propose-experiment` takes the licence input (conditional), preconditions `[1, 2, 3, 6]`, guarantees `[1, 2, 5, 6]`, errors swap the retired code for the two existing codes; `when_not_to_use` and `open_note` updated.
- `ontologies/technical/knowledge-catalog/capabilities/practical-experimentation.md`: new exceptions (early-trial rule; framework trial recorded in Agent framework evaluation); open question 1 decided; open question 4 settled (AI & Agent Engineering 9). Sources added.
- `ontologies/technical/knowledge-catalog/capabilities/technology-transfer-experiments.md` (Rules, law line): cites the decided rule and the replacement code instead of the retired one.

**Q-126: `experiment-findings-handover-not-agreed` narrowed (W-59)**

- Practical experimentation contract, entry and tool design: the code now covers only findings going to Build-or-buy evaluation (Component sourcing) or to Automation & agent tooling with no context-map row; "which capability records a framework trial" removed from its meaning (settled by AI & Agent Engineering 9). The two rows of my round-1 Proposal are recorded in the entry as a Proposal, not drawn (see Open points).

**Q-126: `validation-in-product-team-sandbox` retired, allowed on the terms of Experimentation & Innovation 14 (W-59)**

- `ontologies/technical/knowledge-catalog/contracts/cross-context-validation.md`: new input "A Product Team's choice to host a validation run"; the sandbox input and precondition 2 now apply to a run in the Technical Team's own sandboxes; guarantee 3 reworded (the Technical Team's validation stays in isolated tools-development sandboxes, never production); new guarantee 10 (a run in a willing Product Team's own product-development sandbox only at its choice, no gate, run by the Product Team, item and checks from Generalization & validation, data under Product Development 15 and Business Support's privacy rules, no pass through `local-innovation-trials`, no step before `innovation-sharing`); the error row with the retired code removed, no replacement; open question 3 decided, leaving the row question. Sources added.
- `ontologies/technical/knowledge-catalog/specifications/cross-context-validation.feature`: third scenario renamed "The Technical Team validates only in its isolated tools-development sandboxes, never in production" (its old wording "only" contradicted the decision; the contract's citation updated); scenario added "A validation run takes place in a Product Team's own sandbox only at that team's choice".
- `ontologies/technical/tools/operations/cross-context-validation.yaml`: `propose-validation-result` gains the Product Team's choice input (`from: open`, no row), the sandbox input becomes conditional, guarantees add 10, the retired code removed; `when_not_to_use` and `open_note` updated.
- `ontologies/technical/knowledge-catalog/capabilities/cross-context-validation.md`: exception rewritten; open question 3 decided. Sources added.

**Q-126 / J5 / C-30 item 4: `migration-method-development-for-mandatory-change` retired (W-32, W-59)**

- `ontologies/technical/knowledge-catalog/contracts/migration-method-development.md`: input "The declared mandatory change and its fixed date" and output "The migration method for a declared mandatory change" removed; new guarantee 6 (Cross-team migration method drafts and supplies the method of a declared change; the trial runs through Technology transfer experiments, Experimentation & Innovation 8); the retired code's row removed and `tech.declined.outside-migration-method-development` widened "or draft the method of a declared mandatory change"; the `tech.undecided.migration-method-route-not-agreed` row removed (it was about the removed input; `errors.md` already lists only Cross-team migration method as raising it); the reported edge `mgmt:capability/mandatory-cross-team-change-coordination` precedes this capability withdrawn (never in a graph); open questions 1 and 3 closed. Sources added.
- `ontologies/technical/knowledge-catalog/specifications/migration-method-development.feature`: the third scenario no longer starts from a declared mandatory change (Given a portability need); scenario added "The method of a declared mandatory change is not drafted here".
- `ontologies/technical/tools/operations/migration-method-development.yaml`: header scope reworded; `propose-migration-method` loses the declared-change input and the two codes, guarantees add 6; `record-migration-method` loses the declared-change output and the retired code, guarantees add 6, now `open: false`; open question 1 reworded.
- `ontologies/technical/knowledge-catalog/capabilities/migration-method-development.md`: where-it-sits, starts-when, exceptions (new: "The method of a declared mandatory change is not drafted here"), used-by and open questions 1, 3 and 6 updated. Sources added.

**Q-123 (W-71)**

- `ontologies/technical/knowledge-catalog/contracts/innovation-packaging.md`: the `tech.declined.packaging-drafts-no-standard-proposal` row now names `tech:capability/standards-proposal-drafting` as the one intake, which does not take a packaged innovation as a request. Source added.

**Q-084 (research partnership; W-18)**

- `ontologies/technical/knowledge-catalog/contracts/research-partnership-coordination.md`: the Management Team's agreement comes from Strategy, by Management Team consensus, recorded in `mgmt:capability/strategic-partnership-planning`; the research agreement from Contract support (signed within the delegated limit or above it by the Management Team; IP assignment on the existing IP row, Legal 16); both on the two-way rows agreed in Q-084 (to be drawn); open questions 2 and 3 updated (what the agreement must settle stays P/E for `bss-legal`). Source added.
- `ontologies/technical/tools/operations/research-partnership-coordination.yaml`: `record-partner-exchange` inputs now `from: bss:subdomain/contract-support` and `from: mgmt:subdomain/strategy`; notes and open questions updated (no request command yet: no rows drawn and no cross-domain contract or event ids).
- `ontologies/technical/knowledge-catalog/capabilities/research-partnership-coordination.md`: open questions 2 (decided) and 3 (decided in part) and the "nothing shared" exception updated; my round-1 cross-team conflict on "running a strategic partner" is recorded as withdrawn. Source added.

Scenarios added in this domain: 4 (practical-experimentation 2, cross-context-validation 1, migration-method-development 1). Checks were not run in this step (no shell in this pass); `validate_catalog.py`, `generate_catalog_index.py --check`, `validate_tools.py` and `generate_tools.py` must run in step 3.

## Graph changes needed

| Graph | Change | Basis |
| --- | --- | --- |
| Technical | `tech:journey/technology-scouting-to-experiment` stage 3 "Licence and vendor check for the trial": remove the `gap` | Q-118; C-10; W-56 |
| Technical | Add `tech:journey/technology-scouting-to-experiment` `uses` `bss:capability/vendor-security-requirements`, `props.stage: 3` (a `uses` edge only; no typed edge from `practical-experimentation` or `agent-framework-evaluation`); the existing `uses` of `bss:capability/vendor-security-requirements-guidance` at stage 3 stays | Q-067; C-27 A; J11 |
| Technical | `tech:journey/innovation-generalization-and-validation` stage 3 "Cross-context validation": remove the `gap` ("Whether validation may use a willing Product Team's own product-development sandbox ... is not decided"). It states exactly the question Q-126 settled and `errors.md` names this gap for the retired code; the sources do not name the gap itself, so the steward confirms | Q-126 (by reading) |
| Management | Remove `mgmt:journey/mandatory-cross-team-change` `uses` `tech:capability/migration-method-development`, `props.stage: 4`; stage 4 keeps `cross-team-migration-method` and `mandatory-change-tooling` | Q-126; J5; C-30 item 4; W-32 |
| Technical | `tech:journey/research-partnership` stage 2 gap: decided by Q-084 (Strategy agrees by Management Team consensus, recorded in `mgmt:capability/strategic-partnership-planning`). The gap can close once the cartographer draws the row (my round-1 note); the stage's roles and any `uses` edge to `strategic-partnership-planning` are not named by a source, so they are listed, not chosen | Q-084 |
| Technical | `tech:journey/research-partnership` stage 3 gap: narrow to "What the research agreement must settle (ownership of results, intellectual property, data sharing) is not defined." (signature is settled by Q-084: Contract support, within the delegated limit, otherwise the Management Team) | Q-084 |

No node is added or removed in this domain; no typed edge.

## Error codes needed (Technical `errors.md`)

| Action | Code | Detail |
| --- | --- | --- |
| Retire | `tech.undecided.trial-licence-terms-not-defined` | Replacement `tech.not-ready.trial-awaits-licence-clearance` (with `tech.declined.customer-data-in-early-trial`); "second confirmation cycle, 10 December 2026" (Q-118, C-10). After this apply no contract table or tool design cites it. Still cited in `ontologies/technical/domain-models/competency-questions.md` line 997 (not a contract or tool design) |
| Widen | `tech.not-ready.trial-awaits-licence-clearance` | Meaning: "An early trial of any technology is asked for and its licence does not allow evaluation use without someone signing for Durion." Raised by: add `tech:catalog/contract/practical-experimentation`. Source: add "AI & Agent Engineering 9, extended to every technology trial (Q-118, C-10)" |
| Widen | `tech.declined.customer-data-in-early-trial` | Meaning: "Customer data is to be used in an early trial of any technology." Raised by: add `tech:catalog/contract/practical-experimentation`. Same source addition |
| Retire | `tech.undecided.validation-in-product-team-sandbox` | No replacement (Q-126; confirmed by The Board). No contract or tool design cites it after this apply |
| Narrow | `tech.undecided.experiment-findings-handover-not-agreed` | Meaning: "Findings are to go to Build-or-buy evaluation (Component sourcing) or to Automation & agent tooling, and no context-map row carries them there; nothing crosses on an assumed link." (drop the framework-trial half, settled by AI & Agent Engineering 9; Q-126) |
| Retire | `tech.undecided.migration-method-development-for-mandatory-change` | Replacement `tech.declined.outside-migration-method-development` (Q-126). Still cited in `competency-questions.md` line 1114 |
| Widen | `tech.declined.outside-migration-method-development` | Meaning: add "or draft the method of a declared mandatory change". Next step: add "Cross-team migration method for the method of a declared mandatory change". Source: add Q-126 and Experimentation & Innovation 8 |

No new code.

## Context-map links implied

| From (team, subdomain) | To (team, subdomain) | Label | Basis |
| --- | --- | --- | --- |
| Technical, Technology research & experiments | Management, Strategy | Technical map: "request for the Management Team's agreement to a research partnership; the agreement, or the refusal with its reason, back", two-way. Management mirror: "a research partnership request from Technology research & experiments; the agreement or refusal back", two-way | Q-084; W-18 |
| Technical, Technology research & experiments | Business Support, Contract support | Technical map: "request for a research agreement with a named partner; the signed agreement, or that none was made, back", two-way. Business Support mirror: "a research agreement request from Technology research & experiments; the signed agreement, or that none was made, back", two-way (`bss-legal` accepts either of my two wordings) | Q-084; W-18 |

Not for drawing now (no source agrees them as rows): the two inside-Technical rows of my round-1 Proposal, "Technology research & experiments | Component sourcing (build or buy) | findings from an experiment on a candidate to buy or build | Out" and "Technology research & experiments | Automation & agent tooling | findings from an experiment on agent tooling | Out". Q-126's consented wording names only the narrowing.

## Other domains' files

| File | Change | Basis |
| --- | --- | --- |
| `ontologies/management/knowledge-graph/graph.yaml` (Management steward) | Remove the stage 4 `uses` edge in the table above | J5; C-30 item 4 |
| `ontologies/management/knowledge-catalog/contracts/service-agreement-management.md` and its tool design (`mgmt-shared-operations`) | Where the C-22 rule (an existing service agreement changes at once when a service standard changes) is written, state the condition The Board attached: "a changed service standard does not make a Technical Team method or tooling binding on a team unless that method or tooling is itself an approved standard" (Experimentation & Innovation 8; Architecture & Standards 14). I do not name a guarantee number: the C-22 wording is not yet in that file | C-22 A |
| `ontologies/business-support/knowledge-catalog/contracts/service-level-definition.md` (`bss-service-management`) | Where Q-111's provisional level is written, keep the folded-in condition: a provisional level describes the service offered and never makes a Technical Team method or tooling binding on a team | Q-111 |
| `ontologies/technical/domain-models/competency-questions.md` lines 997 and 1114 (main session; not a catalog file) | Reword the two questions' gap lines to the decided rule and flag them for a retest | Q-118; Q-126 |

## Open points

1. **Evidence (E), Q-118:** whether a given licence allows evaluation use without anyone signing for Durion turns on the licence text and its governing law: US state contract law (state unknown) and, for Canada, provincial law. Not in the RAG.
2. **Experiment findings rows:** `experiment-findings-handover-not-agreed` stays open until the two inside-Technical rows are agreed by `tech-architecture-standards` and `tech-ai-agent-engineering` as rows; then it retires.
3. **Row for a validation run in a Product Team's sandbox:** no source names the context-map row that carries the item to, and the run's outcome back from, a willing Product Team (the existing "innovations discovered locally" row runs the other way). Needs `pt-product-evolution` and `pt-product-development`.
4. **`pt:journey/mandatory-change-implementation` stage 3** still uses `tech:capability/migration-method-development` for the method of a declared change; after Q-126 that method comes from Cross-team migration method. No source names a change to that stage; for `pt-management` (it changes a journey's stage, so it would go to the steward).
5. **Research partnership:** no cross-domain contract and no event ids exist for the two Q-084 rows, so no request command is designed yet; what the research agreement must settle stays P and E for `bss-legal`; `tech.undecided.research-agreement-terms-not-defined` keeps its full meaning (narrowing it was my round-1 suggestion, not part of any consented wording).
6. **Still P for this domain (unchanged):** `sandbox-data-rules-not-stated`, `topic-selection-outside-agreed-agenda`, `sandbox-upkeep-limits-not-set`, `validation-contexts-not-defined`.
7. **Role questions (R), parked with Management open question 13:** who holds the Technology researcher, Innovation generalizer and Portability method steward roles.
