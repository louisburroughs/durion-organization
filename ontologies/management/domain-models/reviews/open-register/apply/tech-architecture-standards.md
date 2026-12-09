---
id: mgmt:domain-model/review/open-register/apply/tech-architecture-standards
status: draft
owner: Management Team (Governance)
---

# Open register apply: `tech-architecture-standards`

Items carried: mgmt-055, mgmt-060, tech-042, tech-043, tech-044, tech-045, tech-048, tech-049, tech-050, tech-051, tech-057, tech-070, tech-072, pt-085 (FINAL-SET.md), and the W rows tech-022, tech-023, tech-025, tech-028, tech-036, tech-037, tech-038 (register-technical.md). Items that name another agent first (tech-076, tech-077, tech-078, tech-079, tech-074, tech-081, mgmt-053, mgmt-075, mgmt-076, bss-068, pt-038) were left to it; where one touches my files it is listed under "Other domains' files". No P, R or E item was answered (tech-094 and tech-095 stay parked). I had no shell, so no check was run.

Source line added to every entry, contract and specification changed: `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)`. All files below are under `ontologies/technical/` and stay `status: draft`.

## Changed

| Item | File | What changed |
| --- | --- | --- |
| mgmt-055 | knowledge-catalog/capabilities/shared-vendor-selection.md | New exception: a vendor that passes the checks but will not sign on acceptable terms returns as "returned: terms not agreed" on the same row; open question 3 and the "not settled" list closed |
| mgmt-055, mgmt-060 | knowledge-catalog/contracts/shared-vendor-selection.md | Return input widened; new guarantee 10 (no new event, no new Technical operation, received by the existing re-recommendation path); new error row; open question 3 closed |
| mgmt-055, mgmt-060 | knowledge-catalog/specifications/shared-vendor-selection.feature | New scenario "A vendor that passes the checks but will not sign on acceptable terms returns to the Technical Team"; header no longer lists the point as undecided |
| mgmt-055, mgmt-060 | tools/operations/shared-vendor-selection.yaml | Error `tech.not-ready.vendor-selection-returned-terms-not-agreed` on hand-over and read; guarantee 10 on hand-over; withdraw note updated. No operation and no event added |
| mgmt-055, mgmt-060 | knowledge-catalog/contracts/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on.md | New row "A vendor returned because terms were not agreed"; the "nothing else flows back" row narrowed to a decision to exit; open question 4 updated |
| mgmt-055 | knowledge-catalog/capabilities/build-or-buy-evaluation.md, contracts/build-or-buy-evaluation.md, specifications/build-or-buy-evaluation.feature | "Returned: terms not agreed" confirmed or changed here like "returned: checks failed" (guarantee 12; new scenario) |
| tech-044 | knowledge-catalog/capabilities/build-or-buy-evaluation.md, contracts/build-or-buy-evaluation.md (guarantee 7), specifications/build-or-buy-evaluation.feature, tools/operations/build-or-buy-evaluation.yaml | Build-or-buy evaluation holds the review of components in the maintained set that rest on a withdrawn outcome; nothing removed automatically; no new capability; Component advisory and withdrawal stays limited to a fault in a shared component |
| tech-044, tech-045 | knowledge-catalog/capabilities/component-intake.md | Open questions 1 and 2 closed: a packaged innovation needs a licence record; Build-or-buy evaluation holds the review after a withdrawal |
| tech-045 | knowledge-catalog/capabilities/licence-clearance-record-keeping.md, contracts/licence-clearance-record-keeping.md (new guarantee 7), specifications/licence-clearance-record-keeping.feature, tools/operations/licence-clearance-record-keeping.yaml | A packaged innovation entering the maintained set needs a record (third-party material licences and its own release licence), whether or not advice was given |
| tech-048 | knowledge-catalog/capabilities/standard-billing-integration.md, contracts/standard-billing-integration.md, specifications/standard-billing-integration.feature | The one approval is the release approval in Component maintenance and release; this capability has no approval of its own; open question 9 and contract open question 8 closed |
| tech-048 | tools/operations/standard-billing-integration.yaml | Operation `approve-integration-change` removed (a comment records why); `tech.undecided.billing-integration-checks-before-release` moved to the publish operation; approval wording on propose and publish points to the release approval. The decline operation is kept |
| tech-048 | knowledge-catalog/capabilities/component-maintenance-and-release.md, contracts/component-maintenance-and-release.md (guarantees 9 and 13), specifications/component-maintenance-and-release.feature, tools/operations/component-maintenance-and-release.yaml | The release approval here is the one approval for the billing integration; the design system is released here too after design quality is checked |
| tech-048 | knowledge-catalog/capabilities/design-system-maintenance.md, contracts/design-system-maintenance.md (new guarantee 7; co-approval error row removed), specifications/design-system-maintenance.feature, tools/operations/design-system-maintenance.yaml | Design system maintenance prepares and checks design quality before the release approval given in Component maintenance and release; co-approval open question closed; `tech.undecided.design-system-release-co-approval` no longer used |
| tech-049, tech-050 | knowledge-catalog/capabilities/reference-architecture-publication.md, contracts/reference-architecture-publication.md, specifications/reference-architecture-publication.feature, tools/operations/reference-architecture-publication.yaml | Retirement test (no longer proven in use, superseded by a published replacement, or a dependency withdrawn); this capability decides to withdraw; Pattern catalog curation decides on the pattern on notice; register read at retirement is the existing `uses` edge; who decides stays parked (tech-095) |
| tech-049 | knowledge-catalog/capabilities/pattern-catalog-curation.md, contracts/pattern-catalog-curation.md (new guarantee 9), specifications/pattern-catalog-curation.feature | Decides to revise or withdraw the matching pattern on notice of a reference architecture's retirement |
| pt-085, tech-050 | knowledge-catalog/capabilities/recommendation-and-adoption-register.md, contracts/recommendation-and-adoption-register.md (new guarantee 15), specifications/recommendation-and-adoption-register.feature, tools/operations/recommendation-and-adoption-register.yaml | A team's own purchase of a recommended component is recorded as an adoption, as for any adopter; ordering under a shared contract adds no approval gate |
| tech-043 | knowledge-catalog/capabilities/standards-proposal-drafting.md, contracts/standards-proposal-drafting.md, specifications/standards-proposal-drafting.feature | Confirmed as the capability that submits product ontology guideline proposals, with `product-ontology-guideline-drafting` handing its draft to it; open question 10 closed |
| tech-042 | knowledge-catalog/capabilities/backup-and-recovery-requirements-proposal.md, contracts/backup-and-recovery-requirements-proposal.md, specifications/backup-and-recovery-requirements-proposal.feature, tools/operations/backup-and-recovery-requirements-proposal.yaml | Reliability & observability practices drafts (through `backup-and-recovery-practice`); this capability only submits; Records management & retention and Security policy & risk review before it goes to Standards; open question 3 closed; the drafting operation here is marked for its owner (not removed) |
| tech-057 | knowledge-catalog/capabilities/adr-method-and-templates.md, capabilities/business-decision-traceability.md | The ADR-DDR link carries identifiers only, in both directions; the ADR's link to its business decision stays in `business-decision-traceability`; neither practice changes or approves the other's records |
| tech-072 | knowledge-catalog/capabilities/standards-exception-advice.md | Names the new stage "Advice on the technical effect of a standards exception" of `mgmt:journey/certification-and-external-audit` (graph change below); roles in the stage are an R row, parked |
| tech-051, tech-070 | none | Already carried: the Product engineering to Architecture decision practice (ADRs) row exists on the Technical side (line 168 of the Technical map); `placed-person-admission.yaml` and its entry already state `build` in the team register (tech-070) |
| tech-072 (c) | none | No change to `tech:journey/shared-component-lifecycle`, as decided |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
| --- | --- | --- |
| tech-050 | Technical | Add edge `tech:capability/reference-architecture-publication` `uses` `tech:capability/recommendation-and-adoption-register` (props: `note: "Reads the adopting teams at retirement (stage 6 of tech:journey/reference-architecture-lifecycle)"`). Keep the existing `precedes` edge between the two |
| tech-049 | Technical | Add edge `tech:capability/reference-architecture-publication` `triggers` `tech:capability/pattern-catalog-curation` (notice of retirement; the existing `triggers` edge to `tech:capability/observability-pattern-design` stays). Add `tech:capability/pattern-catalog-curation` to stage 6 "Retirement of a superseded architecture" of `tech:journey/reference-architecture-lifecycle` (`uses`, `props.stage: 6`) |
| tech-043 | Technical | Add edge `tech:capability/product-ontology-guideline-drafting` `precedes` `tech:capability/standards-proposal-drafting` (the hand-over of the draft), if no typed edge between the two exists |
| tech-048 | Technical | Add edge `tech:capability/design-system-maintenance` `precedes` `tech:capability/component-maintenance-and-release` (design quality is checked before the release approval). The edge `tech:capability/standard-billing-integration` `precedes` `tech:capability/component-maintenance-and-release` already exists |
| tech-072 (b) | Management | In `mgmt:journey/certification-and-external-audit` insert between stage 4 and stage 5 a stage named "Advice on the technical effect of a standards exception" with a `uses` edge to `tech:capability/standards-exception-advice` (a new stage 5; the correction of findings becomes stage 6 and later stages move by one). Roles are an R row: leave them open. Needs agreement from `mgmt-shared-operations` (the Management graph is its steward's) |
| tech-044 | Technical | None. No new node: `tech:capability/build-or-buy-evaluation` holds the review; `tech:capability/component-advisory-and-withdrawal` unchanged |
| mgmt-055, mgmt-060 | Technical | None. No new edge: the return is carried on the existing Procurement row and the existing re-recommendation path of `tech:capability/shared-vendor-selection` |
| tech-045 | Technical | None. The edge `tech:capability/licence-clearance-record-keeping` to `tech:capability/component-intake` (`requires`, already decided) covers packaged innovations; no change |

## Error codes needed

| Item | Team | Code | Meaning |
| --- | --- | --- | --- |
| mgmt-055 | Technical | `tech.not-ready.vendor-selection-returned-terms-not-agreed` (new, used in the shared-vendor-selection contract and tool design) | The recommended vendor passed the vendor checks but will not sign on acceptable terms; Procurement recorded "returned: terms not agreed". The recommendation stands as "returned"; nothing is contracted and no hand-over stands on it. Next: Build-or-buy evaluation confirms or changes the recommendation |
| tech-022 | Technical | `tech.undecided.selected-vendor-fails-later-check` (retire) | Retire under the rule of mgmt-099: no contract or tool design uses it (checked by search on 9 December 2026: only `errors.md`, review notes and competency questions name it). Replacement: `tech.not-ready.vendor-selection-returned-checks-failed`. Flag the competency questions that cite it for retest |
| tech-023 | Technical | `tech.withdrawn.vendor-selection-withdrawn` (reword, `errors.md` line 189) | Drop "How Procurement is told is open": Procurement is told on the existing selection row (L4). The two competency questions (lines 545 and 621) are flagged for retest |
| tech-025 | Technical | `tech.undecided.accessibility-practice-for-help-content` (retire) | Retire under the mgmt-099 rule: no contract or tool design uses it; the competency question that cites it is flagged for retest |
| tech-048 | Technical | `tech.undecided.design-system-release-co-approval` (retire) | Retire under the mgmt-099 rule: the contract and tool design of `design-system-maintenance` no longer use it (decided: the release approval is given in Component maintenance and release). No replacement; flag any competency question or review note that cites it |
| tech-028 | Technical | the Technical rows the decisions settle (39, of which 33 cited only in competency questions or review notes) | By the mgmt-099 rule a mention in a competency question or review note no longer blocks retiring. The steward lists the codes no contract or tool design uses, marks each retired with its replacement and the deciding record, and flags the competency questions for retest. I did not enumerate the 39 (no shell); see Open points |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| tech-042 | Technical, Reliability & observability practices | Technical, Technical standards | Drafted backup and recovery requirements, for submission | Customer-supplier (Technical-internal; row to be drawn in the Technical map only) |
| tech-043 | Technical, Ontology engineering methods | Technical, Technical standards | Drafted product ontology guideline proposals, for submission | Customer-supplier (Technical map only) |
| tech-077 (touches my subdomain) | Technical, Reliability & observability practices | Technical, Reference architectures & patterns | Return flow: consultation on a pattern by the Observability tooling engineer role, before it is approved (making the "observability patterns" row two-way) | Customer-supplier, two-way. Owner `tech-delivery-practices-tooling`; I give my side here |
| mgmt-055 | Management, Procurement | Technical, Component sourcing (build or buy) | Wording of the existing row "A vendor that fails the supplier risk assessment or exit plan, returned for a new recommendation" widened to "...fails a check, or passes the checks but will not sign on acceptable terms" (reject the idea of a new row: same row) | Existing customer-supplier row, wording only, both maps |
| pt-085 | Product Team, Purchasing & outside services | Management, Procurement | Wording only: a team orders under a shared vendor's contract through Procurement for what that contract covers; no separate contract with the shared vendor for it; no approval gate added | Existing row, wording only. The remainder is parked in the Management and Product Team context-map open questions (FINAL-SET says so) |
| tech-051 | Product Team, Product engineering | Technical, Architecture decision practice (ADRs) | "architecture decision records the team chooses to share" (voluntary, never a gate) | Already in the Technical map; the Product Team side is `pt-product-development`'s, none to add here |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| tech-057, tech-058 | Technical | The Specification & contract methods subdomain's wording "ADR and DDR practice" becomes "DDR practice" (Knowledge Engineering section; `tech-knowledge-engineering` owns it, listed because my catalog entries cite the old wording) |
| tech-037 | Technical | Not changed: the Decisions-from-review row "What are the answers to the steward survey's questions for this team?" is a Decisions row; changing it needs The Board's or the main session's go-ahead (left as it is) |
| tech-042, tech-043, tech-044, tech-045, tech-048, tech-049, tech-050 | Technical | No open question of these items is in the Technical domain map text I could find; the answers are recorded in the open-register Decisions-from-review row already added. Nothing to move |

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| tech-078 | `tech-delivery-practices-tooling` | knowledge-catalog/capabilities, contracts and tool design of `mandatory-change-tooling` | Extend the notice of a late method to late tooling on the same row (Shared services management told); close open question 8 of that contract. Named with me in the final answer; the capability is Delivery Practices & Tooling's, so not edited |
| tech-077 | `tech-delivery-practices-tooling` | Technical context-map row "observability patterns" and `observability-pattern-design` contract | Two-way row and the return flow; see the context-map table |
| mgmt-060 | `mgmt-shared-operations` | `mgmt:capability/supplier-risk-and-exit-planning` entry, specification, contract, tool design | Add the record operation `record-vendor-return` and carry the return, including "returned: terms not agreed", on the cross-domain contract for the existing Procurement row to the Technical Team |
| mgmt-055 | `mgmt-shared-operations` | Management copy of the cross-domain contract and Procurement's entry | "Returned: terms not agreed" is recorded by Procurement and goes to the Technical Team on the same row as a failed check |
| tech-072 (b) | `mgmt-shared-operations` | `mgmt:journey/certification-and-external-audit` in the Management graph | The new stage (see Graph changes needed) |
| tech-043 | `tech-knowledge-engineering` | `product-ontology-guideline-drafting` entry and contract | State that the draft is handed to `standards-proposal-drafting`, which submits |
| tech-057 | `tech-knowledge-engineering` | `adr-and-ddr-practice` files | Already carry tech-057 and tech-058 (done by that agent); nothing further |
| tech-048 | `tech-delivery-practices-tooling`, `tech-ai-agent-engineering` | Journeys that release tooling products do not embed (AAE 8, AAE 11, DPT 4) | Changed by those owners per tech-072 (c); not touched here |
| tech-049 | `pt-product-development` | `pt:capability/architecture-and-framework-selection` contract | None required: a retired architecture binds no team; adopters are told from the register |
| pt-085 | `pt-finance` | `pt:capability/team-vendor-management` and `product-purchasing` | State the ordering-under-a-shared-contract clause and that a team's own purchase of a recommended component is recorded as an adoption (no report asked of the team: the register reads the shipped-component record) |
| tech-070 | `tech-team-management` | `placed-person-admission` | Already carried; nothing further |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| tech-031 (A&S 8 and A&S 12 parts) | The register names `tech-delivery-practices-tooling` first, so I did not add the operations: a stop-pending-intake operation in Component intake on a withdrawal, and a withdraw operation for reference architecture and observability pattern designs. tech-044 and tech-049 now make both clear; the owner can add them and regenerate `permissions.yaml` |
| tech-028 | 39 Technical code rows: enumerating them needs the grep of every contract and tool design; no shell was available. The rule is now settled by mgmt-099 and the stage 2 steward applies it |
| tech-036 | Competency questions citing retired codes or old stage numbers are flagged for retest by the mgmt-099 rule; I did not retest them (no agent run in this pass) and did not rewrite review-note citations, which are historical under that rule |
| tech-038 | 72 Technical events no tool design consumes: needs `validate_tools.py` output; not done. Events I changed or touched add none |
| tech-048 | The tool design for `design-system-maintenance` keeps the operation name `approve-design-system-release` (the design quality check), whose name now reads wrongly; renaming it needs `permissions.yaml` regenerated and is for the steward to decide. The unused `decline` approval wording on `standard-billing-integration` was kept |
| tech-042 | The drafting operation in `backup-and-recovery-requirements-proposal.yaml` is marked, not removed, because the decision does not say whether the operation moves wholesale to `backup-and-recovery-practice` |
| tech-049 | Which role decides between revising and withdrawing a pattern: R row (tech-095), parked. The role in stage 3 of `architecture-decision-recording` (tech-072 (a)) is an R row, parked (tech-094) |
| mgmt-055 | A decision to exit a vendor stays open (Management domain map open question 4) |
| tech-062, tech-089, tech-091 and other P, R and E items | Not answered; none changes my files |
