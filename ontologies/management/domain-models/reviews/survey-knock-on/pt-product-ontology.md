---
id: mgmt:domain-model/review/survey-knock-on/pt-product-ontology
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, pass 1: Product Ontology (Product Team)

Decisions: `ontologies/product-team/domain-models/decisions-steward-survey.md`, rows Product Ontology 1 to 20. Every file changed keeps `status: draft` and has the decision added to its `sources` (or, in a `.feature`, to its `# sources:` header). Product Ontology 18 and 20 needed no change to a file in this domain (see Other domains' files). New error codes are written in the contracts without backticks, as "(*to be defined*, survey knock-on)", so that `validate_catalog.py` does not fail before they are added to `errors.md`.

## Changed

All paths are under `ontologies/product-team/`: `knowledge-catalog/capabilities/<slug>.md`, `knowledge-catalog/specifications/<slug>.feature`, `knowledge-catalog/contracts/<slug>.md` and `tools/operations/<slug>.yaml`.

| Decision | File | What changed |
| --- | --- | --- |
| PO 1 | meaning-approval (entry, specification, contract, tool design) | The approver is decided: decision rights are agreed once by consensus in Ontology bundle setup, and the first model by team consensus; ordinary entries are approved under those rights. 3 scenarios; precondition 3 added, guarantee 6 rewritten; new input "The team's decision rights"; two undecided codes replaced by two new codes; approve and decline operations set `open: false` |
| PO 1, 15 | ontology-bundle-setup (entry, specification, contract, tool design) | What the decision rights contain is stated; the IP notice comes after the inventory. 2 scenarios; guarantees 7 and 8; undecided row removed; proposed edge changed (see Graph changes) |
| PO 1 | bounded-context-mapping (entry, contract, tool design) | The context map needs team consensus; `pt.undecided.context-map-agreement` removed. The operation stays open for contract open questions 2 and 3 |
| PO 1, 7, 9 | agent-tool-exposure (entry, specification, contract, tool design) | Exposure needs team consensus; permissions come first; provisional exposure before an AI standard exists, after a check against Business Support's security and privacy policies, rechecked later. 5 scenarios; preconditions 2 to 4 rewritten; guarantees 7 and 8; 2 new inputs; one new code; the decline operation set `open: false` |
| PO 2 | knowledge-graph-authoring (entry, specification, contract, tool design) | Concept nodes wait for approved meaning. 1 scenario; the undecided code replaced by `pt.not-ready.proposed-entry-not-approved` |
| PO 2, 15 | shared-model-registration (entry, specification, contract, tool design) | Offering a model waits for approved meaning; the governing team authorizes reuse, with IP support advising. 2 scenarios; guarantee 7; new output; the undecided IP-step code removed |
| PO 1, 2, 4 | evidence-handoff (entry, specification, contract, tool design) | Evidence is handed over before agreement; practitioners are attributed by pseudonym. 2 scenarios; guarantees 6 and 7; one new code; record-evidence-package set `open: false` |
| PO 4, 15, 17 | existing-knowledge-inventory (entry, specification, contract, tool design) | Personal-data material is listed by kind and passed to Research privacy safeguards; Technical Team drafts at the team's request are reviewed as proposals; conflicts are listed as gaps; the approved inventory goes to IP recording. 4 scenarios; guarantees 7 to 9; new input and outputs; one new code; the undecided personal-data code removed |
| PO 3 | model-decision-record (entry, specification, contract, tool design) | Business-rule decisions are recorded as Domain Decision Records; ADRs stay in Product engineering's ADR set, linked both ways. 2 scenarios; guarantee 5; new input; one new code; propose-record set `open: false` |
| PO 4, 5 | research-privacy-safeguards (entry, specification, contract, tool design) | Safeguards and consent recording come before the method choice. 2 scenarios; guarantees 7 and 8; new output "The consent record"; one new code; record-safeguards-applied set `open: false` |
| PO 4, 5, 6 | practitioner-interviews-and-observation (entry, specification, contract, tool design) | Pseudonyms; recruitment and incentives sit here; a person is always present in an AI-run session; a method version is piloted first; a round finishes on its version unless the safeguards change. 6 scenarios; preconditions 3 and 4; guarantees 6 to 9; 2 inputs; 3 new codes; record-findings set `open: false` |
| PO 7, 8, 10, 19 | mcp-catalog-generation (entry, specification, contract, tool design) | Holds every documented operation, generated in the pipeline from OpenAPI.yaml and permissions.yaml after implementation; an operation with a missing input is left out, named and the catalog marked incomplete; the lexicon is generated here. Contract rewritten (guarantees 1 to 9); scenarios renamed and added; one new code; check-mcp-catalog-inputs set `open: false` |
| PO 7, 10 | permissions-catalog-maintenance (entry, specification, contract, tool design) | Access capabilities sit here; permissions come first; a missing entry is a finding. 3 scenarios; guarantees 6 to 8; one new code; the undecided placement code removed |
| PO 7, 8, 10 | api-documentation (entry, specification, contract, tool design) | Guide 5 applies when no Technical standard is maintained; "stale" defined; stale documentation is reported, not rejected. 2 scenarios; guarantees 6 and 7; the CI-rejection code replaced by a new code; check-api-documentation set `open: false` |
| PO 1, 10, 11, 14 | catalog-change-control (entry, specification, contract, tool design) | Approval under the team's decision rights; a fault is a finding, blocking only under an approved standard or an adopted check; all findings gathered into one pre-release report for Release planning, with support's unanswered questions and missing support input as gaps; on rollback the catalog reverts only if the meaning is withdrawn. 5 scenarios; guarantees 7 to 9; 3 inputs and 1 output; two undecided codes removed, one new code; check-ontology and approve-catalog-update set `open: false` |
| PO 1, 12, 13 | catalog-error-correction (entry, specification, contract, tool design) | Approval under decision rights; the Technical correction method is optional coaching; Data governance's approved assessment is an input; the notice crosses on "grounded answers"; Support request handling tells customers; a rule needing remodeling goes as a scope change through Product roadmap & improvement. 4 scenarios; precondition 5; guarantees 6 to 8; 2 inputs and 1 output; the undecided approver code replaced by one new code |
| PO 1, 3 | rule-classification-and-state-modeling (entry, specification, contract, tool design) | Approval under decision rights; each rule's decision goes to Model decision record as a DDR; technical choices to Product engineering's ADR set. 1 scenario; guarantee 7; 1 output; two undecided codes removed; approve-rule-draft set `open: false` |
| PO 12, 13 | rule-correctness-review (entry, specification, contract, tool design) | The rule correctness review method governs; rules are picked by its criteria; a review without the method is allowed and recorded; a rule to be remodeled goes to Product roadmap & improvement. Background changed; 2 scenarios; precondition 4 rewritten; guarantees 7 and 8; two undecided codes removed |
| PO 16 | shared-asset-dependency-tracking (entry, specification, contract, tool design) | Every new version, fault or withdrawal is notified; faulty or withdrawn models stay findable with a warning; the team decides when to act and records the risk; recording after adoption is order only. 2 scenarios; precondition 1 rewritten; guarantees 7 and 8; 1 output; two undecided codes and one not-ready code removed, one new code |
| PO 9 | domain-agent-scoping (entry, specification, contract, tool design) | The AI agent standards cover the production agent; drafting agents follow guide 7. 1 scenario; guarantee 6; the undecided code removed |
| PO 10, 11 | bundle-indexing-and-competency-testing (entry, specification, contract, tool design) | A first build must pass its competency tests before the bundle becomes the working source; other failures are findings for the pre-release report. 2 scenarios; guarantees 7 and 8; the Technical undecided code replaced by one new code |
| PO 14 | change-impact-tracing (entry, specification, contract, tool design) | The changed entries go to Help content currency, which finds the affected help content; it is approved in step with the catalog and published at release. 1 scenario; guarantee 6; 1 output |

## Graph changes needed

All in `ontologies/product-team/knowledge-graph/graph.yaml` except where named. Each is proposed in the contract's "Related capabilities" table.

| Decision | Team graph | Change |
| --- | --- | --- |
| PO 1 | Product Team | `pt:capability/meaning-approval` `requires` `pt:capability/consensus-decision-making` (in place of `precedes`) (applied) |
| PO 1 | Product Team | `pt:capability/meaning-approval` `requires` `pt:capability/ontology-bundle-setup` (the decision rights) (applied) |
| PO 1 | Product Team | `pt:capability/agent-tool-exposure` `requires` `pt:capability/consensus-decision-making` (applied) |
| PO 7 | Product Team | `pt:capability/agent-tool-exposure` `requires` `pt:capability/permissions-catalog-maintenance`; in `pt:journey/agent-tool-exposure-request`, stages 2 and 3 swapped (permissions first) and the stage 2 gap rewritten (applied: edge present and stages 2 and 3 are swapped; no gap wording is given, so the stage 2 gap is unchanged) |
| PO 2 | Product Team | `pt:capability/knowledge-graph-authoring` `requires` `pt:capability/meaning-approval` (in place of `precedes`) (applied) |
| PO 2 | Product Team | In `pt:journey/initial-ontology-establishment`, the stage using `pt:capability/evidence-handoff` moved before the team's agreement of the model (not applied: moving the stage that uses evidence-handoff before the team agreement would put meaning approval before it, against Product Ontology 1; no exact stage change is named) |
| PO 4 | Product Team | `pt:capability/existing-knowledge-inventory` `triggers` `pt:capability/research-privacy-safeguards` (applied) |
| PO 15 | Product Team, Business Support | `pt:capability/existing-knowledge-inventory` `precedes` `bss:capability/ip-recording`, replacing `pt:capability/ontology-bundle-setup` `parallel_with` `bss:capability/ip-recording`; in `pt:journey/existing-product-ontology-build`, IP recording moved after the inventory (not applied: business-support: the new edge is from a product-team node; note that `bss:capability/ip-recording` `precedes` `pt:capability/existing-knowledge-inventory` is still in this graph and points the other way) (applied: the precedes edge is in and the bundle-setup parallel_with is gone; no stage is named for the moved IP recording, so the journey is unchanged) |
| PO 5 | Product Team | In the practitioner research round journey, Research privacy safeguards (with consent recording) moved before the method choice, and the recruitment stage uses `pt:capability/practitioner-interviews-and-observation`; in the new-product start journey, the safeguards at stage 5 (applied) |
| PO 3 | Product Team | `pt:capability/rule-classification-and-state-modeling` `triggers` `pt:capability/model-decision-record` (in place of `parallel_with`) (applied) |
| PO 7, 19 | Product Team | `pt:capability/mcp-catalog-generation` `requires` `pt:capability/feature-implementation` (generated after implementation) (applied) |
| PO 11 | Product Team | `pt:capability/support-issue-pattern-capture` `precedes` `pt:capability/catalog-change-control` (applied) |
| PO 11 | Product Team | `pt:capability/catalog-change-control` `triggers` `pt:capability/release-planning-and-rollback`; the gap on stage 6 of `pt:journey/pre-release-ontology-check` closed, the stage using Catalog change control (applied) |
| PO 11 | Product Team | `pt:capability/bundle-indexing-and-competency-testing` `precedes` `pt:capability/catalog-change-control` (applied) |
| PO 12 | Product Team, Technical | `pt:capability/rule-correctness-review` `relates_to` `tech:capability/rule-correctness-review-method`; stage 2 of `pt:journey/catalog-error-correction` uses the review method, the correction method kept as optional coaching (applied) |
| PO 13 | Product Team | `pt:capability/catalog-error-correction` `triggers` `pt:capability/support-request-handling` (applied) |
| PO 13 | Product Team | A typed edge from `pt:capability/rule-correctness-review` and `pt:capability/catalog-error-correction` into the scope-change intake of Product roadmap & improvement (the capability to be named by `pt-product-evolution`) (applied: the capability named by the Product Evolution pass 2 row (scope-change-initiation); both triggers edges added) |
| PO 14 | Product Team | `pt:capability/change-impact-tracing` `triggers` `pt:capability/help-content-currency` (applied) |
| PO 16 | Product Team | `pt:capability/shared-model-registration` `precedes` `pt:capability/shared-asset-dependency-tracking` (order only; the earlier proposed `requires` withdrawn) (applied) |
| PO 1, 2 | Product Team | The gaps on stage 4 of `pt:journey/meaning-approval` and stage 15 of `pt:journey/existing-product-ontology-build` closed (who approves; what agreement the model needs) (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| PO 1 | Product Team | pt.not-ready.decision-rights-not-agreed | Meaning is to be approved and the team has not agreed its decision rights in Ontology bundle setup (applied) |
| PO 1 | Product Team | pt.not-ready.first-model-not-agreed-by-team | The first model is to be approved and the team has not reached consensus on it (applied) |
| PO 9 | Product Team | pt.declined.provisional-exposure-outside-security-policies | A provisional exposure does not pass the check against Business Support's security and privacy policies (applied) |
| PO 4 | Product Team | pt.not-permitted.practitioner-named-in-provenance | Provenance would name a practitioner; only the pseudonymous research record may appear (applied) |
| PO 17 | Product Team | pt.not-ready.technical-draft-not-reviewed | A Technical Team draft from a running product's code or stories is used before the team has reviewed it (applied) |
| PO 3 | Product Team | pt.not-permitted.adr-recorded-outside-adr-set | An architecture decision is to be recorded in Model decision record; it belongs in Product engineering's ADR set, linked (applied) |
| PO 5 | Product Team | pt.not-ready.practitioner-consent-not-recorded | A research session or method choice is to go ahead and the practitioner's consent is not recorded (applied) |
| PO 6 | Product Team | pt.not-permitted.ai-session-without-person | An AI-run research session is to run with no person present (applied) |
| PO 6 | Product Team | pt.not-ready.research-method-version-not-piloted | A research method version is offered before it is piloted (applied) |
| PO 8 | Product Team | pt.not-ready.generation-input-stale | A generation or documentation input is out of step with the capability contract or the OpenAPI document; reported as a finding (applied) |
| PO 7 | Product Team | pt.not-ready.access-capability-permission-not-recorded | An access capability names a permission that `permissions.yaml` does not hold (applied) |
| PO 10 | Product Team | pt.declined.blocking-check-failed | A check made blocking by an approved standard, or adopted by the team into its own pipeline, has failed (applied) |
| PO 13 | Product Team | pt.not-ready.data-governance-assessment-not-approved | A correction is asked for and Data governance's approved assessment is not to hand (applied) |
| PO 16 | Product Team | pt.not-ready.dependency-risk-not-recorded | The team stays on a faulty or withdrawn shared asset and the risk is not recorded (applied) |
| PO 10 | Product Team | pt.not-ready.first-build-competency-tests-not-passed | A first build is to become the working source and its competency tests have not passed (applied) |
| PO 7 | Product Team | `pt.undecided.access-capabilities-placement` | Retire: decided, no longer used (applied) |
| PO 1 | Product Team | `pt.undecided.context-map-agreement` | Retire: decided, no longer used (applied) |
| PO 4 | Product Team | `pt.undecided.existing-artifact-with-personal-data` | Retire: decided, no longer used (applied) |
| PO 1 | Product Team | `pt.undecided.exposure-decision-holder` | Retire: decided, no longer used (applied) |
| PO 1 | Product Team | `pt.undecided.model-agreement-before-meaning-approval` | Retire: decided, no longer used (applied) |
| PO 3 | Product Team | `pt.undecided.model-decision-record-scope` | Retire: decided, no longer used (applied) |
| PO 3 | Product Team | `pt.undecided.rule-decision-record-scope` | Retire: decided, no longer used (applied) |
| PO 4 | Product Team | `pt.undecided.practitioner-attribution-in-provenance` | Retire: decided, no longer used (applied) |
| PO 15 | Product Team | `pt.undecided.shared-model-contribution-ip-step` | Retire: decided, no longer used (applied) |
| PO 7 | Product Team | `pt.undecided.tool-exposure-in-generation` | Retire: decided, no longer used (applied) |
| PO 2 | Product Team | `pt.undecided.unapproved-entries-in-graph` | Retire: decided, no longer used (applied) |
| PO 8, 10 | Product Team | `pt.undecided.ci-rejection-of-stale-documentation` | Retire: decided, no longer used (not applied: the Technical capability entry documentation-and-permissions-checks still cites `pt.undecided.ci-rejection-of-stale-documentation` as its open question 2) |
| PO 10 | Product Team | `pt.undecided.validation-fault-handling` | Retire: decided, no longer used (applied) |
| PO 12 | Product Team | `pt.undecided.rule-correctness-method-for-correction-not-defined` | Retire: decided, no longer used (applied) |
| PO 16 | Product Team | `pt.undecided.ordinary-version-notice-not-defined` | Retire: decided, no longer used (applied) |
| PO 16 | Product Team | `pt.undecided.withdrawn-asset-use-not-defined` | Retire: decided, no longer used (applied) |
| PO 9 | Product Team | `pt.undecided.ai-agent-standards-for-ontology-agents` | Retire: decided, no longer used (applied) |
| PO 1 | Product Team | `pt.undecided.approver-of-meaning-not-defined` | Narrow, do not retire: still used by Catalog version history for whether a role, the team or a person is recorded as approver (applied) |
| PO 12 | Product Team | `pt.undecided.rule-review-selection-not-defined` | Do not retire yet: no longer used by Product Team files, still used by the Technical Team's rule correctness review method (contract and tool design) (applied) |
| KE 1 (pass 2) | Product Team | `pt.undecided.technical-research-safeguards-binding` | Retire: decided (Knowledge Engineering 1), no longer used by catalog or tool files (still named in the Technical Team's competency-questions.md) (applied) |
| PE 3 (pass 2) | Product Team | `pt.undecided.imposed-change-without-change-of-meaning` | Retire: decided (Product Evolution 3), no longer used by catalog or tool files (still named in the Product Team's competency-questions.md) (applied) |
| PE 16 (pass 2) | Product Team | `pt.undecided.tracing-before-approval` | Retire: decided (Product Evolution 16), no longer used by catalog or tool files (still named in the Product Team's competency-questions.md) (applied) |
| PE 16 (pass 2) | Product Team | `pt.undecided.version-in-force-not-defined` | Do not retire yet: no longer used by Product Team files, still used by the Technical Team's ontology rule correction method (entry, contract and tool design) (applied) |
| PE 15 (pass 2) | Product Team | `pt.undecided.catalog-history-in-product-transfer` | Narrow, do not retire: now only who holds the history after a transfer and carries out retention and legal holds (applied) |

## Context-map links implied

Checked against `ontologies/product-team/domain-models/context-map.md`; none of these rows exists.

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| PO 1 | Consensus decisions & escalation (Product Team) | Catalog stewardship & change control | The team's decision rights, and its consensus on the first model | Agreed message between domains (applied) |
| PO 1 | Consensus decisions & escalation (Product Team) | Domain modeling & context mapping | The team's consensus on the context map | Agreed message between domains (applied) |
| PO 1 | Consensus decisions & escalation (Product Team) | Contracts & MCP tool catalog | The team's consensus on an agent tool exposure | Agreed message between domains (applied) |
| PO 9 | Security policy & risk (Business Support) | Contracts & MCP tool catalog | Security and privacy policies a provisional exposure is checked against | Published constraint with help to meet it (into the Product Team) (applied: product-team) (applied: business-support, already present) |
| PO 15 | Catalog stewardship & change control | Intellectual property support (Business Support) | The approved inventory, for recording the bundle as Durion IP by notice | Service the team requests (two-way) (applied: product-team) (applied: business-support) |
| PO 15 | Domain modeling & context mapping | Intellectual property support (Business Support) | Advice on authorizing reuse of a registered model | Service the team requests (two-way) (applied: product-team) (applied: business-support) |
| PO 17 | Ontology engineering methods (Technical) | Knowledge acquisition & practitioner research | Labelled draft proposals from a running product's code and stories, at the team's request | Service the team requests (into the Product Team) (applied: technical) (applied: product-team) |
| PO 11 | Catalog stewardship & change control | DevOps (Product Team) | The pre-release report | Agreed message between domains (applied) |
| PO 11 | Customer support (Product Team) | Catalog stewardship & change control | Recurring questions the approved catalog does not answer | Agreed message between domains (applied) |
| PO 13 | Data governance & stewardship (Business Support) | Catalog stewardship & change control | The approved assessment of a wrong entry | Service the team requests (into the Product Team) (applied: product-team) (applied: business-support) |
| PO 13 | Catalog stewardship & change control | Product roadmap & improvement (Product Team) | A rule needing remodeling, as a scope change | Agreed message between domains (applied) |
| PO 14 | DevOps (Product Team) | Catalog stewardship & change control | A rollback, with whether its meaning is withdrawn | Agreed message between domains (applied) |
| PO 3 | Domain modeling & context mapping | Product engineering (Product Team) | Links between Domain Decision Records and ADRs, both ways | Agreed message between domains (two-way) (applied) |

## Domain map

| Decision | Team | What to record |
| --- | --- | --- |
| PO 1 | Product Team | Product Ontology: decision rights are agreed once by consensus in Ontology bundle setup; the first model, the context map and agent tool exposures need team consensus; ordinary entries are approved in Catalog stewardship & change control under those rights (applied) |
| PO 3 | Product Team | Model decision record holds modeling and boundary choices and each business rule's decision as a DDR; ADRs stay in Product engineering's ADR set (applied) |
| PO 5 | Product Team | Recruitment and any incentive sit in Knowledge acquisition & practitioner research (Practitioner interviews and observation) (applied) |
| PO 7 | Product Team | Contracts & MCP tool catalog's description: access capabilities (Permissions catalog maintenance) and the lexicon (MCP catalog generation) (applied) |
| PO 11 | Product Team | Catalog stewardship & change control's description: it gathers all findings into one pre-release report for Release planning (applied) |
| PO 18 | Management, Technical | Product Teams' stewards are heard before a product-ontology guideline change goes to Standards; the route between Technical standards and Standards is theirs to record (not applied: the route is for `tech-architecture-standards` and `mgmt-shared-operations` to record, and the decision names no text in the domain map to change) |
| PO 20 | Technical, Business Support | The Technical Team builds one agent action trail component and its reader; Business Support decides how agent activity reaches Security monitoring (not applied: business-support: names no domain map text that states an old position) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| PO 4, 6, 12, 16, 17 | `tech-knowledge-engineering` | Technical catalog and tool designs for the RAG method, research methods, shared semantic model registry, rule correctness review method and reverse engineering | Pseudonymous attribution in the RAG and a restricted research store (PO 4); pilot records (PO 6, Knowledge Engineering 7); selection criteria in the review method, after which `pt.undecided.rule-review-selection-not-defined` can retire (PO 12); notice of every new version, fault or withdrawal, a warning on faulty or withdrawn models, and registry statuses (PO 16); drafts from code and stories as labelled proposals at the team's request (PO 17) (applied) |
| PO 15 | `bss-legal` | `bss:capability/ip-recording` entry, specification, contract and tool design | IP recording by notice after the inventory, updated when the origin changes; advising on reuse authorized by the governing team |
| PO 11, 13, 14 | `pt-customer-experience` | Support issue pattern capture, Support request handling, Help content currency and help-content authoring | Support gaps sent to Catalog stewardship for the pre-release report (PO 11); telling customers given a wrong answer, from the notice on "grounded answers" (PO 13); finding and rewriting help content, approved in step with the catalog, published at release, reverted on rollback (PO 14) |
| PO 3, 7, 10, 11, 14 | `pt-product-development` | Release planning and rollback, Feature implementation, Product engineering's ADR practice | Receiving the pre-release report for the release decision (PO 10, 11); telling Catalog stewardship of a rollback and whether meaning is withdrawn (PO 14); ADRs linked both ways to DDRs (PO 3); implementation before MCP generation (PO 7) |
| PO 13 | `pt-product-evolution` | Scope-change intake in Product roadmap & improvement | Taking a rule needing remodeling as a scope change from Catalog stewardship (applied: scope-change-initiation) |
| PO 1 | `pt-management` | Consensus decision making | The consensus decisions Product Ontology now needs: decision rights, the first model, the context map, agent tool exposures (applied) |
| PO 8, 19 | `tech-ai-agent-engineering`, `tech-delivery-practices-tooling` | MCP tool generation and CI/CD practice files | Generator release after testing permission mapping against an approved standard; offered as a pipeline step; on a fault, adopting teams warned with the risk and a workaround, advised but not required to move; omission and incompleteness reporting (PO 8) |
| PO 18 | `tech-architecture-standards`, `mgmt-shared-operations` | Guideline-change and standards-approval files | Hearing Product Teams' stewards before a guideline change goes to Standards; the route between Technical standards and Standards |
| PO 9, 13, 20 | `bss-data-management-security` | Security policy & risk, Data governance & stewardship, Security monitoring files | The policy check for a provisional exposure (PO 9); the approved assessment of a wrong entry (PO 13); how agent activity reaches Security monitoring (PO 20) |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| All | `validate_catalog.py` and `validate_tools.py` could not be run in this pass (no shell available); they must be run before pass 2 is applied |
| PO 1, 5, 7, 11, 14, 15, 16 | Operations still needed in the tool designs: per-practitioner consent record, recruitment, access capability record, reuse authorization, gathering the pre-release report, recording a rollback, recording a dependency risk, handing a scope change to Product roadmap & improvement. They were not added because `permissions.yaml` and `access-capabilities.yaml` must be reassembled with them |
| PO 5 | The form of practitioner consent is not decided; `pt.undecided.practitioner-consent-recording` is kept |
| PO 5 | No rule is recorded for incentives to practitioners; the decision says only where they sit |
| PO 13 | The cross-domain contract on "grounded answers" (`catalog-stewardship-change-control-to-customer-support-grounded-answers`) must expose the correction notice; not edited in this pass |
| PO 1 | Whether the approver recorded in Catalog version history is a role, the team or a person is not settled by the decision |
| PO 2, 5, 15 | Journey stage reorders and the edges above cannot be carried without editing `graph.yaml` |
| PO 14 | Approved knowledge publishing was not changed: publishing help content at release sits in Customer onboarding & education |
| PO 10 | `tech.undecided.ontology-check-failure-effect-not-defined` is no longer used by Product Team files; whether it retires is the Technical Team's |

## Pass 2: rows from other domains

Files are under `ontologies/product-team/`; "four files" means the capability entry, specification, contract and tool design. Every file changed keeps `status: draft` and has the decision added to its sources. No new error code was needed; codes no longer used are listed in Error codes needed above, marked "(pass 2)". `validate_catalog.py` and `validate_tools.py` could not be run (no shell in this pass).

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| `bss-data-management-security` | DMS 18 | research-privacy-safeguards (four files) | Personal data from the research kept in the team's own restricted store under the retention schedule, at the data classification's sensitivity; a privacy referral runs alongside and does not stop the research. New input (the data classification), guarantees 10 and 11, 2 scenarios; where the store sits left as an open question (entry 8, contract 7) |
| `tech-knowledge-engineering` | KE 1 | research-privacy-safeguards (four files); practitioner-interviews-and-observation (entry, contract, tool design) | The Technical Team's safeguards are offered for adoption and bind only where Standards approves them or they carry Business Support's privacy policy. Guarantee 9 and 1 scenario in Research privacy safeguards; open question 4 settled in both; `pt.undecided.technical-research-safeguards-binding` removed from both contracts and tool designs. Practitioner interviews and observation was changed too because it raised the same code |
| `tech-knowledge-engineering` | KE 9 | bundle-indexing-and-competency-testing (four files) | Quality results and method experience reach the Technical Team's practice assessment only when the team chooses to share them, on the "ontology validation tooling" row: new output, guarantee 9, 1 scenario; no operation added (needs reassembly of permissions) |
| `tech-knowledge-engineering` | KE 6 | shared-model-registration (four files) | A decision not to adopt reaches the registry only by the team's choice, with its reason: new output, guarantee 8, 1 scenario; no operation added (same reason) |
| `pt-product-development` | Product Development 8 | catalog-change-control (entry, contract) | Catalog stewardship & change control reads the ontology results of Technical Team checks the team adopted into Delivery pipeline operation (DevOps); added to the pre-release findings input, and the missing row to open question 6. This also confirms the capability named in Product Development's Graph changes row |
| `pt-product-development` | Product Development 15 | research-privacy-safeguards | Not applied: the decision lets usability session material sit in the research repository with restricted access and its own retention, but does not say that Research privacy safeguards covers it; recorded as an open question (entry 7, contract 7) |
| `pt-product-evolution` | PE 2 | strategic-domain-modeling (four files) | Drafts the outline of a new product idea's proposed ontology, kept as `status: draft` in the proposing team's repository and moved to the new product's once the venture is authorized; Scope change modeling stays for existing products. Guarantee 7, 1 scenario; open questions 1 and 5 (contract 1 and 6) settled |
| `pt-product-evolution` | PE 3, 16 | change-impact-tracing (four files); approved-knowledge-publishing (four files) | Tracing: a proposed change may be traced to inform approval (precondition 1, guarantee 7, new output to the Catalog steward); an imposed change is assessed in Product engineering, not here (guarantee 8); imposed-change input and report for re-prioritization removed; withdrawn edge to Roadmap prioritization; 2 scenarios; two undecided codes removed. Publishing: version recorded at approval, before publishing, in every journey; in force from release (precondition 2, guarantee 6, 1 scenario) |
| `pt-product-evolution` | PE 15 | catalog-version-history (four files); also PE 16 there and in catalog-error-correction (entry, contract, tool design) | The whole history passes on a transfer with its holds (guarantee 8, output renamed, 1 scenario); who holds it afterwards stays open. PE 16 applied here too because the same file asked which moment is "in force": recorded at approval, in force from release (guarantee 7, 1 scenario); `pt.undecided.version-in-force-not-defined` removed from this capability and from Catalog error correction |
| `tech-ai-agent-engineering` | AAE 2 | mcp-catalog-generation | No change: guarantee 9, its scenario and the entry already say moving after a generator fault is advised, not required (Product Ontology 19) |
| `mgmt-shared-operations` | SO 20 | `pt:journey/catalog-error-correction` | Not applied: the row is a journey's stages (in `graph.yaml`, the knowledge steward's), and it conflicts with Product Ontology 12, which makes the rule correction method optional coaching rather than the method used for correction and tracing |
| `pt-customer-experience` | PO 13, 14 | help-content-currency, support-request-handling | Not applied: the row names no change to this domain's files; those capabilities sit in Customer Experience |

Left open by pass 2:

| Decision | Why |
| --- | --- |
| PE 2 | Scope change modeling's entry (and graph description, relation to New product & ontology proposals and Venture proposer edge) still says it models a proposed ontology; not addressed to this domain by a row, and the graph is the knowledge steward's |
| PE 3 | Stage 2 of `pt:journey/external-change-into-roadmap` still uses Change impact tracing; the Product engineering capability that replaces it is not named |
| PE 16 | `pt:journey/product-transfer`, stage 2, still shows version recording and publishing with no order |
| SO 20 | Conflicts with Product Ontology 12 (see above) |
| KE 6, KE 9 | Sharing operations not added until `permissions.yaml` and `access-capabilities.yaml` are reassembled |
| DMS 18 | Where the team's restricted store sits is not recorded |
