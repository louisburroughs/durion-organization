---
id: mgmt:domain-model/review/open-register-2/confirm-apply/tech-knowledge-engineering
status: draft
owner: Management Team (Governance)
---

# Confirmations of 10 December 2026, Step 2: `tech-knowledge-engineering`

Source: [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md), read with [`../LEFT-OPEN.md`](../LEFT-OPEN.md), [`BRIEF.md`](BRIEF.md) and the four Step 1 lists (mainly [`lists-technical.md`](lists-technical.md); [`lists-business-support.md`](lists-business-support.md) list 1b row 66 and list 3 name this domain once each). This domain's capabilities are those `part_of` Ontology engineering methods, Shared semantic model registry, Practitioner research methods, Specification & contract methods and Ontology quality & validation tooling. Paths below are under `ontologies/technical/` unless stated. Every catalog file changed keeps `status: draft` and gains `ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 15)` or `(point 16)` in its sources (specifications in a `# decisions:` line; tool designs in an `open_note` or open question). No shell was available, so `validate_catalog.py`, `validate_tools.py` and `generate_tools.py` were not run.

Points 1, 2, 3, 5, 9, 10, 13, 19 and 20 touch no file of this domain (founder-role hiring, TMLU originals, the budget-check invariant, the hold notice, funding requests, delivery risk, Business Support People enablement, Technical Team Management 8, fraud findings). Point 14 (a): this domain's files no longer cite `bss.undecided.data-catalog-format` (checked by search: only Business Support's `data-catalog-maintenance` contract and tool design do); nothing to change here. Point 7 (not in this step's list, but named for this agent in `LEFT-OPEN.md`): the existing row from Knowledge acquisition & practitioner research carries the pilot decision; `research-method-piloting` already reads it from `pt:capability/team-decision-record` (tech2-048) and names no other row, so no file changes.

## Changed

| Point | File | What changed |
| --- | --- | --- |
| 15 | `knowledge-catalog/contracts/product-ontology-guideline-drafting.md` | Error row for `tech.undecided.standards-consultation-before-submission` removed. Precondition 5 (number kept) now records the settlement: Product Teams' ontology stewards are heard before a guideline change goes to Standards, through the Technical Team's proposal, which records their comments, with no separate Standards consultation (Product Ontology 18; Shared Operations 2); the hearing sits in `tech:capability/standards-proposal-drafting` (its precondition 6, guarantee 8, code `tech.not-ready.binding-teams-not-heard`, tech2-034), after this capability hands the approved change over. Open question 2 closed the same way. Sources gain Product Ontology 18, Shared Operations 2, tech2-034 and CONFIRMATIONS point 15 |
| 15 | `knowledge-catalog/capabilities/product-ontology-guideline-drafting.md` | New Exceptions bullet "Product Teams' ontology stewards are heard before the change goes to Standards" (same basis); the "Not settled" bullet on hearing removed; open question 2 closed and names the replacement code in the submitting capability. Sources updated |
| 15 | `knowledge-catalog/specifications/product-ontology-guideline-drafting.feature` | Header only: `# decisions:` line added (hearing in `standards-proposal-drafting`, so no scenario here); "Not covered" no longer lists the submitting capability or the hearing. No scenario added or changed |
| 15 | `tools/operations/product-ontology-guideline-drafting.yaml` | `hand-over-guideline-change`: `tech.undecided.standards-consultation-before-submission` removed from `errors`; precondition 5 removed from its `preconditions` (now `[1, 4]`); `when_to_use` / `when_not_to_use` say the hearing happens in `standards-proposal-drafting`; `open: false` with an `open_note` naming the decisions. File header comment and the second open question reworded to "settled" |
| 16 | `knowledge-catalog/contracts/ontology-coverage-measurement.md` | Error row for `tech.undecided.coverage-meaning-not-agreed` removed (guarantee 7 already states both meanings, Experimentation & Innovation 9); "Not promised" no longer lists the meaning of coverage; open question 1 says the code is no longer raised and only what the definition holds stays open |
| 16 | `tools/operations/ontology-coverage-measurement.yaml` | `record-coverage-measurement`: `tech.undecided.coverage-meaning-not-agreed` removed from `errors`; `open_note` and the secondary-mode open question reworded (meaning settled; definition content open) |
| 16 | `knowledge-catalog/contracts/ontology-practice-assessment.md` | Precondition 4 now asks only for agreed quality criteria (coverage meaning settled); guarantee 4 no longer cites the code; error row removed; open question 2 narrowed to quality criteria |
| 16 | `knowledge-catalog/capabilities/ontology-practice-assessment.md` | "Not settled" bullet and open question 2 narrowed to quality criteria; coverage meaning stated as settled (Experimentation & Innovation 9) |
| 16 | `knowledge-catalog/specifications/ontology-practice-assessment.feature` | Header only: decisions line gains Experimentation & Innovation 9 and CONFIRMATIONS point 16; "Not covered" no longer lists what coverage means |
| 16 | `tools/operations/ontology-practice-assessment.yaml` | `propose-assessment`: code removed from `errors`; `when_not_to_use` and `open_note` reworded |
| 16 | `knowledge-catalog/contracts/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md` | Cross-domain: error row for the code removed; Exposed row and Shared meaning row state that coverage covers domain coverage and guide 6 completeness (the Shared meaning row now points to the Technical glossary's draft "Coverage measurement"); open question 3 updated |
| 16 | `knowledge-catalog/contracts/pipeline-ontology-checks.md` | Error row for the code removed; new open question 7 records it as settled |
| 16 | `knowledge-catalog/capabilities/pipeline-ontology-checks.md` | New Exceptions bullet "What a coverage check states"; the "Not settled" bullet narrowed to what the coverage definition holds |
| 16 | `tools/operations/pipeline-ontology-checks.yaml` | `publish-pipeline-ontology-checks`: code removed from `errors`; `open_note` reworded |

## Graph changes needed

None.

## Error codes needed

Point 16, steward's matches confirmed by this agent (owning agent `tech-knowledge-engineering` in `lists-technical.md`). Mark each row retired under the mgmt-099 rule; flag the competency questions that cite it for retest.

| Code | Decision | Retire / replacement | Still cited outside record files after this pass |
| --- | --- | --- | --- |
| `tech.undecided.coverage-meaning-not-agreed` | Experimentation & Innovation 9 (coverage states domain coverage and guide 6 completeness) | retire; replacement none (the condition no longer arises) | none. Competency question near line 1509 of `domain-models/competency-questions.md` to flag |
| `tech.undecided.ontology-check-findings-sharing-not-defined` | Knowledge Engineering 9 | retire; replacement `tech.declined.outside-ontology-coverage-measurement` / `tech.declined.outside-ontology-consistency-checking` already used where a team has not chosen to share | none |
| `tech.undecided.consistency-results-sharing-not-defined` | Knowledge Engineering 9 | retire; replacement as above | none |
| `tech.undecided.coverage-results-sharing-not-defined` | Knowledge Engineering 9 | retire; replacement as above | none |
| `tech.undecided.adr-practice-overlap-not-settled` | Knowledge Engineering 10 | retire; replacement none. Co-owned: needs `tech-architecture-standards`' confirmation too | none |
| `tech.undecided.ontology-method-to-agent-methods-handoff-not-defined` | Knowledge Engineering 11 ('method revised' message on the existing row) | retire; replacement none | only a prose mention in `knowledge-catalog/contracts/agent-led-domain-research.md` line 70 (`tech-ai-agent-engineering`'s file; it already says the code is no longer raised). Competency question near line 2009 to flag |
| `tech.undecided.pilot-records-holder-not-defined` | Knowledge Engineering 7 | retire; replacement none | none |
| `tech.undecided.stale-entry-release-effect-not-decided` | Knowledge Engineering 2 | retire; replacement none | none |

Point 15 (list 2):

| Code | Action |
| --- | --- |
| `tech.undecided.standards-consultation-before-submission` | No longer cited by `product-ontology-guideline-drafting` (this domain's share). The replacement the decision names is `tech.not-ready.binding-teams-not-heard` (tech2-034, Shared Operations 2, Product Ontology 18), raised in `standards-proposal-drafting`, where the hearing sits; this capability hands over before the hearing, so it raises no code for it. Retire once `tech-architecture-standards` has carried the same through its three capabilities (`ai-agent-standards-proposal`, `backup-and-recovery-requirements-proposal`, `standards-publication-and-guidance`). Competency question near line 2601 to flag |

Doubtful codes owned by this agent: all four stay open (the steward's reading is confirmed).

| Code | Why it stays |
| --- | --- |
| `tech.undecided.ontology-method-change-notice-not-defined` | Knowledge Engineering 11 covers only the message to Domain agent methods, not notice to Product Teams that use a revised or retired method. Still cited by `domain-modeling-and-context-mapping-method` and `ontology-rule-correction-method` (entries, contracts, tool designs) and the cross-domain contract `ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching` |
| `tech.undecided.pilot-participation-shortfall-or-withdrawal` | The outcome is decided (tech2-049) and the id with reworded meaning was kept as a draft name (CONFIRMATIONS point 17); not retired. Renaming it out of the `undecided` class is not decided |
| `tech.undecided.reverse-engineering-run-by-technical-team-not-agreed` | Product Ontology 17 covers code and stories only; decision records and business-rule documents are not named |
| `tech.undecided.guideline-retirement-drafting-not-defined` | No decision says whether a guideline's retirement is drafted in Ontology engineering methods or in Technical standards |

## Context-map links implied

None. (Point 7: the existing row from Knowledge acquisition & practitioner research carries the pilot decision; no new row.)

## Domain map

None.

## Other domains' files

| Point | Agent | File | What it needs |
| --- | --- | --- | --- |
| 15 | `tech-architecture-standards` | `ai-agent-standards-proposal`, `backup-and-recovery-requirements-proposal`, `standards-publication-and-guidance` (entries, contracts, tool designs) | Same reading as this domain applied: the hearing of binding teams sits in `standards-proposal-drafting` (`tech.not-ready.binding-teams-not-heard`); confirm whether the three stop citing `tech.undecided.standards-consultation-before-submission` so the steward can retire it |
| 15 | `mgmt-shared-operations` (graph: Management steward) | `mgmt:journey/product-ontology-guideline-approval`, stage 2 gap "How Product Teams' ontology stewards are heard before approval is not set" | Settled by Product Ontology 18 and Shared Operations 2 (already stated in `mgmt:catalog/contract/product-ontology-guideline-approval`, guarantee 7); the gap text can be cleared |
| 16 | Technical steward | `knowledge-catalog/glossary.md`, "Coverage measurement" | Replace "Whether coverage means the domain covered or the artefacts complete is not decided" with "It states domain coverage and guide 6 completeness (Experimentation & Innovation 9)" |
| 16 | `tech-ai-agent-engineering` | `knowledge-catalog/contracts/agent-led-domain-research.md`, line 70 | Optional: "is no longer raised" can read "is retired" once the steward marks it |
| 23 | `pt-product-ontology` | Product Team tool designs (consumer to add; which operation is that agent's choice) | `consumes` for this domain's events. Candidates, by the operation whose inputs already read the fact from this domain's subdomain: `tech:event/semantic-model-registration/model-registered` and `tech:event/shared-model-adoption-support/candidate-models-found` by `pt:operation/shared-model-registration/list-reusable-models`; `tech:event/shared-model-adoption-support/adoption-help-given` by `pt:operation/shared-model-registration/propose-model-adoption`; `tech:event/shared-model-fault-notification/shared-model-fault-warning` by `pt:operation/shared-asset-dependency-tracking/check-asset-notice` (input "A notice about a shared asset" from Shared semantic model registry); `tech:event/domain-modeling-and-context-mapping-method/ontology-method-set`, `tech:event/knowledge-graph-and-catalog-method/method-version-approved` and `tech:event/reverse-engineer-existing-product/method-version-approved` by the Domain modeling & context mapping operations that read "Ontology methods and coaching" (`strategic-domain-modeling`, `bounded-context-mapping`, `knowledge-graph-authoring`, `existing-knowledge-inventory`); `tech:event/practitioner-research-safeguards/research-safeguards-set` by `pt:operation/research-privacy-safeguards/check-research-against-requirements`; `tech:event/ai-assisted-interview-method/interview-method-set` and `tech:event/practitioner-observation-method/observation-method-approved` by `pt:operation/practitioner-interviews-and-observation/check-research-readiness` or another operation of that file; `tech:event/rule-correctness-review-method/method-set` by `pt:operation/rule-correctness-review/check-rule-against-evidence`; `tech:event/ontology-consistency-checking/consistency-checks-available`, `tech:event/ontology-coverage-measurement/coverage-tooling-offered` and `tech:event/ontology-freshness-measurement/freshness-tooling-offered` by `pt:operation/catalog-change-control/check-ontology`; `tech:event/adr-and-ddr-practice/decision-record-practice-approved`, `tech:event/capability-and-cross-domain-contract-method/contract-method-approved`, `tech:event/gherkin-acceptance-criteria-method/gherkin-practice-approved` and `tech:event/story-to-capability-decomposition-method/method-revision-offered` by the Catalog stewardship & change control operations that read the templates (`pt:operation/contract-definition/propose-contract` reads "The contract template"; the specification and decision-record operations are that agent's to name). Each event's `cross_domain_contract` is in the emitting tool design |
| 23 | `tech-ai-agent-engineering` | `tools/operations/agent-conducted-practitioner-interviews.yaml` | `consumes` `tech:event/ai-assisted-interview-method/interview-method-set-for-agents` and `tech:event/practitioner-observation-method/observation-method-approved-for-agents` (contract `practitioner-research-methods-to-domain-agent-methods-interview-observation-agents`); candidate operation `propose-agent-interview-method`, whose inputs already come from `tech:subdomain/practitioner-research-methods` |
| 23 | `bss-data-management-security` | `ontologies/business-support/tools/operations/data-catalog-maintenance.yaml` | As in the earlier notes (tech2-051): `emits` `bss:event/data-catalog-maintenance/data-asset-retired` on the operation that records an asset's retirement, and `consumes` `tech:event/registry-and-data-catalog-alignment/alignment-difference-listed`. This domain's side is already written with these ids |
| 23 | `tech-delivery-practices-tooling` | `contract-compatibility-checking.yaml`, `ontology-check-integration.yaml` | Nothing needed: both already consume this domain's events with matching ids (`contract-method-approved-for-tooling`, `ontology-checks-released`), added during this pass; the two warnings should clear on the next `validate_tools.py` run |

## Open points

| Point | Why it could not be carried through |
| --- | --- |
| 15 | `tech.undecided.standards-consultation-before-submission`: applied on this agent's reading that Product Ontology 18, Shared Operations 2 and tech2-034 together name the replacement (`tech.not-ready.binding-teams-not-heard`, in the submitting capability) and move the condition out of drafting, as `LEFT-OPEN.md` 15 (c) asked this agent to say. If The Board reads point 15 as requiring a code in drafting too, the error row comes back with `tech.not-ready.binding-teams-not-heard` on `hand-over-guideline-change` (which would then wait for a hearing that only happens after it) |
| 16 | `tech.undecided.adr-practice-overlap-not-settled` is co-owned; retire only with `tech-architecture-standards`' confirmation |
| 23 | No fix was possible in this domain's files: every event id here is consistent with its contract and counterpart, and no other side consumes it under a different id. The 22 remaining warnings (24 less the two `tech-delivery-practices-tooling` now consumes) clear only when the consumers above are added |
| all | `validate_catalog.py`, `validate_tools.py` and `generate_tools.py` not run (no shell); the Technical steward should run them in Step 3 |

## Proposals for The Board

None: points 8 and 21 are for `pt-finance`, `pt-product-development` and `mgmt-shared-operations`, not this agent.
