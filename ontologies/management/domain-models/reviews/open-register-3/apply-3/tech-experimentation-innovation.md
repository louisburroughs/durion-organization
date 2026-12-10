---
status: draft
agent: tech-experimentation-innovation
step: APPLY-3, step 1
date: 2026-12-10
---

# Third open register: apply notes for Experimentation & Innovation

Everything below is draft. Only my domain's files were changed. No checks were run (no shell in this session): the three new error codes below will fail `validate_catalog.py` and `validate_tools.py` until the Technical steward adds them to `ontologies/technical/knowledge-catalog/contracts/errors.md`, and `generate_tools.py` must be rerun because operations files changed.

## Changed

Files are under `ontologies/technical/`. Each changed entry cites `ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md` in its sources.

| Capability or file | Source | Change |
| --- | --- | --- |
| Innovation packaging (entry, contract, specification, `tools/operations/innovation-packaging.yaml`) | R-47 | A withdrawal is proposed by the Innovation disseminator and approved by the Innovation generalizer. New contract input "The approval of a withdrawal"; guarantee 9 split (correction approved by the disseminator, withdrawal by the generalizer); `withdraw-package` approver is `tech:role/innovation-generalizer`; the withdrawal scenario reworded. |
| Adoption support (all four files) | R-51 | The Innovation generalizer confirms a demonstration is honest against the validation evidence; the disseminator contributes. Entry open question 8 and contract open question 6 marked settled. |
| Practical experimentation (all four files) | R-52, P-78 | The trial owner judges the licence (Agent tooling engineer for agent frameworks, otherwise the Technology researcher); unclear terms go to `bss:role/contract-counsel` and the trial waits. Only synthetic or made-up data and the Technical Team's own test accounts; no customer or personal data. Two new scenarios. |
| Policy `tools-development-sandboxes-are-non-production` | P-78, P-76, P-71 | Point 3 revised; new point 4 (data rule), point 5 (unattended upkeep: patches and minor updates, rebuild from the recorded definition, retire a sandbox idle 30 days with nothing linked, within a monthly spending cap whose figure is not given; anything else by a person), point 6 (retired-sandbox records read-only, readable only by the Sandbox steward and the record's maker, every read logged; write-ups kept while the item is in the register plus one year; agent logs 90 days; a legal hold overrides). Q-126 item marked settled. |
| Sandbox upkeep (all four files) | P-76, P-71 | Preconditions 3 to 5 and guarantees 7 and 8 revised; four scenarios replace the last one; new declined code on `issue-sandbox-update` and `withdraw-sandbox`. |
| Research agenda setting (all four files) | P-75; E-0 to E-3 | Scouted work: a share of 20% of planned research capacity, reviewed each cycle; `tech.undecided.topic-selection-outside-agreed-agenda` removed. A failed agenda consensus now goes to Business Support mediation, then the Consensus facilitator sends it to the Management Team, whose decision binds (not hiring) and is recorded by the Consensus facilitator; the contract input is renamed "Mediation and escalation when consensus fails" in the contract and the tool design. |
| Cross-context validation (all four files) | P-70, P-77, P-78, tech3-034, tech3-021 | At least two products other than the origin's, each with its own ontology, at least one a real Product Team product (new guarantee 11); agent tooling counts beyond its origin when at least one Product Team other than the origin uses it; a Product Team's choice to host a run arrives from `pt:subdomain/sre` on the two-way row; data rule. |
| Sandbox provisioning, Non-production isolation (all four files each) | P-78 | Data rule; new declined code on `issue-sandbox` and `record-sandbox-isolated`. |
| Technology transfer experiments (entry, contract, tool design) | P-78, tech3-043 | Data rule; the declared change arrives on the two-way row with Shared services management; route code narrowed to the replacement vendor. |
| Cross-team migration method (entry, contract, tool design) | tech3-043 | The declared change is an input on the two-way row; route code narrowed; entry open question 3 settled. |
| Cross-domain contract `technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change.md` | tech3-043 | Required row and open question 1 now say the declaration arrives on the two-way row; quoted map row updated. |

## Graph changes needed

- `tech:journey/innovation-generalization-and-validation`, stage 3: remove the gap (tech3-021; The Board still to confirm, FINAL-SET section 9). Stage 5 unchanged (R-47).
- `tech:journey/research-partnership`, stage 2: remove the gap (tech3-022).
- `tech:journey/research-partnership`, stage 3: narrow the gap to "What the research agreement must settle (ownership of results, intellectual property, data sharing) is not defined." Draw no `uses` edge to `mgmt:capability/strategic-partnership-planning` at this stage (tech3-023).
- `tech:role/innovation-generalizer` `relates_to` `tech:capability/adoption-support` (R-51); it already relates to `tech:capability/innovation-packaging` and now approves a withdrawal (R-47).
- `tech:journey/delivery-tooling-fault-response`, stage 3: remove `tech:role/innovation-disseminator` (R-45; the journey belongs to Delivery Practices & Tooling, for the steward).
- `tech:role/agent-tooling-engineer` and `bss:role/contract-counsel` `relates_to` `tech:capability/practical-experimentation` (R-52), if not already there.

## Error codes needed

Add (Technical `errors.md`):

- `tech.declined.data-not-allowed-in-sandbox`: data other than synthetic or made-up data and the Technical Team's own test accounts, including any customer or personal data, was to enter a tools-development sandbox. Next: use synthetic data. Raised by Sandbox provisioning, Non-production isolation, Practical experimentation, Technology transfer experiments and Cross-context validation. Source: P-78.
- `tech.declined.upkeep-outside-unattended-limits`: an upkeep action outside the unattended limits (patches and minor updates, rebuild from the recorded definition, retiring a sandbox idle 30 days with nothing linked, within the monthly cap) was to run unattended. Next: a person does it. Raised by Sandbox upkeep. Source: P-76.
- `tech.not-ready.validation-contexts-too-few`: fewer than two products other than the origin's, each with its own ontology and at least one a real Product Team product, have run the checks. Raised by Cross-context validation. Source: P-70.

Retire:

- `tech.undecided.validation-contexts-not-defined` (replaced by `tech.not-ready.validation-contexts-too-few`; check no other file cites it).
- `tech.undecided.topic-selection-outside-agreed-agenda` (replaced by `tech.not-ready.scouted-work-share-used-up`; P-75; competency questions cite it).

Narrow:

- `tech.undecided.sandbox-data-rules-not-stated`: only whether public data and Durion's non-personal artifacts may enter (point to confirm, P-78 against A6).
- `tech.undecided.sandbox-upkeep-limits-not-set`: only that no figure is set for the monthly spending cap.
- `tech.undecided.sandbox-record-retention-period`: only record kinds other than write-ups and agent logs.
- `tech.undecided.migration-method-route-not-agreed`: "The method is to reach the teams, the replacement vendor is to come from Component sourcing, or the method is to be matched with the tooling, by a link no context-map row carries; nothing crosses." (tech3-043).

Widen:

- `tech.not-ready.trial-awaits-licence-clearance`: also covers unclear licence terms awaiting Contract counsel (R-52).

## Context-map links implied

- tech3-034: Technical map, "Generalization & validation | To a willing Product Team's SRE (Sandbox environment provisioning), at that team's choice: the item to validate and the checks to run; the outcome of the run back | Two-way", mirrored in the Product Team map under SRE. Already listed as R3-W7; check both sides exist.
- R-52: a row from Technology research & experiments (and Automation & agent tooling) to Business Support's Contract support for unclear licence terms, and the advice back. Check whether one exists; the label is proposed only.
- tech3-043: the Technical row with Shared services management is two-way; check that the Management map's mirror is two-way too (for the cartographer).

## Other domains' files

- Every contract and tool design that cites `tech.undecided.sandbox-data-rules-not-stated` for customer or personal data should switch to `tech.declined.data-not-allowed-in-sandbox` (P-78): agent-action-trail-tooling, agent-confirmation-and-halt-controls, agent-evaluation-tooling, agent-framework-evaluation, agent-tooling-fault-notification, agent-tooling-from-methods, customer-off-boarding-automation-tooling (AI & Agent Engineering); pipeline-automation (Delivery Practices & Tooling); architecture-demonstration (Architecture & Standards); ontology-coverage-measurement, ontology-freshness-measurement (Knowledge Engineering). Contracts under `ontologies/technical/knowledge-catalog/contracts/` and tool designs under `ontologies/technical/tools/operations/`.
- `agent-framework-evaluation` (`tech-ai-agent-engineering`): apply R-52 (Agent tooling engineer judges the licence; unclear terms to Contract counsel).
- `ontologies/management/tools/operations/strategic-partnership-planning.yaml` and its contract: `mgmt.undecided.research-partnership-as-strategic-partnership` is settled by Q-084; an input from Technology research & experiments is needed.
- Management contract `mandatory-cross-team-change-coordination`: close its open question 4 (tech3-043).
- Business Support retention schedule (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`): carry the P-71 periods for write-ups and agent logs.
- Business Support contract-drafting: names Technology research & experiments as a requester (bss3-038).
- `ontologies/technical/domain-models/competency-questions.md`: questions citing the retired or narrowed codes need retesting.

## Collisions with points to confirm

- **P-78 against A6.** P-78 allows only synthetic or made-up data and the team's own test accounts; A6 also allowed public data and Durion's non-personal artifacts. I applied P-78 and kept the rest open through the narrowed undecided code. It matters for P-70 (a real product context in a Technical sandbox) and for Knowledge Engineering's measurement contracts.
- **P-71.** Retention periods are normally set in Business Support's Records management & retention; the periods need evidence and that team's agreement.
- **P-76.** No figure for the monthly cap. Where it is set (team budget or the team's consensus) is open; Experimentation & Innovation 1 said the team agrees the limits, and The Board has now set their content.
- **R-52.** Unclear terms go to Contract counsel, while licence clearance stays with Component sourcing and open-source licence advice; check the two do not overlap.
- **tech3-021.** The stage change needs The Board's confirmation (FINAL-SET section 9, item 11).
- **E-0 to E-3.** Research agenda setting still lists `mgmt:capability/escalated-deadlock-resolution` (Governance) as the escalation capability in the contract's related-journey note and the entry; whether that capability now stands for the Management Team's decision is for Management to say.

## Open points

- The figure for the monthly spending cap (P-76).
- Which record kinds beyond write-ups and agent logs P-71 covers.
- How "20% of planned research capacity" is measured (P-75).
- tech3-013: the two cross-domain contracts for the Q-084 rows (to Contract support for a research agreement; to Strategy for the Management Team's agreement to a research partnership) were **not written**. Research partnership coordination's contract and tool design still show these as open; the inbound event ids are Management's and Business Support's to name.
- Whether `tech:role/technology-researcher` is added to stage 3 of `tech:journey/research-partnership` (FINAL-SET is silent).
- Contract open question 7 of Research agenda setting: the context-map rows carry mediation and escalation for hiring only; widening them needs `tech-team-management`.
- No checks were run.
