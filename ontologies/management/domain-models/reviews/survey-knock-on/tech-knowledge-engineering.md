---
id: mgmt:domain-model/review/survey-knock-on/tech-knowledge-engineering
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, pass 1: Knowledge Engineering (Technical Team)

Decisions: `ontologies/technical/domain-models/decisions-steward-survey.md`, rows Knowledge Engineering 1 to 12 (rows 13 to 16 are "Same as" and were skipped). All edited files keep `status: draft`. Paths below are relative to `ontologies/technical/`.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| KE1 | knowledge-catalog/capabilities/practitioner-research-safeguards.md | Safeguards offered for adoption; binding only where Standards approves or where they carry Business Support's privacy policy; open question settled |
| KE1 | knowledge-catalog/specifications/practitioner-research-safeguards.feature | Scenario for offered, not binding, safeguards; header decisions line |
| KE1 | knowledge-catalog/contracts/practitioner-research-safeguards.md | Guarantee on how far a safeguard binds; undecided code replaced; open question settled |
| KE1 | tools/operations/practitioner-research-safeguards.yaml | Undecided code removed; notes and open questions updated |
| KE1, KE7 | knowledge-catalog/policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md | Point 7 extended (pilot inside a willing Product Team, de-identified findings only), new point 8 (how far they bind), open question 4 settled, footnotes 6 and 7 |
| KE1 | knowledge-catalog/contracts/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods.md | Permitted interactions state binding scope; open question 2 settled |
| KE2, KE3, KE9 | knowledge-catalog/capabilities/pipeline-ontology-checks.md | Failed check is a finding, team sets blocking; both routes; sharing by choice |
| KE2, KE3, KE9 | knowledge-catalog/specifications/pipeline-ontology-checks.feature | Scenarios for finding not non-conformance, team-set blocking, both routes, optional sharing |
| KE2, KE3, KE9 | knowledge-catalog/contracts/pipeline-ontology-checks.md | Guarantees and error rows rewritten; undecided codes replaced by the declined code |
| KE2, KE3 | tools/operations/pipeline-ontology-checks.yaml | check-ontology closed; input from CI/CD practices & pipeline tooling; guarantees updated; undecided codes removed |
| KE2, KE4, KE9 | knowledge-catalog/capabilities/ontology-freshness-measurement.md | Stale entry is a finding; component in one register; results shared by choice |
| KE2, KE4, KE9 | knowledge-catalog/specifications/ontology-freshness-measurement.feature | Scenarios added for the three decisions |
| KE2, KE4, KE9 | knowledge-catalog/contracts/ontology-freshness-measurement.md | Guarantees, error rows and open questions updated |
| KE2, KE4, KE9 | tools/operations/ontology-freshness-measurement.yaml | Undecided codes removed; guarantees and notes updated |
| KE4, KE9, KE12 | knowledge-catalog/capabilities/ontology-coverage-measurement.md | Register and dependency record; sharing by choice; coverage after release and transfer check waits for release |
| KE4, KE9, KE12 | knowledge-catalog/specifications/ontology-coverage-measurement.feature | Scenarios added |
| KE4, KE9, KE12 | knowledge-catalog/contracts/ontology-coverage-measurement.md | Guarantees, error rows, related capabilities and open questions updated |
| KE4, KE9 | tools/operations/ontology-coverage-measurement.yaml | Undecided codes removed; guarantees and notes updated |
| KE2, KE4, KE9, KE12 | knowledge-catalog/capabilities/ontology-consistency-checking.md | Finding, register, sharing by choice; consistency with coverage after release |
| KE2, KE4, KE9, KE12 | knowledge-catalog/specifications/ontology-consistency-checking.feature | Scenarios added |
| KE2, KE4, KE9, KE12 | knowledge-catalog/contracts/ontology-consistency-checking.md | Preconditions, guarantees and error rows updated |
| KE2, KE4, KE9, KE12 | tools/operations/ontology-consistency-checking.yaml | Preconditions [1,2,4,6], guarantees [1,3,4,6,7,8]; undecided codes removed |
| KE5 | knowledge-catalog/capabilities/registry-and-data-catalog-alignment.md | Neither side changes automatically; comparison lists differences; retirement triggers it; governing team told |
| KE5 | knowledge-catalog/specifications/registry-and-data-catalog-alignment.feature | Scenarios added |
| KE5 | knowledge-catalog/contracts/registry-and-data-catalog-alignment.md | Inputs, outputs, guarantees and error rows updated |
| KE5 | tools/operations/registry-and-data-catalog-alignment.yaml | Retired-asset input; difference output to Domain modeling & context mapping; undecided code removed |
| KE6 | knowledge-catalog/capabilities/model-adoption-record.md | Non-adoption recorded only if the team shares it, with its reason |
| KE6 | knowledge-catalog/specifications/model-adoption-record.feature | Scenarios added |
| KE6 | knowledge-catalog/contracts/model-adoption-record.md | Guarantee and error rows updated |
| KE6 | tools/operations/model-adoption-record.yaml | Undecided code removed; open question on a new operation |
| KE7, KE8 | knowledge-catalog/capabilities/research-method-piloting.md | Pilot inside willing Product Team research; criteria written beforehand; judgement recorded |
| KE7, KE8 | knowledge-catalog/specifications/research-method-piloting.feature | Scenarios added |
| KE7, KE8 | knowledge-catalog/contracts/research-method-piloting.md | Inputs, guarantees and error rows updated; new code used |
| KE7, KE8 | tools/operations/research-method-piloting.yaml | Input from Knowledge acquisition & practitioner research; new not-ready code; undecided codes removed |
| KE9 | knowledge-catalog/capabilities/ontology-practice-assessment.md | Product Team results and method experience feed it only by the team's choice |
| KE9 | knowledge-catalog/specifications/ontology-practice-assessment.feature | Scenarios added |
| KE9 | knowledge-catalog/contracts/ontology-practice-assessment.md | Inputs and guarantees updated |
| KE9 | tools/operations/ontology-practice-assessment.yaml | Inputs and notes updated |
| KE2, KE3, KE9 | knowledge-catalog/contracts/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md | Finding not non-conformance; both routes; Required lists optional shared results |
| KE2, KE3 | knowledge-catalog/contracts/ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks.md | Route and effect of a failed check settled |
| KE10 | knowledge-catalog/capabilities/adr-and-ddr-practice.md | ADR practice sits in Architecture decision practice; DDR practice here; agreed link |
| KE10 | knowledge-catalog/specifications/adr-and-ddr-practice.feature | Scenarios added |
| KE10 | knowledge-catalog/contracts/adr-and-ddr-practice.md | Inputs, guarantees and error rows updated |
| KE10 | tools/operations/adr-and-ddr-practice.yaml | Propose operation closed, ADR input from Architecture decision practice, open question updated |
| KE11, KE12 | knowledge-catalog/capabilities/domain-modeling-and-context-mapping-method.md | "Method revised" message; stage 8 uses the method |
| KE11, KE12 | knowledge-catalog/specifications/domain-modeling-and-context-mapping-method.feature | Three scenarios added; header updated |
| KE11, KE12 | knowledge-catalog/contracts/domain-modeling-and-context-mapping-method.md | Precondition 3, guarantees 7 and 8, output "Method revised", error row replaced |
| KE11, KE12 | tools/operations/domain-modeling-and-context-mapping-method.yaml | Hand-off undecided code removed; propose closed; guarantees 7 and 8 added |

