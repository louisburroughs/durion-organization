---
id: mgmt:domain-model/review/survey-knock-on/tech-ai-agent-engineering
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, pass 1: AI & Agent Engineering (Technical Team)

Decisions: `ontologies/technical/domain-models/decisions-steward-survey.md`, rows AI & Agent Engineering 1 to 12 (AAE1 to AAE12). Rows "other 13, 14, 15, 17, 19 and 20" are "Same as" rows and were skipped; "other 16" belongs to Knowledge Engineering's catalog error correction and "other 18" to Customer Experience, so neither touches a capability `part_of` this domain. All edited files keep `status: draft`, and each carries the decision in its sources. Paths below are relative to `ontologies/technical/`.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| AAE1, AAE2, AAE3, AAE8 | knowledge-catalog/capabilities/generator-fault-notification.md | Generators are in the one register; the warning goes at once with the risk and a workaround, and the corrected version follows; regeneration is advised, not required; over-granting is referred to BSS Data Management & Security; release goes through MCP tool catalog generation; open questions 1, 2, 5, 6 and 9 updated |
| AAE2, AAE3 | knowledge-catalog/specifications/generator-fault-notification.feature | 2 scenarios added (warning before the corrected version; over-grant referral); "requires nothing" changed to "advised, not required" |
| AAE1, AAE2, AAE3, AAE8 | knowledge-catalog/contracts/generator-fault-notification.md | New referral output; precondition 4 and guarantee 5 reworded; guarantees 8 and 9 added; three undecided rows removed; the missing-permission row replaced by a declined code; security-referral row reworded; open questions updated |
| AAE2, AAE3, AAE4 | tools/operations/generator-fault-notification.yaml | Propose op uses the new declined code; approve op gains the referral output to BSS Data Management & Security, guarantees updated, undecided codes removed; notes updated |
| AAE1, AAE2, AAE12 | knowledge-catalog/capabilities/agent-tooling-fault-notification.md | Register; warning at once; advised, not required; confirmed faults handed to agent tooling fault correction; incident data rule; open questions 2, 5, 6 and 9 updated |
| AAE2 | knowledge-catalog/specifications/agent-tooling-fault-notification.feature | Scenarios for the warning before the corrected version and the hand-over to fault correction; "advised, not required" |
| AAE1, AAE2, AAE12 | knowledge-catalog/contracts/agent-tooling-fault-notification.md | Guarantees 8 and 9; what-counts row removed; corrected-version row reworded to withdrawal only; incident data input updated; open questions updated |
| AAE2 | tools/operations/agent-tooling-fault-notification.yaml | What-counts code removed; approve guarantees updated; notes updated |
| AAE1, AAE3, AAE4, AAE8 | knowledge-catalog/capabilities/mcp-tool-catalog-generation.md | Left-out operations reported without stopping delivery; owning approval and withdrawal; register; permission-mapping test before release, release waits on it; open questions 1 to 3 updated |
| AAE1, AAE3, AAE4, AAE8 | knowledge-catalog/specifications/mcp-tool-catalog-generation.feature | 5 scenarios added (test waits; over-grant referral; register entry; failed validation withdraws approval; left out and reported) |
| AAE1, AAE3, AAE4, AAE8 | knowledge-catalog/contracts/mcp-tool-catalog-generation.md | Input "The permission-mapping rules"; outputs for register entry, referral and left-out report; precondition 4 and guarantee 2 updated; guarantees 6 to 8 added; undecided rows replaced by four new codes |
| AAE1, AAE3, AAE4, AAE8 | tools/operations/mcp-tool-catalog-generation.yaml | Propose and approve ops closed; register output; new ops `check-generator-permission-mapping` (query, open) and `withdraw-generator-approval` |
| AAE4 | knowledge-catalog/capabilities/generator-validation-for-other-languages.md | Only other-language MCP generators; an MCP specification change resets the finding to "not yet validated"; open questions 1 and 2 decided |
| AAE4 | knowledge-catalog/specifications/generator-validation-for-other-languages.feature | 2 scenarios added |
| AAE4 | knowledge-catalog/contracts/generator-validation-for-other-languages.md | Guarantees 5 and 6; equivalence undecided code replaced by a not-ready code; outside row extended; related edge from MCP specification tracking now `triggers` |
| AAE4 | tools/operations/generator-validation-for-other-languages.yaml | Record and read ops use the new code; guarantees and notes updated |
| AAE5 (as amended with Architecture & Standards 4) | knowledge-catalog/capabilities/agent-requirements-drafting.md | Draft goes to AI agent standards proposal, then Technical standards; a draft is not evaluation criteria; open questions 1, 3 and 4 updated |
| AAE5 | knowledge-catalog/specifications/agent-requirements-drafting.feature | 2 scenarios added |
| AAE5 | knowledge-catalog/contracts/agent-requirements-drafting.md | Output and guarantee 5 reworded; guarantee 6; proposed-requirements row replaced by a declined code; split row removed; related edge from AI agent standards proposal added |
| AAE5 | tools/operations/agent-requirements-drafting.yaml | Read op closed with the new code; split code removed; propose op reworded |
| AAE1, AAE5, AAE8, AAE12 | knowledge-catalog/capabilities/agent-evaluation-tooling.md | Criteria supplied by the Product Team from its catalog and approved standards; owning approval, withdrawal and register |
| AAE5, AAE8, AAE1 | knowledge-catalog/specifications/agent-evaluation-tooling.feature | 3 scenarios added |
| AAE1, AAE5, AAE8, AAE12 | knowledge-catalog/contracts/agent-evaluation-tooling.md | Criteria input reworded; precondition 2 "To run"; guarantees 6 to 8; two new codes; test data row updated |
| AAE1, AAE5, AAE8 | tools/operations/agent-evaluation-tooling.yaml | Propose op loses the criteria input; approve op gains register output; new op `withdraw-agent-evaluation-tooling-approval` |
| AAE1, AAE6, AAE8, AAE12 | knowledge-catalog/capabilities/agent-action-trail-tooling.md | Trail and reader built here; fitted by Reliability & observability only after sandbox demonstration and release; Security monitoring gets what Business Support decides |
| AAE6, AAE8, AAE1 | knowledge-catalog/specifications/agent-action-trail-tooling.feature | 4 scenarios added |
| AAE1, AAE6, AAE8 | knowledge-catalog/contracts/agent-action-trail-tooling.md | Monitoring input removed; outputs for fitting and the register; guarantees 7 to 9; split undecided row replaced; related edge now observability `requires` trail tooling |
| AAE1, AAE6, AAE8 | tools/operations/agent-action-trail-tooling.yaml | Propose op input removed; approve op register output; new ops `hand-over-trail-tooling-for-monitoring` (open) and `withdraw-agent-action-trail-tooling-approval` |
| AAE1, AAE7, AAE8 | knowledge-catalog/capabilities/model-integration.md | Procurement holds a shared contract with an account per team; owning approval; Component maintenance and release only for a shared embedded component; open questions 2, 3 and 5 updated |
| AAE7, AAE8, AAE1 | knowledge-catalog/specifications/model-integration.feature | 3 scenarios added |
| AAE1, AAE7, AAE8 | knowledge-catalog/contracts/model-integration.md | Guarantees 6 to 8; account-holder row replaced by an outside row; release row reworded; withdrawn row added |
| AAE1, AAE7, AAE8 | tools/operations/model-integration.yaml | Request op closed; approve op register output; new op `withdraw-model-integration-approval` |
| AAE1, AAE9, AAE12 | knowledge-catalog/capabilities/agent-framework-evaluation.md | Recommendation decided here after the stage 2 checks; early-trial rule; demonstration left to Adoption support; open questions 2, 3 and 6 updated |
| AAE9 | knowledge-catalog/specifications/agent-framework-evaluation.feature | 4 scenarios added |
| AAE9, AAE12 | knowledge-catalog/contracts/agent-framework-evaluation.md | 2 inputs, recommendation output; preconditions 4 and 5; guarantees 4 and 6 to 8; three new codes; related edges updated |
| AAE9 | tools/operations/agent-framework-evaluation.yaml | Trial op gets licence input, preconditions and new codes; new op `record-framework-recommendation`; header updated |
| AAE1, AAE8, AAE11, AAE12 | knowledge-catalog/capabilities/agent-tooling-from-methods.md | Selection once used beyond origin; full innovation path; approval and withdrawal; register; test data; open questions 1, 3 and 4 updated |
| AAE1, AAE8, AAE11, AAE12 | knowledge-catalog/specifications/agent-tooling-from-methods.feature | 4 scenarios added (selection beyond origin; full path; withdrawal on failure; register); header updated |
| AAE1, AAE8, AAE11, AAE12 | knowledge-catalog/contracts/agent-tooling-from-methods.md | Selection and test data inputs reworded; withdrawal and register outputs; precondition 2; guarantees 7 to 10; not-ready and withdrawn rows; open questions 1, 3 and 4 updated |
| AAE1, AAE8, AAE11, AAE12 | tools/operations/agent-tooling-from-methods.yaml | Selection op gains precondition 2 and the not-ready code; build op test-data rule; approve op register output and guarantees; new op `withdraw-method-tooling-approval` |
| AAE1, AAE2, AAE8, AAE11, AAE12 | knowledge-catalog/capabilities/customer-off-boarding-automation-tooling.md | Full innovation path for tooling built from another team's process; owning approval and withdrawal; register; sandbox data, breach and retest, records before retirement; open questions 4 to 6 updated |
| AAE1, AAE8, AAE11, AAE12 | knowledge-catalog/specifications/customer-off-boarding-automation-tooling.feature | 5 scenarios added (no customer data in test; retest after breach; full path; withdrawal; register); header updated |
| AAE1, AAE8, AAE11, AAE12 | knowledge-catalog/contracts/customer-off-boarding-automation-tooling.md | Withdrawal and register outputs; guarantees 7 to 9; sandbox data row reworded; retest and withdrawn rows; open questions 4 to 6 updated |
| AAE1, AAE8, AAE11, AAE12 | tools/operations/customer-off-boarding-automation-tooling.yaml | Retest code; register output; guarantees updated; new op `withdraw-off-boarding-tools-approval` |
| AAE10 | knowledge-catalog/capabilities/ambiguity-detection.md | Criteria first from the Ontology methodologist; trial and missed-ambiguity test before approval; open questions 1 and 2 updated |
| AAE10 | knowledge-catalog/specifications/ambiguity-detection.feature | 2 scenarios added (criteria first; trial and test before approval); header updated |
| AAE10 | knowledge-catalog/contracts/ambiguity-detection.md | Criteria input now needed always; test results input; preconditions 2 and 4; guarantee 7; criteria undecided row replaced by a not-ready code; new not-ready row; open questions 1 and 2 updated |
| AAE10 | tools/operations/ambiguity-detection.yaml | Propose op precondition 4, guarantee 7 and new code; approve op gains the test results input and new code |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| AAE4 | Technical | Edge `tech:capability/mcp-specification-tracking` precedes `tech:capability/generator-validation-for-other-languages`: change to `triggers` (applied) |
| AAE5 | Technical | Add `tech:capability/ai-agent-standards-proposal` requires `tech:capability/agent-requirements-drafting` (applied) |
| AAE6 | Technical | Replace `agent-action-trail-tooling` precedes `agent-action-observability` with `agent-action-observability` requires `agent-action-trail-tooling` (applied) |
| AAE9 | Technical | Replace `vendor-and-licence-assessment` precedes `agent-framework-evaluation` with `agent-framework-evaluation` requires `vendor-and-licence-assessment` (for the recommendation) (applied) |
| AAE9 | Technical | Add `agent-framework-evaluation` precedes `recommendation-and-adoption-register` and precedes `adoption-support` (applied) |
| AAE9 | Technical | `tech:journey/agent-framework-recommendation`: stage 5 uses `agent-framework-evaluation` (the recommendation is decided there) (applied) |
| AAE3, AAE8 | Technical | `tech:journey/mcp-generator-release`: stage 3 uses `mcp-tool-catalog-generation` (permission-mapping test) and the gap is removed; stage 5 replaces `component-maintenance-and-release` with `mcp-tool-catalog-generation` (keep the register) (applied) |
| AAE8 | Technical | `tech:journey/model-integration-provision` stage 5: `component-maintenance-and-release` only where agreed as a shared embedded component; otherwise `model-integration` (applied) |
| AAE8 | Technical | `tech:journey/agent-action-trail-tooling-release` stage 4: replace `component-maintenance-and-release` with `agent-action-trail-tooling` (applied) |
| AAE8, AAE11 | Technical | `tech:journey/off-boarding-automation-release`: stage 5 replaces `component-maintenance-and-release` with `customer-off-boarding-automation-tooling`; add the full innovation path stages (validation, reuse readiness, licence check, component intake, adoption documentation, Component adoption support) (applied in part: stage 5 now uses `customer-off-boarding-automation-tooling`; not applied: the added innovation-path stages (the row gives no stage names, order or roles, and stage 5 is not the only place they could go)) |
| AAE11 | Technical | `tech:journey/domain-agent-tooling-release`: trigger "in enough use" becomes "used beyond its origin"; stage 5 adds `reuse-readiness-assessment`, `vendor-and-licence-assessment`, `component-intake`; stage 6 replaces `adoption-support` and `pt:capability/rag-source-curation` with `component-adoption-support` (applied) |
| AAE2 | Technical | `tech:journey/generator-fault-correction`: outcome "has regenerated" becomes "is advised to regenerate"; stage 2 gap partly answered (warning at once with risk and workaround) (applied in part: outcome changed; not applied: stage 2 gap (the row names no exact change to it)) |
| AAE2 | Technical | `tech:journey/agent-incident-learning` stage 4: a hand-over of confirmed faults to `agent-tooling-fault-correction` (not applied: `agent-tooling-fault-correction` is not a node in the graph (no id, no label or `part_of` given)) |
| AAE5 | Technical | `tech:journey/agent-evaluation-tooling-release`: trigger drops "or proposed" (criteria come from the Product Team's catalog and approved standards); the stage 1 use of `agent-requirements-drafting` to be reviewed (applied in part: trigger changed; the stage 1 use is "to be reviewed" and names no change, not applied) |
| AAE10 | Technical | `tech:journey/domain-agent-method-release`: approval of a method version waits on the trial (stage 4) and a missed-ambiguity test; stage 5 gap "no capability defines how a method is tested" partly answered (not applied: names no exact change (no stage, capability or id for the trial or the missed-ambiguity test)) |
| AAE10 | Technical | Add `tech:capability/ambiguity-detection` requires the Ontology methodologist's criteria (a typed edge to the Knowledge Engineering capability that writes them, once named) (not applied: the Knowledge Engineering capability that writes the criteria is "once named"; no exact id) |
| AAE2, AAE8 | Technical | `tech:capability/generator-fault-notification` description: "releases a corrected generator" is out of date (release goes through MCP tool catalog generation) (applied) |
| AAE5 | Technical | `tech:capability/ai-agent-standards-proposal` description: "Drafting and proposing" becomes "Proposing" (drafting sits in Agent requirements drafting) (applied) |
| AAE9 | Technical | `tech:capability/agent-framework-evaluation` description: "demonstrates" is out of date (Adoption support demonstrates) (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| AAE4 | Technical | `tech.declined.left-out-operation-is-not-a-generator-fault` | An operation left out for lacking documentation or a permissions.yaml entry is reported as a generator fault; it is a reported omission, not a fault (applied) |
| AAE3 | Technical | `tech.not-ready.permission-mapping-standard-not-approved` | A generator version is to be tested or released and no approved standard sets the permission-mapping rules (applied) |
| AAE3 | Technical | `tech.declined.permission-mapping-test-failed` | A generator version failed the permission-mapping test; release waits (applied) |
| AAE3 | Technical | `tech.declined.permission-mapping-grants-beyond-permissions-file` | A generated mapping grants more than permissions.yaml allows; release waits and the case is referred to BSS Data Management & Security (applied) |
| AAE8 | Technical | `tech.withdrawn.generator-approval-withdrawn` | A failed validation or packaging withdrew a generator version's approval (applied) |
| AAE4 | Technical | `tech.not-ready.other-language-generator-not-yet-validated` | An other-language MCP generator is relied on after an MCP specification change, before it is validated again (applied) |
| AAE5 | Technical | `tech.declined.draft-requirements-not-evaluation-criteria` | A draft of AI agent requirements is offered as evaluation criteria; criteria come from the Product Team's catalog and approved standards (applied) |
| AAE8 | Technical | `tech.withdrawn.agent-tooling-approval-withdrawn` | A failed validation or packaging withdrew the approval of agent or automation tooling (evaluation tooling, method tooling, off-boarding tools) (applied) |
| AAE6 | Technical | `tech.not-ready.trail-tooling-not-demonstrated-and-released` | Trail tooling is to be fitted by Reliability & observability before it was demonstrated in a sandbox and released (applied) |
| AAE9 | Technical | `tech.not-ready.trial-awaits-licence-clearance` | An early trial is asked for and the licence does not allow evaluation use without someone signing for Durion (applied) |
| AAE9 | Technical | `tech.declined.customer-data-in-early-trial` | Customer data is to be used in an early trial (applied) |
| AAE9 | Technical | `tech.not-ready.recommendation-awaits-stage-two-checks` | A recommendation is to be decided before the vendor, licence and security checks are done (applied) |
| AAE11 | Technical | `tech.not-ready.method-not-used-beyond-origin` | A method is to be selected for tooling and is used only by the team it came from (applied) |
| AAE12 | Technical | `tech.not-ready.retest-after-sandbox-breach` | Tools were tested in a sandbox found to hold forbidden data and have not been tested again (applied) |
| AAE10 | Technical | `tech.not-ready.ambiguity-criteria-not-written` | A method version is to be designed before the Ontology methodologist has written the ambiguity criteria (applied) |
| AAE10 | Technical | `tech.not-ready.method-version-not-trialled-and-tested` | A method version is to be approved before it passed a trial and a missed-ambiguity test (applied) |
| AAE2 | Technical | `tech.undecided.generator-warning-and-release-order` | Retire: no longer used in this domain's files (check other uses first) (not applied: tech.undecided.generator-warning-and-release-order is still used in competency-questions.md) |
| AAE8 | Technical | `tech.undecided.generator-release-route-not-decided` | Retire: as above (not applied: tech.undecided.generator-release-route-not-decided is still used in mcp-specification-change-uptake.md, competency-questions.md) |
| AAE3 | Technical | `tech.undecided.generator-security-check-not-defined` | Retire: as above (not applied: tech.undecided.generator-security-check-not-defined is still used in graph.yaml, competency-questions.md, security-policy-incorporation.md and 1 more) |
| AAE4 | Technical | `tech.undecided.missing-permission-entry-handling-not-defined` | Retire: as above (not applied: tech.undecided.missing-permission-entry-handling-not-defined is still used in competency-questions.md, mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators.md, tool-catalog-refresh-in-pipelines.md and 1 more) |
| AAE4 | Technical | `tech.undecided.equivalence-after-specification-change-not-defined` | Retire: as above (not applied: tech.undecided.equivalence-after-specification-change-not-defined is still used in competency-questions.md) |
| AAE5 | Technical | `tech.undecided.agent-requirements-drafting-and-proposal-split` | Retire: as above (not applied: tech.undecided.agent-requirements-drafting-and-proposal-split is still used in competency-questions.md) |
| AAE9 | Technical | `tech.undecided.trial-before-stage-two-checks` | Retire: as above (not applied: tech.undecided.trial-before-stage-two-checks is still used in agent-framework-recommendation.md, competency-questions.md) |
| AAE6 | Technical | `tech.undecided.trail-and-observability-split` | Retire: as above (not applied: tech.undecided.trail-and-observability-split is still used in agent-and-service-identity-lifecycle.md, agent-action-trail-tooling-release.md, competency-questions.md) |
| AAE7 | Technical | `tech.undecided.model-provider-account-holder-not-decided` | Retire: as above (not applied: tech.undecided.model-provider-account-holder-not-decided is still used in competency-questions.md) |
| AAE5 | Technical | `tech.undecided.proposed-requirements-as-evaluation-criteria` | Retire: as above (not applied: tech.undecided.proposed-requirements-as-evaluation-criteria is still used in competency-questions.md) |
| AAE2 | Technical | `tech.undecided.what-counts-as-a-recommendation` | No longer used in this domain's contracts; retire only if no other domain uses it (not applied: tech.undecided.what-counts-as-a-recommendation is still used in corporate-brand-change.md, graph.yaml, domain-agent-tooling-release.md and 17 more) |
| AAE10 | Technical | `tech.undecided.ambiguity-criteria-not-defined` | Retire: replaced by `tech.not-ready.ambiguity-criteria-not-written` (not applied: tech.undecided.ambiguity-criteria-not-defined is still used in competency-questions.md, ambiguity-detection.md) |
| AAE12 | Technical | `tech.undecided.sandbox-data-rules-not-stated` | Update meaning: no customer or personal data unless Business Support's policy allows; only what that policy allows is undecided (applied) |
| AAE3 | Technical | `tech.undecided.generator-fault-security-referral` | Update meaning: an over-granting mapping is referred to BSS Data Management & Security; only when it is a security incident stays open (applied) |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| AAE1 | MCP tool generation; Automation & agent tooling (Technical) | Reusable frameworks & components (Technical) | Released versions for the one register; adopting teams back | Customer–supplier (between domains, agreed message) (applied) |
| AAE3 | MCP tool generation (Technical) | Data Management & Security (Business Support; subdomain to be confirmed) | Referral of a mapping that grants more than permissions.yaml allows | Customer–supplier (Business Support as service) (applied: technical) (not applied: business-support, the Business Support subdomain is to be confirmed) |
| AAE3 | Technical standards (Technical) | MCP tool generation (Technical) | Approved permission-mapping rules | Conformist to an approved standard (applied) |
| AAE5 | Automation & agent tooling (Technical) | Technical standards (Technical) | Confirmed AI agent requirements draft, via AI agent standards proposal | Customer–supplier (applied) |
| AAE6 | Automation & agent tooling (Technical) | Reliability & observability practices (Technical) | Released trail tooling and its reader | Customer–supplier (applied) |
| AAE7 | Automation & agent tooling (Technical) | Procurement (Management) | AI model provider account under the shared contract; provider selection | Customer–supplier (applied: technical) (applied: management, already present) |
| AAE9 | Automation & agent tooling (Technical) | Component sourcing (build or buy) (Technical) | Candidate for the vendor, licence and security checks; checks and licence clearance back | Customer–supplier (applied) |
| AAE9 | Automation & agent tooling (Technical) | Packaging & dissemination, Adoption support (Technical) | Recommendation for demonstration and adoption help | Customer–supplier (applied) |
| AAE11 | Automation & agent tooling (Technical) | Generalization & validation (Technical) | Approved tooling for validation beyond its origin; failure back | Customer–supplier (applied) |
| AAE11, AAE12 | Tools-development sandboxes (Technical) | Automation & agent tooling (Technical) | A ready sandbox, and notice of a breach that requires retesting | Customer–supplier (applied) |
| AAE10 | Ontology engineering methods (Technical) | Domain agent methods (Technical) | Ambiguity criteria (may fit the existing "knowledge-engineering method" row) | Customer–supplier (applied) |

## Domain map

| Decision | Team | Open question closed, or old position |
| --- | --- | --- |
| AAE1 | Technical | Old position (Decisions from review, "How many registers ..."; Reusable frameworks & components description): the one register covers "components and packaged innovations". It now also holds every released MCP generator, agent framework, automation tool and model integration version (applied: the domain map's Reusable frameworks & components row and the register decision row now include every released version of the generators, frameworks, tools and model integrations) |
| AAE7 | Technical | New position, no row yet: Procurement holds the shared AI model provider contract, each team (the Technical Team for its sandboxes) has an account under it, and the Technical Team keeps selecting the provider (applied: new Decisions from review row) |
| AAE8 | Technical | New position: Component maintenance and release handles only shared components products embed; other AI & Agent Engineering releases are approved by the owning capability (applied: new Decisions from review row) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| AAE1, AAE8 | tech-architecture-standards | knowledge-catalog/policies/one-register-of-recommendations-and-adoptions.md | Register scope extended to generators, frameworks, tools and model integrations, with adopters |
| AAE5 | tech-architecture-standards | knowledge-catalog/capabilities/ai-agent-standards-proposal.md and its contract | Drafting moves to Agent requirements drafting; this capability hands the draft to Technical standards |
| AAE8 | tech-architecture-standards | knowledge-catalog/capabilities/component-maintenance-and-release.md and its contract | Only shared components products embed come here |
| AAE12 | tech-experimentation-innovation | knowledge-catalog/policies/tools-development-sandboxes-are-non-production.md; non-production-isolation | No customer or personal data unless BSS policy allows; breach; retest; records move before retirement |
| AAE9, AAE11 | tech-experimentation-innovation | adoption-support, cross-context-validation and the packaging capabilities | Adoption support demonstrates; validation beyond origin and return on failure for agent tooling |
| AAE6 | tech-delivery-practices-tooling | knowledge-catalog/capabilities/agent-action-observability.md; monitoring-tooling-provision | Fits trail tooling only after sandbox demonstration and release; does not build the trail |
| AAE3, AAE6 | bss-data-management-security | Data Management & Security catalog | Receives over-grant referrals; decides what agent activity reaches Security monitoring |
| AAE7 | mgmt-shared-operations | Procurement capabilities and contracts | Shared AI model provider contract with an account per team |
| AAE2 | pt-product-ontology | Product ontology regeneration and generator-fault handling | Regeneration after a generator fault is advised, not required (applied: already stated in mcp-catalog-generation by Product Ontology 19; no change) |
| AAE10 | tech-knowledge-engineering | Ontology engineering methods catalog | The Ontology methodologist writes the ambiguity criteria first (applied) |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| AAE3 | No approved permission-mapping standard exists, so the test in MCP tool catalog generation cannot run yet; the check operation stays open |
| AAE1, AAE6, AAE9, AAE11 | The hand-overs between subdomains the decisions imply have no context-map row, so the related operations stay open |
| Architecture & Standards 9 | Model dependencies are read from products' shipped-component records by model provider watch; not this domain's row, so `model-provider-watch` was not changed |
| AAE11 | The number of teams that counts as use beyond the origin is parked as policy content (I-2) |
| AAE9, AAE12 | What Business Support's policy allows into a sandbox, and who judges that a licence allows evaluation use, are not recorded |
| AAE10 | The criteria are not yet written and how the missed-ambiguity test is run is not defined; whether the same trial and test apply to the other domain agent method capabilities (agent-led domain research, rule proposal for stewards, agent-conducted practitioner interviews) is not stated, so they were not changed |
| All | `validate_catalog.py` and `validate_tools.py` were not run in this pass (no shell available to this agent); the new codes above will fail the checks until pass 2 adds them to `errors.md` |

## Pass 2: rows from other domains

Rows addressed to `tech-ai-agent-engineering` in the other agents' "Other domains' files" sections. Paths are relative to `ontologies/technical/`. All files keep `status: draft`. The (applied) marks were not written into the other agents' notes files (own-files-only instruction); this table records each outcome. No shell was available, so `validate_catalog.py` and `validate_tools.py` were not run; `generate_tools.py` must be rerun for the changed operation in `agent-conducted-practitioner-interviews.yaml`. An earlier run had already carried most rows; each file was read first and only what was missing was added.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| bss-coaching-advice | CA 19 | knowledge-catalog/contracts/model-integration.md; capabilities/model-integration.md; capabilities/model-provider-watch.md | Procurement holds the shared contract with a register, nothing in Coaching & Advice; sources and text already present (guarantee 6, open questions 2; model-provider-watch open question 7). No change (applied, already carried) |
| bss-data-management-security | DMS 3 | knowledge-catalog/capabilities, contracts and specifications, and tools/operations, of agent-confirmation-and-halt-controls | Owning team's halt first; Identity & access management suspends once triage confirms; owning team restores once the Security incident responder agrees; confirmation needs in `permissions.yaml`; corporate agents get the same controls. Already in all four files (Exceptions, open questions 2, 5, 7; contract; scenarios; operations). No change (applied, already carried) |
| bss-data-management-security | DMS 15 | knowledge-catalog/capabilities, contracts and specifications, and tools/operations, of customer-off-boarding-automation-tooling | Data rules and privacy check arrive inside Contract support's process; source present in the entry and the contract text. No change (applied, already carried) |
| bss-procurement-advisory | Procurement Advisory 4 | knowledge-catalog/contracts/model-integration.md (precondition 3) | A Product Team buys and holds its own model provider account within its limits; Procurement holds the shared contract; already in precondition 3, guarantee 6 and open question 2, with the source. No change (applied, already carried) |
| mgmt-shared-operations | SO1 | knowledge-catalog/contracts/agent-requirements-drafting.md (input "The approved AI agent requirements in force") | Decision made in Standards by consensus with the CTO's agreement, the AI agent approval a review step within it; already stated in the input. The two journeys' stages are graph changes (Management and Technical graph rows), not files of this domain. No change (applied, already carried) |
| pt-finance | Finance 18 | knowledge-catalog/capabilities/model-provider-watch.md | The notice goes to Product engineering, which passes it to Purchasing & outside services and SRE; already in Exceptions and open question 2, with the source. No change (applied, already carried) |
| pt-product-development | Product Development 5 (via tech-delivery-practices-tooling) | knowledge-catalog/capabilities, contracts and specifications, and tools/operations, of agent-evaluation-tooling | Output: approved evaluation tooling to Product engineering and SRE on its own context-map row, the team using its own tests with the gap recorded when no tool fits; already in output row, guarantee 9, open question 1, with the source. No change (applied, already carried) |
| pt-product-ontology | PO 8, 19 | knowledge-catalog/capabilities, contracts and specifications, and tools/operations, of mcp-tool-catalog-generation; generator-fault-notification | Generator released only after the permission-mapping test; on a fault adopters are warned with risk and workaround and advised, not required, to move; omissions reported. Already carried (sources Product Ontology 8 and 19; AAE 2, 3, 4). No change (applied, already carried) |
| tech-architecture-standards | A&S 4, 10, 9 | knowledge-catalog/capabilities, contracts, specifications and tools/operations of agent-requirements-drafting; the release capabilities of this domain; capabilities/model-provider-watch.md | Finished draft handed on via AI agent standards proposal to Technical standards; releases approved by the owning capability, shared embedded components only through Component maintenance and release; model dependencies read from shipped-component records. Already carried, with sources. No change (applied, already carried) |
| tech-delivery-practices-tooling | DPT 7 | knowledge-catalog/contracts/agent-action-trail-tooling.md; agent-incident-learning files | One trail component, which Agent action observability requires (guarantee 7 and the related-edge row, source added). Stage 2 of `tech:journey/agent-incident-learning` is a graph change (not a file of this domain); the edge row of agent-tooling-fault-notification is reported there. No change (applied, already carried) |
| tech-delivery-practices-tooling | DPT 3 | agent-tooling-fault-notification (capability, contract) | Incident practice guidance replaces Product Team innovation intake at stage 2 of `tech:journey/agent-incident-learning`; already reported in the contract's related capabilities and the sources. The stage change is a graph row (needs agreement from this agent, listed under Graph changes in Delivery Practices & Tooling). No file change (applied, already carried) |
| tech-experimentation-innovation | E&I 13 | knowledge-catalog/capabilities, contracts and specifications, and tools/operations, of mcp-specification-tracking | Capability leaves stage 1 of the scouting journey; MCP specification change uptake keeps its own journey; already in entry, contract (guarantee 7), specification and operations, with the source. No change (applied, already carried) |
| tech-experimentation-innovation | E&I 15 | knowledge-catalog/capabilities, contracts and specifications, and tools/operations, of agent-tooling-from-methods | Cross-context validation checks that the tooling still leaves meaning to human stewards in other teams' contexts; already in the entry, contract guarantee 7, a scenario and operations, with the source. No change (applied, already carried) |
| tech-knowledge-engineering | KE11 | knowledge-catalog/capabilities, contracts and tools/operations of agent-led-domain-research | "Method revised" message on the row "knowledge-engineering method" replaces the hand-off code; already in input, precondition 4 and open question 1, with the source. No change (applied, already carried) |
| tech-knowledge-engineering | KE8 | knowledge-catalog/capabilities, contracts and specifications, and tools/operations, of agent-conducted-practitioner-interviews | Pilot before offer, judged against criteria written beforehand, judgement recorded in Practitioner research methods: source added; entry Exceptions and open question 2; contract precondition 5, guarantee 7, the undecided pilot row replaced by `tech.not-ready.agent-interview-method-not-piloted` (new, proposed, plain text), "Not promised" and open question 2; scenario "A new version is piloted before it is offered"; the publish operation takes precondition 5, guarantee 7 and the new code, its undecided code removed. Still open: what counts as a new version, and the journey's stage 2 names no pilot (applied) |

New error code needed: `tech.not-ready.agent-interview-method-not-piloted` (Technical): a new version of the agent-conducted interview method is to be offered before its pilot was judged against criteria written beforehand and the judgement recorded. Retire `tech.undecided.agent-interview-method-pilot-before-offer-not-decided` once no other file uses it. (applied, in part; not applied: tech.undecided.agent-interview-method-pilot-before-offer-not-decided is still used in steward-survey-sources.md, practitioner-research-method-release.md, competency-questions.md)
