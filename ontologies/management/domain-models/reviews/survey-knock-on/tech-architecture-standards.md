---
id: mgmt:domain-model/review/survey-knock-on/tech-architecture-standards
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, pass 1: Architecture & Standards (Technical Team)

Decisions: `ontologies/technical/domain-models/decisions-steward-survey.md`, Architecture & Standards 1 to 19. Rows 16, 17 and 19 are "Same as" and were skipped. Row 18 touches no file of this domain. Paths below are under `ontologies/technical/` unless stated; "the four files" means `knowledge-catalog/capabilities/<slug>.md`, `knowledge-catalog/specifications/<slug>.feature`, `knowledge-catalog/contracts/<slug>.md` and `tools/operations/<slug>.yaml`. Every changed entry stays `status: draft`, and the decision rows it carries are cited in its sources.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| A&S 1, 2, 3 | business-decision-traceability (the four files) | A link may point to any recorded decision with a stable id (a Decisions from review row, a team decision record or a DDR). Only the Technical Team's own decisions are linked. A decision that implements no business decision is marked "no business decision" with a reason. 5 scenarios, new preconditions and guarantee 6. The three undecided codes were replaced by existing not-found codes. The record-decision-link operation has a conditional input and new guarantees. |
| A&S 2, 3 | decision-input-to-standards (the four files) | A Product Team's records are read only when the team shares them, and decisions with no link are passed on marked unlinked. 2 scenarios and guarantees 5 and 6. The route code was replaced by `tech.not-found.recorded-decision-not-found`. The tool design has a conditional input from `pt:subdomain/product-engineering`. |
| A&S 4 | ai-agent-standards-proposal (the four files) | No longer drafts. It takes the finished draft from Agent requirements drafting and submits it through Technical standards, and Standards decides with its one approval. 2 scenarios, precondition 4 and guarantee 6. The drafting-handoff code was replaced by `tech.not-found.standard-proposal-draft-not-found`. The propose operation was closed (`open: false`). |
| A&S 4 | backup-and-recovery-requirements-proposal (the four files) | A specialist subdomain drafts and Technical standards submits; Standards approves once. 1 scenario, guarantee 7 and an open "specialist draft" input. |
| A&S 4, 5 | standards-proposal-drafting (capability, specification, contract) | Submits product ontology guideline proposals drafted in Knowledge Engineering. 1 scenario, an input and guarantee 7. Open question 8 now records the publication boundary as decided. |
| A&S 5 | standards-publication-and-guidance (the four files) | Standards publishes the approved text. Guidance names the testable checks, and advice for a returned proposal is marked "returned" with the reason. 2 scenarios, precondition 5 and guarantees 7 and 8. The boundary code `mgmt.undecided.standards-publication-boundary-with-technical-team` was removed, and two precedes edges were reported. |
| A&S 5 | `knowledge-catalog/contracts/technical-standards-to-product-engineering-technical-standards.md` | The approved text is no longer exposed here. Guidance names the checks and advice can be marked "returned". The boundary error row was removed and open question 2 is closed. |
| A&S 6, 14 | `knowledge-catalog/capabilities/standards-exception-advice.md` | Notes the new stage in `mgmt:journey/certification-and-external-audit` (A&S 6). Open question 1 is settled in part: a method that is not a standard needs no exception (A&S 14). |
| A&S 6 | `knowledge-catalog/capabilities/accessibility-practice-guidance.md` | Used by: `pt:journey/feature-delivery`, stage 3. |
| A&S 7, 8 | licence-clearance-record-keeping (the four files) | There are two records. Business Support's record is authoritative on the licence; this record holds the sourcing decision and points to Business Support's. Guarantee 6. The authority code was replaced by `tech.declined.licence-record-gives-no-legal-opinion`, and edges were reported. The read operation was closed. |
| A&S 7, 8, 13 | build-or-buy-evaluation (the four files) | Licence advice is an input. A withdrawal stops pending intake and starts a review, with no automatic removal. A watch finding triggers this capability, which approves a changed recommendation. 3 scenarios and guarantees 6 to 8. The withdraw operation was closed. |
| A&S 8 | component-intake (the four files) | Requires a licence record and a standing build-or-buy outcome. Guarantees 5 and 6. Two undecided codes were replaced by existing codes. Intake leaves stage 1 of the licence-clearance journey. |
| A&S 13 | recommended-component-watch (the four files) | Covers vendor failure and unmet requirements, and Supplier risk and exit planning feeds findings into it. Its finding triggers Build-or-buy evaluation. Guarantee 7. Three undecided codes were removed. The hand-over operation was closed. |
| A&S 13, 15 | shared-vendor-selection (capability, contract, tool design) | What starts a reselection is decided, and the switch-over gates of A&S 15 are stated as done outside this capability. `tech.undecided.vendor-replacement-decision-not-defined` was replaced by `tech.not-ready.recommendation-change-not-approved`. The replacement input now comes from Component sourcing. |
| A&S 9, 10, 12 | recommendation-and-adoption-register (the four files) | The billing integration is entered marked "required by policy". Adoption counts from shipped-component records, and model dependencies are not kept. Every released version is entered. Adopters of a retired reference architecture are listed from the register. Guarantees 9 to 12. `tech.undecided.adoption-confirmation-source` was removed. record-adoption reads from `pt:subdomain/product-engineering`. |
| A&S 10, 15 | standard-billing-integration (the four files) | Released through Component maintenance and release, with one approval. 1 scenario and guarantee 8, plus a reported precedes edge to Component maintenance and release. A&S 15 is noted under open question 3. Open question 9 asks where the one approval is given. |
| A&S 10 | component-maintenance-and-release (the four files) | Releases the billing integration with one approval. Tooling products do not embed is released by the domain that builds it, except an AI & Agent Engineering item agreed to be a shared component. Every released version is entered in the register. 4 scenarios, guarantees 9 to 12, an input and an output. The edges change: Standard billing integration precedes this capability, and this capability triggers the register. Open questions 1, 5 and 7 are updated. |
| A&S 11, 12 | reference-architecture-publication (the four files) | Publication with an approved pattern and a confirmed demonstration is now decided. Retirement: the architecture is withdrawn, adopters are told from the register, the pattern is revised or withdrawn, and Reliability & observability practices is told. 1 scenario, precondition 6, guarantee 6, inputs and an output, and a triggers edge to Observability pattern design. The retirement undecided row was removed. |
| A&S 11, 12 | observability-pattern-design (the four files) | The Observability tooling engineer is consulted, then the Reference architect approves. The pattern is revised or withdrawn at retirement. 2 scenarios, precondition 5 and guarantees 5 and 6. The tooling engineer's input is now `required: always` in the approve operation. |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| A&S 2 | tech | `tech:journey/architecture-decision-recording`, stage 3: remove the roles that act for a Product Team's decision (traceability covers the Technical Team's own decisions only). (not applied: names no exact roles (stage 3 holds two Technical Team roles and neither is identified as acting for a Product Team's decision)) |
| A&S 4 | tech | Add `tech:capability/ai-agent-standards-proposal` `requires` `tech:capability/agent-requirements-drafting`. In `tech:journey/ai-agent-requirements-proposal`, stage 1, only Agent requirements drafting drafts. (applied: the edge was added under AAE5; stage 1 no longer uses AI agent standards proposal and its gap is removed) |
| A&S 4 | tech | Rewrite the descriptions of `ai-agent-standards-proposal` and `backup-and-recovery-requirements-proposal`: they submit through Technical standards and do not draft. (applied) |
| A&S 4 | mgmt | `mgmt:journey/technical-standard-approval`: fold the approval capabilities into Standards' one approval capability. In `product-ontology-guideline-approval`, add `tech:capability/standards-proposal-drafting` at the submission stage. |
| A&S 5 | tech | `tech:journey/technical-standard-proposal`, stage 6: remove the use of `standards-publication-and-guidance` for publishing the approved text and drop the gap. Add `tech:capability/standards-check-definition` `precedes` `standards-publication-and-guidance`. Rewrite the description. (applied: description: the words about publishing the approved text removed; no other wording added) |
| A&S 5 | mgmt, tech | Add `mgmt:capability/standards-publication-and-versioning` `precedes` `tech:capability/standards-publication-and-guidance`. |
| A&S 6 | mgmt | `mgmt:journey/certification-and-external-audit`: add a stage between 4 and 5 that uses `tech:capability/standards-exception-advice`. |
| A&S 6 | pt | `pt:journey/feature-delivery`, stage 3: add `tech:capability/accessibility-practice-guidance`. |
| A&S 7, 8 | bss, tech | Replace the `parallel_with` edge with `bss:capability/licence-clearance-recording` `precedes` `tech:capability/licence-clearance-record-keeping`; the recording is made on receipt. (applied: technical: the `parallel_with` edge removed from the Technical graph; the new `precedes` edge starts at a Business Support node, so it belongs to the Business Support graph) |
| A&S 8 | tech | Replace the `precedes` edges with `component-intake` `requires` `licence-clearance-record-keeping` and `component-intake` `requires` `build-or-buy-evaluation`. Add `licence-clearance-record-keeping` `requires` `build-or-buy-evaluation`. (applied) |
| A&S 8 | bss | `bss:journey/open-source-licence-clearance`, stage 1: remove `tech:capability/component-intake`. |
| A&S 9 | pt, tech | Add `pt:capability/shipped-component-inventory` `precedes` `tech:capability/recommendation-and-adoption-register`. In `tech:journey/billing-service-sourcing-and-integration`, stage 7, add `shipped-component-inventory`. The register's contributing description ("confirmation of what it adopted") and its mode reason ("adoption events") are to follow. (applied: technical: stage 7 of the journey uses `shipped-component-inventory`; not applied: the `precedes` edge starts at a Product Team node (Product Team graph), and the register description and mode reason are named without exact wording) |
| A&S 10 | tech | Replace the `parallel_with` edge with `standard-billing-integration` `precedes` `component-maintenance-and-release`. Replace the `precedes` edge with `component-maintenance-and-release` `triggers` `recommendation-and-adoption-register`. (applied) |
| A&S 10 | tech | Journeys in which `component-maintenance-and-release` releases tooling that products do not embed (generators, agent tooling, off-boarding automation, pipeline tooling; journey-map gap on `tech:journey/shared-component-lifecycle`): replace it with the owning capability of the domain that builds the tooling. (not applied: names no exact journeys or stages; the journeys named in AAE8, AAE11 and DPT 4 rows carry the same change) |
| A&S 11 | tech | Add `tech:role/observability-tooling-engineer` `relates_to` `tech:capability/observability-pattern-design` as a contributing role. (applied) |
| A&S 12 | tech | `tech:journey/reference-architecture-lifecycle`, stage 6: use `reference-architecture-publication`, `observability-pattern-design` and `recommendation-and-adoption-register`, and drop the gap. Add `reference-architecture-publication` `triggers` `observability-pattern-design`. (applied) |
| A&S 13 | tech | Add `recommended-component-watch` `triggers` `build-or-buy-evaluation`. Replace `recommended-component-watch` `precedes` `shared-vendor-selection` with `build-or-buy-evaluation` `precedes` `shared-vendor-selection`. In `tech:journey/shared-vendor-reselection`, stage 1, add `build-or-buy-evaluation`. Rewrite the watch's description and drop its `mode_secondary` (ai-led-human-approved). (applied: description: "reviewing the recommendation" replaced by starting a build-or-buy evaluation; `mode_secondary` now deterministic only, `mode_reason` left as it was) |
| A&S 13 | mgmt, tech | Replace the `parallel_with` edge with `mgmt:capability/supplier-risk-and-exit-planning` `precedes` `tech:capability/recommended-component-watch`. |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| A&S 1 | tech | retire `tech.undecided.business-decision-record-not-defined` | No longer used. |
| A&S 2 | tech | retire `tech.undecided.product-team-decision-records-route` | No longer used. |
| A&S 3 | tech | retire `tech.undecided.adr-without-business-decision` | No longer used. |
| A&S 4 | tech | retire `tech.undecided.agent-requirements-drafting-handoff` | No longer used. |
| A&S 5 | mgmt | retire `mgmt.undecided.standards-publication-boundary-with-technical-team` once Management's own files drop it | No longer used in Technical files. `mgmt:catalog/contract/standards-publication-and-versioning` and its tool design still use it. |
| A&S 7 | tech | retire `tech.undecided.licence-record-authority-not-decided` | No longer used. |
| A&S 8 | tech | retire `tech.undecided.intake-licence-basis-not-defined`, `tech.undecided.intake-request-from-outside-the-team` | No longer used. |
| A&S 13 | tech | retire `tech.undecided.vendor-failure-outside-component-watch`, `tech.undecided.recommendation-change-approver-not-defined`, `tech.undecided.vendor-replacement-decision-not-defined` | No longer used. |
| A&S 13 | tech | widen `tech.not-ready.recommendation-change-not-approved` | Its source contract should also name `tech:catalog/contract/shared-vendor-selection`: a reselection with no changed recommendation approved in Build-or-buy evaluation. |
| A&S 9 | tech | keep `tech.undecided.adoption-confirmation-source` | No longer used by the register. `innovation-adoption-register` (Experimentation & Innovation) still uses it. |
| A&S 12 | tech | retire `tech.undecided.reference-architecture-retirement-not-defined` | No longer used. |
| A&S 10 | tech | narrow `tech.undecided.component-release-scope` | Covers only items the decision does not name (for example the design system) and which approval operation carries the one billing approval. |
| A&S 11 | tech | narrow `tech.undecided.observability-pattern-workability-criteria` | Drop "or whether the Observability tooling engineer's view is needed first". |
| A&S 2 | tech | `tech.declined.product-team-decision-not-linked-here` (proposed) | A Product Team's architecture decision is asked to be linked in Business decision traceability. |
| A&S 2 | tech | `tech.not-ready.product-team-records-not-shared` (proposed) | Decision input to standards is asked to read a Product Team's records that the team has not shared. |
| A&S 3 | tech | `tech.not-ready.no-business-decision-reason-missing` (proposed) | An architecture decision is marked "no business decision" without a reason. |
| A&S 5 | tech | `tech.declined.approved-text-published-by-standards` (proposed) | Technical standards is asked to publish the approved text of a standard. |
| A&S 10 | tech | `tech.declined.tooling-released-by-building-domain` (proposed) | Component maintenance and release is asked to release tooling that products do not embed. |
| A&S 11 | tech | `tech.not-ready.observability-tooling-engineer-not-consulted` (proposed) | A pattern is put for approval before the Observability tooling engineer has been consulted. |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| A&S 2 | Product engineering (Product Team) | Architecture decision practice (ADRs) (Technical) | Architecture decision records the team chooses to share | Customer–supplier (voluntary; never a gate) (applied: technical) (applied: product-team) |
| A&S 4 | Automation & agent tooling | Technical standards | Finished AI agent requirements draft, for submission | Within the Technical Team, between domains (applied) |
| A&S 4 | Knowledge Engineering (product ontology guideline drafting) | Technical standards | Drafted product ontology guideline proposals, for submission | Within the Technical Team, between domains (applied) |
| A&S 4 | Specialist subdomain (not named) | Technical standards | Drafted backup and recovery requirements, for submission | Within the Technical Team, between domains (not applied: the subdomain that drafts backup and recovery requirements is not named) |
| A&S 5 | Standards (Management) | Technical standards | A proposal returned, with the reason | Part of the existing row "proposed ⇄ approved standards"; check the wording (applied: technical) (applied: management, already present) |
| A&S 7, 8 | Intellectual property support (Business Support) | Component sourcing (build or buy) | Licence advice, and a pointer to the licence clearance record | Customer–supplier; no row exists (applied: technical) (applied: business-support) |
| A&S 9 | Product engineering (Product Team) | Reusable frameworks & components | Shipped-component records, read for adoption | Customer–supplier; no row exists (applied: technical) (applied: product-team) |
| A&S 12 | Reference architectures & patterns | Reliability & observability practices | Notice that an architecture is withdrawn and its pattern revised or withdrawn | Extends the existing row "observability patterns", or a new message (applied) |
| A&S 12 | Reference architectures & patterns | Product engineering (Product Team) | Notice to adopting teams that a reference architecture is withdrawn | Extends the existing row "reference architectures" (applied: technical) (applied: product-team) |
| A&S 13 | Procurement (Management) | Component sourcing (build or buy) | Supplier-risk findings for the watch | Customer–supplier; only the opposite row ("Selection of vendors every product depends on") exists (applied: technical) (applied: management, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| A&S 9, 10 | Technical | The Technical domain map has no open-questions section, so no question closes there. The Reusable frameworks & components row ("one register of what the Technical Team has recommended (components and packaged innovations)") is now incomplete: the register also holds the standard billing integration, marked "required by policy", and every released version. (applied: the subdomain description and the register decision row name the standard billing integration ("required by policy") and every released version) |
| A&S 10 | Technical | The Reusable frameworks & components row "Maintained shared frameworks and components that products embed" is consistent; the decision that tooling is released by the domain that builds it could be stated in Decisions from review. (applied: stated in a new Decisions from review row) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| A&S 4 | `mgmt-shared-operations` | Management catalog and graph for Standards' approval of technical standards, AI agent and backup-and-recovery requirements | One approval capability for every proposal submitted through Technical standards. |
| A&S 5 | `mgmt-shared-operations` | `ontologies/management/knowledge-catalog/contracts/standards-publication-and-versioning.md`, its tool design, `standards-to-product-engineering-approved-standards.md` (open question 3) | Drop the boundary code: Standards publishes the approved text and returns a proposal with its reason. |
| A&S 6 | `mgmt-shared-operations` | `mgmt:journey/certification-and-external-audit` and its catalog entries | New stage using Standards exception advice before Standards decides. |
| A&S 6, 15 | `pt-product-development` | `pt:journey/feature-delivery` entries (stage 3); switch-over release entries | Accessibility practice guidance at stage 3. Each team approves its switch-over release by consensus. |
| A&S 2 | `pt-product-development` | Product engineering entries | Sharing architecture decision records is voluntary and feeds Decision input to standards. |
| A&S 7, 8 | `bss-legal` | `bss:capability/licence-clearance-recording` and `bss:journey/open-source-licence-clearance` | Recording is made on receipt and is authoritative on the licence. Component intake leaves stage 1. |
| A&S 7 | `pt-finance` | Product purchasing entries | Licence advice reaches product purchasing the same way, if it applies there. |
| A&S 13, 15 | `mgmt-shared-operations` | `mgmt:capability/supplier-risk-and-exit-planning`, `mgmt:journey/supplier-exit` (stage 4 gap), shared vendor contract ownership | Feed findings into the watch. The new contract is signed before any switch-over, and the old one ends only when every product has switched or has an agreed fallback. |
| A&S 4, 10, 9 | `tech-ai-agent-engineering` | `agent-requirements-drafting`, `model-provider-watch` and its release capabilities | Hand over the finished draft. Release tooling in its own domain; an item agreed to be a shared component is released through Component maintenance and release. Model provider watch reads shipped-component records. |
| A&S 4, 18 | `tech-knowledge-engineering` | Product ontology guideline drafting; `pt:journey/catalog-error-correction` stage 2 method | Drafts go to Technical standards for submission. A&S 18: only the rule correctness review method at stage 2 (needs agreement from `pt-product-ontology`). (applied) |
| A&S 4, 10, 11, 12 | `tech-delivery-practices-tooling` | `backup-and-recovery-practice`, pipeline tooling release capabilities, `observability-pattern-adoption` | Possibly the specialist drafter of backup and recovery requirements. Releases its own tooling. Its Observability tooling engineer is consulted on patterns. It is told when a pattern is revised or withdrawn. |
| A&S 9 | `tech-experimentation-innovation` | `innovation-adoption-register` (capability, contract, tool design) | Still uses `tech.undecided.adoption-confirmation-source`; adoption now counts from shipped-component records. |
| A&S 14 | `tech-experimentation-innovation` | `cross-team-migration-method`, `migration-method-development` | Method and tooling are offered and bind only if approved as a standard. The evidence is the team's own record, sent to Shared services management, which is also told of a late method. |
| A&S 14 | `tech-delivery-practices-tooling` | `mandatory-change-tooling` and its cross-domain contract to Shared services management | Same as above. |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| A&S 3 | Who writes the "no business decision" reason is not stated. |
| A&S 2 | How a Product Team shares its records needs a context-map row and agreement from `pt-product-development`. |
| A&S 4 | Which specialist subdomain drafts backup and recovery requirements is not named. |
| A&S 4 | The decision does not name which Technical standards capability submits product ontology guideline proposals; it is read here as Standards proposal drafting. |
| A&S 8 | The decision does not name the capability that holds the review after a build-or-buy outcome is withdrawn. Whether a packaged innovation needs a licence record is not stated. |
| A&S 10 | The decision does not say whether the one approval of the billing integration is the change approval in Standard billing integration or the release approval in Component maintenance and release. Both tool designs keep their approve and publish operations, because removing one needs `permissions.yaml` regenerated. Whether the design system is released in Component maintenance and release is not stated. |
| A&S 12 | No withdraw operation was added to the reference architecture and observability pattern tool designs, because new operations need `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` regenerated. What makes an architecture retired, and who decides between revising and withdrawing a pattern, are not stated. No edge type says that retirement reads the register after publication. |
| A&S 8, 12 | The same applies to Component intake: no operation stops pending intake on a withdrawal. |
| All | The validators (`validate_catalog.py`, `validate_tools.py`) could not be run in this pass (no shell). Only error codes already defined in `errors.md` were used, and precondition and guarantee numbers were checked by hand. |

## Pass 2: rows from other domains

Paths are under `ontologies/technical/`. All files keep `status: draft`. No shell was available, so the validators were not run; `generate_tools.py` must be rerun for the changed outputs and guarantees in `accessibility-practice-guidance.yaml` and `pattern-catalog-curation.yaml`. Rows marked "already carried" were found in the files from the interrupted earlier run and were not repeated.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| bss-coaching-advice | CA 15 | contracts/billing-service-sourcing.md; capabilities/billing-service-sourcing.md | Already carried: the billing service is a bought product; subscriptions and non-payment stops sit elsewhere (guarantee 8). The Management contract `non-payment-service-stop` is not this domain's. |
| bss-data-management-security | DMS 6 | capabilities, contracts and policy of the recommendation and adoption register; component-advisory-and-withdrawal | Already carried: adopters found from each team's shipped-component inventory, source cited. |
| bss-data-management-security | DMS 17 | policies/one-register-of-recommendations-and-adoptions.md (point 6); register entry and contract | Already carried: one owning record per fact; the register refers to models and data assets and does not own them. |
| bss-procurement-advisory | PA 4 | capabilities/contracts build-or-buy-evaluation, vendor-and-licence-assessment | Already carried: reached by service request; Procurement buys what is shared (entry lines on service request and open question 4). |
| bss-procurement-advisory | PA 6 | licence-clearance-record-keeping, vendor-and-licence-assessment | Already carried: two records, each authoritative for its own, linked by component. |
| mgmt-shared-operations | SO1 | contracts/standards-proposal-drafting.md (guarantee 10) | Already carried: decided in Standards by Management Team consensus with the CTO's agreement; the capability decides nothing. |
| mgmt-shared-operations | SO2 (named in the SO1 row) | contracts/standards-proposal-drafting.md (precondition 6, guarantee 8, open question 3) | Already carried: the proposal records the comments of the teams it would bind. |
| mgmt-shared-operations | SO3 | contracts/standards-exception-advice.md; tools/operations/standards-exception-advice.yaml | Already carried: both not-permitted codes replace `mgmt.undecided.exception-to-policy-or-obligation-route` (guarantee 7; issue-exception-advice errors). |
| pt-customer-experience | CE 11 | capabilities, contracts, specifications and tools/operations of accessibility-practice-guidance | Applied: the practice covers help content and training and reaches Customer onboarding & education by a new context-map row (not added here). Contract: new input row, output row, guarantee 7, open question 1 settled, `tech.undecided.accessibility-practice-for-help-content` row removed. Specification: one scenario. Tool design: list operation now has a conditional input from `pt:subdomain/customer-onboarding-education`, an output to it, guarantee 7, and is closed. Sources add Customer Experience 11. |
| pt-finance | Finance 13 | capabilities/shared-vendor-selection.md | Applied: Procurement publishes shared vendors, a team considers them first and is not bound, this capability keeps selecting them, and a product's end leaves them untouched (exceptions, open question 5, source). No contract or specification change: no scenario or guarantee turns on it. |
| pt-product-development | PD 16 | capabilities/adr-method-and-templates.md; business-decision-traceability (entry open question 4) | Already carried: an architecture decision in a Product Team links to the team's consensus record. |
| pt-product-ontology | PO 18 | contracts/standards-proposal-drafting.md (precondition 6, guarantee 8) | Already carried: Product Teams' stewards are heard before a guideline change goes to Standards. The route between Technical standards and Standards stays with `mgmt-shared-operations`; no change to the Technical files beyond that. |
| tech-ai-agent-engineering | AAE 1, AAE 8 | policy one-register-of-recommendations-and-adoptions (point 4); recommendation-and-adoption-register; capabilities/contracts component-maintenance-and-release | Already carried for the register and the policy. Applied: AAE 8 added to the sources of the component-maintenance-and-release entry and contract (the scope text, guarantee 11 and the register entry guarantee 12 were already there). |
| tech-ai-agent-engineering | AAE 5 | capabilities/contracts/specification/tool design of ai-agent-standards-proposal | Already carried (A&S 4 and AAE 5): drafting is in Agent requirements drafting, this capability only submits. |
| tech-delivery-practices-tooling | A&S 4, 10, 11, 12 | not addressed to this domain | Their Pass 2 row is this domain's own pass 1 change in their files; nothing to apply here. |
| tech-delivery-practices-tooling | A&S 14 | not addressed to this domain | Same: their row carries my decision. |
| tech-experimentation-innovation | E&I 3, 7 | component-advisory-and-withdrawal (E&I 3, guarantee 9); standards-proposal-drafting (E&I 7); pattern-catalog-curation | Already carried for component-advisory-and-withdrawal and standards-proposal-drafting. Applied for pattern-catalog-curation (E&I 7): a packaged innovation reaches a standard proposal only through the pattern catalog once proven in use; exception, contract guarantee 8, one scenario. `architecture demonstration` and `pattern-catalog-curation` warnings: one owner per item is carried in component-advisory-and-withdrawal. |
| tech-experimentation-innovation | E&I 10 | capabilities, contracts, specification and tool design of pattern-catalog-curation | Applied (needs agreement given: no conflict with a recorded decision): a portability pattern enters only once generalized beyond one team and used in at least one product, and is catalogued marked "ontology check missing" until the ontology measure is defined. Contract: precondition 5, guarantees 6 and 7, error row (existing `tech.not-ready.catalog-pattern-not-confirmed`), open questions 1 and 2 narrowed. Specification: two scenarios. Tool design: approve operation preconditions and guarantees, input note and open note. The cross-domain contract for "portability patterns" is owned by the other side and is not edited. |
| tech-knowledge-engineering | KE 4, KE 10 | adr-method-and-templates, business-decision-traceability, decision-input-to-standards, recommendation-and-adoption-register | Already carried: ADR side of the agreed link with Specification & contract methods; ontology quality tooling is a component in the one register. |
| tech-knowledge-engineering | A&S 4, A&S 18 | not addressed to this domain | Their Pass 2 rows record this domain's own pass 1 changes in their files. |

Left over from this pass: the error code `tech.undecided.accessibility-practice-for-help-content` is no longer used in the accessibility files and can be retired in stage B once `grep` finds no other use. `tech.undecided.proven-in-use-not-defined` is narrowed to patterns that are not portability patterns; no new code was added.