## Graph changes needed

| Decision | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| KE12 | Product Team | Add `uses` pt:journey/existing-product-ontology-build → tech:capability/domain-modeling-and-context-mapping-method at stage 8 (applied) |
| KE12 | Product Team | Add `parallel_with` tech:capability/domain-modeling-and-context-mapping-method ↔ pt:capability/bounded-context-mapping (applied) |
| KE12 | Technical | Add `uses` tech:journey/product-technology-transfer-support → tech:capability/ontology-coverage-measurement at stage 5; stage 5 to state that it follows the transfer's release (applied in part: the use is added; not applied: the stage 5 wording "follows the transfer's release" (stage 5 is already named "Check of the product ontology after the transfer"; no new text given)) |
| KE12 | Technical | Add `parallel_with` tech:capability/ontology-consistency-checking ↔ tech:capability/ontology-coverage-measurement (applied) |
| KE4 | Technical | Remove gap at tech:journey/ontology-quality-tool-release, stage 6 (applied) |
| KE5 | Technical | Remove gap at tech:journey/registry-data-catalog-alignment, stage 3 (applied) |
| KE9 | Technical | Remove gap at tech:journey/ontology-practice-assessment, stage 1; add `relates_to` tech:capability/ontology-practice-assessment → pt:subdomain/catalog-stewardship-change-control (applied) |
| KE11 | Technical | Remove gap at tech:journey/ontology-method-development, stage 4 ("Alignment with domain agent methods") (applied) |
| KE10 | Technical | Remove gap at tech:journey/architecture-decision-recording, stage 1; add `relates_to` tech:capability/adr-and-ddr-practice ↔ tech:capability/adr-method-and-templates; consider relabelling tech:capability/adr-and-ddr-practice to "DDR practice" (id unchanged) (applied in part: gap removed and `relates_to` added; not applied: relabelling to "DDR practice" (the row says "consider" and gives no decision)) |
| KE7 | Technical | Add pt:role/practitioner-researcher to stage 4 of tech:journey/practitioner-research-method-release (applied) |
| KE5 | Business Support | Add `uses` bss:journey/business-data-asset-onboarding → tech:capability/registry-and-data-catalog-alignment at stage 7 (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| KE8 | Technical | tech.not-ready.pilot-success-criteria-not-written | A pilot is to start and no success criteria were written for it beforehand; no pilot starts (applied) |
| KE2–KE12 | Technical | (retire, if no other domain still uses them) tech.undecided.pipeline-ontology-checks-route-to-teams, tech.undecided.ontology-check-failure-effect-not-defined, tech.undecided.ontology-check-findings-sharing-not-defined, tech.undecided.stale-entry-release-effect-not-decided, tech.undecided.freshness-results-sharing-not-defined, tech.undecided.coverage-results-sharing-not-defined, tech.undecided.consistency-results-sharing-not-defined, tech.undecided.registry-catalog-difference-resolution, tech.undecided.decision-not-to-adopt-recording-not-defined, tech.undecided.pilot-records-holder-not-defined, tech.undecided.pilot-success-criteria-not-defined, tech.undecided.adr-practice-overlap-not-settled, tech.undecided.ontology-method-to-agent-methods-handoff-not-defined | No longer used in Knowledge Engineering files (applied, in part; not applied: tech.undecided.pipeline-ontology-checks-route-to-teams is still used in competency-questions.md; tech.undecided.ontology-check-failure-effect-not-defined is still used in steward-survey-sources.md, ontology-quality-tool-release.md, agent-evaluation-tooling-release.md and 3 more; tech.undecided.ontology-check-findings-sharing-not-defined is still used in steward-survey-sources.md, standard-non-conformance.md, competency-questions.md; tech.undecided.stale-entry-release-effect-not-decided is still used in steward-survey-sources.md, ontology-quality-tool-release.md, competency-questions.md; tech.undecided.coverage-results-sharing-not-defined is still used in product-technology-transfer-support.md; tech.undecided.consistency-results-sharing-not-defined is still used in product-technology-transfer-support.md, competency-questions.md; tech.undecided.pilot-records-holder-not-defined is still used in competency-questions.md; tech.undecided.adr-practice-overlap-not-settled is still used in competency-questions.md; tech.undecided.ontology-method-to-agent-methods-handoff-not-defined is still used in ontology-method-development.md, competency-questions.md, agent-led-domain-research.md) |

## Context-map links implied

| Decision | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| KE9 | Product Team, Catalog stewardship & change control | Technical, Ontology quality & validation tooling | Shared ontology quality results and method experience (by the team's choice), return on the existing "ontology validation tooling" row | Open host service (both maps) (applied: technical) (applied: product-team) |
| KE11 | Technical, Ontology engineering methods | Technical, Domain agent methods | "Method revised" on the existing "knowledge-engineering method" row | Shared within team (existing row) (applied) |
| KE10 | Technical, Specification & contract methods | Technical, Architecture decision practice (ADRs) | Decision-record link (DDR to ADR), new row | Partnership (proposed) (applied) |
| KE5 | Business Support, Data governance & stewardship | Technical, Shared semantic model registry | "Data asset retired" on the "data catalog, stewardship" row | Published language (both maps) (applied: technical) (applied: business-support) |
| KE5 | Technical, Shared semantic model registry | Product Team, Domain modeling & context mapping | Registry and data catalog difference notice to the governing team (check the existing "shared model registry" row) | Open host service (both maps) (applied: technical) (applied: product-team) |
| KE7 | Product Team, Knowledge acquisition & practitioner research | Technical, Practitioner research methods | Method pilot run in the team's research; de-identified findings | Open host service (both maps) (applied: technical) (applied: product-team) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| KE10 | Technical | Specification & contract methods description says "ADR and DDR practice"; ADR practice now sits in Architecture decision practice (ADRs) (applied: the Specification & contract methods description now reads "DDR practice" with ADR practice in Architecture decision practice (ADRs)) |
| KE4, KE5, KE9, KE10, KE11 | Technical | Journey gaps listed in Graph changes needed are closed (applied: the gaps are closed in the graph; the domain map names none) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| KE2, KE3 | tech-delivery-practices-tooling | technical knowledge-catalog/contracts and tools/operations for ontology-check-integration | Replace undecided route and failure-effect codes; team sets blocking |
| KE4, KE10 | tech-architecture-standards | adr-method-and-templates, business-decision-traceability, decision-input-to-standards, recommendation-and-adoption-register (entries, contracts, yaml) | ADR side of the agreed link; quality tooling as a component in the one register |
| KE8, KE11 | tech-ai-agent-engineering | agent-conducted-practitioner-interviews, agent-led-domain-research (contracts, yaml) | Pilot before offer; "method revised" message replaces the hand-off code |
| KE1, KE6, KE9 | pt-product-ontology | pt research-privacy-safeguards (open question 4), bundle-indexing-and-competency-testing, shared-model-registration, Catalog stewardship side | Binding scope; optional sharing of results; non-adoption shared only by choice (applied) |
| KE5 | bss-data-management-security | data catalog entries for retirement | Retirement notice to the Shared semantic model registry |
| KE2 | mgmt-shared-operations, mgmt-strategy-governance | standard-non-conformance entries | Non-conformance only where an approved standard requires the check |
| KE4, KE8, KE12 | tech-experimentation-innovation | technology-transfer-support, portability-pattern-capture, adoption-documentation, innovation-adoption-register | Transfer check waits for release; pilot criteria beforehand; one register |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| KE7 | How a willing Product Team is asked and agrees to host a pilot is not defined |
| KE5 | No cross-domain contract for the "data catalog, stewardship" row; route for the governing-team notice and the retirement notice not written |
| KE6 | A shared non-adoption needs a new operation; not added because permissions.yaml must be regenerated first |
| KE3 | No operation for the direct tools route to Catalog stewardship; same reason |
| KE12 | The measure of what a transfer must preserve is still undefined |
| KE10 | What the ADR–DDR link carries is not defined |
| KE8 | New code tech.not-ready.pilot-success-criteria-not-written fails validate_catalog.py and validate_tools.py until added to errors.md in pass 2 |
| All | Validators could not be run (no shell in this session); permissions.yaml and access-capabilities.yaml need regenerating for changed inputs and outputs |

## Pass 2: rows from other domains

Paths are relative to `ontologies/technical/`. All files keep `status: draft`. Validators could not be run in this pass either (no shell); `generate_tools.py` must be rerun for the changed outputs and callers in `product-ontology-guideline-drafting.yaml`, `reverse-engineer-existing-product.yaml` and `shared-model-fault-notification.yaml`.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| bss-data-management-security | DMS 17 | knowledge-catalog/capabilities/registry-and-data-catalog-alignment.md; contracts/registry-and-data-catalog-alignment.md; specifications/registry-and-data-catalog-alignment.feature | One owning record per fact: catalog owns business data assets, registry owns models and refers to data assets; owner's side changes; Data steward approves catalog-side changes. New guarantee 8 and scenario "The owning record's side changes"; open questions 3 and 5 narrowed (scope of the Data steward's approval; licence and decision records still need agreement from `bss-legal`, `tech-architecture-standards`) |
| bss-data-management-security | DMS 17 | knowledge-catalog/capabilities/semantic-model-registration.md; contracts/semantic-model-registration.md; specifications/semantic-model-registration.feature | Registry records no data asset of its own, lists it by reference; guarantee 7; open question 1 narrowed |
| bss-data-management-security | DMS 18 | knowledge-catalog/policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md; capabilities, contracts and specifications practitioner-research-safeguards | Policy point 9 (team doing the research records consent, keeps personal data in its own restricted store under the retention schedule, classification from Business Support, privacy referral runs alongside); contract guarantee 8; two scenarios; consent open question narrowed to the form of the record. Research method piloting already says the hosting team holds consent (Knowledge Engineering 7), so unchanged |
| mgmt-shared-operations | SO20 (Shared Operations other 20) | knowledge-catalog/capabilities/rule-correctness-review-method.md, contracts and specifications rule-correctness-review-method; capabilities/ontology-rule-correction-method.md | Review method at confirmation in `pt:journey/catalog-error-correction`, then the correction method; guarantee 8 and scenario; open question 3 settled. The graph still has the correction method at stage 2 (Product Team graph change, needs agreement from `pt-product-ontology`) |
| pt-product-development | Product Development 3, 8 | knowledge-catalog/capabilities/pipeline-ontology-checks.md; contracts/pipeline-ontology-checks.md; specifications/pipeline-ontology-checks.feature | Optional input with help on request; an adopted check is one of Delivery pipeline operation's checks, enforced by the team's pipeline, failure returns the change; guarantee 8 and scenario "An adopted check is enforced by the team's own pipeline"; entry open question 4 narrowed |
| pt-product-ontology | Product Ontology 4 | practitioner-research-safeguards policy (point 10), capability, contract (guarantee 9), specification | Pseudonymous attribution in the RAG; names in the team's restricted research store; inventory passes personal-data material to Research privacy safeguards |
| pt-product-ontology | Product Ontology 6 | research-method-piloting files | No change: pilot records were carried in pass 1 (Knowledge Engineering 7) |
| pt-product-ontology | Product Ontology 12 | rule-correctness-review-method (entry, contract guarantee 7, scenario "A team may review a rule without the method", tool design); ontology-rule-correction-method entry | Method carries the selection criteria; team may review without it and records that it did; correction method is optional coaching. `pt.undecided.rule-review-selection-not-defined` kept: what the criteria say is not written, so it cannot yet retire |
| pt-product-ontology | Product Ontology 16 | shared-model-fault-notification (entry, contract guarantees 6 and 7, two scenarios, tool design); semantic-model-registration (entry, contract guarantee 8, scenario) | New versions notified with faults and withdrawals (read as carried by this capability, the only notice capability at stage 1); faulty or withdrawn models stay findable with a warning; team decides when to act and records the risk. Read operation closed; `tech.undecided.shared-model-warning-action-not-defined` removed from the contract and tool design. "Recording the dependency is order only" names no change in this domain's files |
| pt-product-ontology | Product Ontology 17 | reverse-engineer-existing-product (entry, contract guarantee 6 and error rows, two scenarios, tool design) | At the team's request the Technical Team drafts from code and stories as labelled proposals; screen and endpoint stories are evidence; conflicts are gaps for the steward. Ontology methodologist added as a caller of propose-ontology-drafts. The undecided code is narrowed to decision records and business-rule documents, which the decision does not name |
| tech-ai-agent-engineering | AAE10 | knowledge-catalog/capabilities/knowledge-graph-and-catalog-method.md; contracts (output "The ambiguity criteria", guarantee 5) and specification | Ontology methodologist writes the ambiguity criteria first. Placed in this capability as a reading (the decision names no capability; it is the source of the lifecycle Domain agent methods follows, stage 2 of `tech:journey/domain-agent-method-release`). No operation added to the tool design (would need `permissions.yaml` regenerated); criteria not written |
| tech-architecture-standards | A&S 4 | product-ontology-guideline-drafting (entry, contract, specification, tool design) | Drafts go to Technical standards, which submits them to Standards. Output and hand-over operation now go to `tech:subdomain/technical-standards`; guarantee 5 and scenario; precondition 4 settled; `tech.undecided.guideline-route-to-standards-not-agreed` replaced by the declined code (can retire if unused elsewhere). Still open: no context-map row from Ontology engineering methods to Technical standards; the submitting capability is not named |
| tech-architecture-standards | A&S 18 | rule-correctness-review-method | Same change as SO20 (review method at stage 2 of `pt:journey/catalog-error-correction`) |
| tech-experimentation-innovation | E&I 3 (carried as E&I 4) | capabilities and contract pipeline-ontology-checks (guarantee 9); capabilities ontology-consistency-checking, ontology-coverage-measurement | A fault in ontology quality tooling goes to Ontology quality & validation tooling, which warns adopters using the one register. Applied as text only: no capability of this subdomain carries the warning, and stage 3 of `tech:journey/ontology-quality-tool-fault` still uses `tech:capability/adopter-fault-notification` (graph change and possibly a new capability, for the steward) |
| tech-experimentation-innovation | E&I 9 | ontology-coverage-measurement (entry, contract guarantees 7 and 8, two scenarios, tool design); ontology-consistency-checking entry | Transfer measured against the product's catalog and graph before the transfer; coverage states domain coverage and guide 6 completeness; Product Team runs the check. Trial transfers with no product catalog stay open (`tech.undecided.ontology-preservation-measure-not-defined` kept) |
