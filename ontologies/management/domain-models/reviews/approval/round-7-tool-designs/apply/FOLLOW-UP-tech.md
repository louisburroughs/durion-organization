# Round 7 follow-up: Technical Team

Source: `apply/CHANGES.md` and `apply/notes/tech-*.md` (nine notes).

## Carried

In `ontologies/technical/tools/permissions.yaml` (description only; `described: true` kept), from `tech-knowledge-engineering-a` and `-b`:

- `tech:permission/adr-and-ddr-practice/propose-decision-record-practice`: now "...recording DDRs, linked to ADR practice, ...".
- `tech:permission/adr-and-ddr-practice/read-decision-record-practice`: now "Read the approved DDR practice and its link to ADR practice, to record a product's domain decisions."
- `tech:permission/ontology-practice-assessment/list-assessment-inputs`: now "...takes nothing from a Product Team that has not chosen to share its results."

In `ontologies/technical/knowledge-catalog/contracts/errors.md`, Status `draft` -> `retired`, with a short reason added to the Source cell:

- `tech.undecided.agent-tooling-to-validation-route` (`tech-experimentation-innovation`; AI & Agent Engineering 11). Only competency questions and review notes still cite it.
- `tech.undecided.observation-evidence-attribution-not-defined` (`tech-knowledge-engineering-b`; contract guarantee 4, Product Ontology 4). Only the accepted entry `practitioner-observation-method` (open question 2) still cites it.

## Not carried

- `access-capabilities.yaml`: no note gives a text for it.
- Description fixes for the other tech domains: none found; their descriptions were not read in full (B38), so they are not reviewed.
- Reassembly of `lexicon.yaml`, `permissions.yaml` and `access-capabilities.yaml` for new facts (for example "Drafted backup and recovery requirements, declined", "The selection of the vendor", `on_behalf_of: required` on `list-shipped-components`): not done, because I ran only the `--check`.
- Realization notes that name technologies (four Knowledge Engineering notes; mandatory-change tooling): no agreed text; left.

## For other teams' files

- `ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml`, consumes `tech:event/emergency-referral-and-response/emergency-referral`, fact: "An emergency referral from the Technical Team, for an incident in its own tooling" -> "An emergency referral from the Technical Team" (`tech-team-management`).
- `ontologies/product-team/tools/operations/knowledge-graph-authoring.yaml`, consumes `tech:event/knowledge-graph-and-catalog-method/method-version-approved`, fact: "The approved method" -> "The knowledge graph and catalog method" (`tech-knowledge-engineering-a`).
- `ontologies/management/tools/operations/ai-agent-standards-approval.yaml`, event fact: "The proposed AI agent requirements" -> "Proposed AI agent requirements" (`tech-architecture-standards-a`).
- `backup-and-recovery-requirements-approval.yaml` (Management): "The proposed backup and recovery requirements" -> "Proposed backup and recovery requirements" (same note).
- `enterprise-risk-register.yaml` (Management): "The Technical Team's technical risk, reported" -> "The technical risk, reported" (same note).
- `standards-exception-and-non-conformance-handling.yaml` (Management): "The Technical Team's advice" -> "The exception advice" (same note).
- Marks to match on the other side: the Product Team's consuming entries for `accessibility-practice-offered` and `design-method-offered`; the Management consuming entries for the two requirements events, `standard-billing-service-sourced`, `proposal-approved`, `proposal-returned` and `technical-risk-reported` (`tech-architecture-standards-a`, `-b`).
- Product Team context map: no row for agent evaluation tooling to Product engineering and SRE; no text given (`tech-ai-agent-engineering`).
- Management and Product Team consuming entries missing for `member-declined-move`, `hand-over-made-to-receiving-team`, `members-available-for-forming-or-rebuilding` and two Business Support hand-over events; no source names the operation (`tech-talent-development`).
- Management file `common-member-selection.md`: the outcome of an escalation is called "direction"; K-03 makes it input (`tech-team-management`).

## Later work

- `tech-architecture-standards-a`: `billing-service-sourcing` open_questions 1 waits for `mgmt-finance-investor-relations`; proposed text is in its note (c). The rating input of `component-advisory-and-withdrawal` was applied without Data Management & Security's express agreement. Contract `adr-method-and-templates.md` guarantee 8 is cited by no operation.
- `tech-architecture-standards-b`: `reference-architecture-publication.md`, `observability-pattern-design.md`, `recommended-component-watch.md`, `licence-clearance-record-keeping.md`, `standards-proposal-drafting.md` and the standards-approval contract between domains hold stale or unclear text (note (b)).
- `tech-delivery-practices-tooling`: `ontology-check-integration.md` open question 4 is stale; three contract rows keep *Proposed* marks the decisions cleared (R-09, pt5-030); the SRE row contract has no row for agent observability tooling. The two A3 moves (`record-agent-log-legal-hold`, `publish-inventory-tooling`) are the agent's reading; confirm.
- `tech-knowledge-engineering-a` and `-b`: `model-adoption-record.md` still says "(draft)" for an accepted contract; `shared-model-fault-notification.md` open question 5 and `practitioner-observation-method.md` (contract guarantee 7, and the entry's open question 2) are stale; contract open question 6 of `membership-change-handling` would release two operations (`tech-team-management`).
- `tech-experimentation-innovation`: the flag change on `research-partnership-coordination` (`request-research-agreement` and its event) to `true` awaits confirmation; the `personal_data` cells of `practical-experimentation.md` and `experiment-based-learning.md` disagree; eight contracts still say "no context-map row".
- `tech-talent-development`: A3 readings for `read-development-plan` and `read-pairing` are a judgement call; `advancement-criteria-definition.md` codes missing from `publish-criteria`; "Feedback on graduates" cell is a bare Open.
- `tech-team-management`: `conduct-and-conflict-of-interest-application.md` open question 2 is stale; `team-risk-reporting.md` and `responsibility-cover-planning.md` rows on TMLU content are open under B31; an A5 reading keeps the emergency-referral event decided.
- `tech-ai-agent-engineering`: `propose-method-tooling` is decided, but the contract's opening paragraph marks two names *Proposed*; if the one reading counts that, it is proposed. `agent-tooling-from-methods` still says no row carries the tooling to Generalization & validation. The `on_behalf_of` role-or-person point is parked for the Technical domain map.
- All tech files: the "Draft." comment line is left to the status script.
