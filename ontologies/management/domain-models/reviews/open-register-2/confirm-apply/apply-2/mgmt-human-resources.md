---
id: mgmt:review/open-register-2-confirm-apply-2-mgmt-human-resources
status: draft
owner: mgmt-human-resources
---

# Apply 2, step 1: `mgmt-human-resources` (10 December 2026)

Sources read: `BOARD-ANSWERS.md`, `CHOICES.md`, `ROUND-3-OUTCOME.md`, `ROUND-2-OUTCOME.md` (the items and section 3), and this agent's round-2 and round-3 files. Items that touch Human Resources: C-01 (Q-036), C-06 items 1 and 4 (Q-104, Q-031), C-20 (Q-073), and the consented items Q-018, Q-025, Q-043, Q-044, Q-048, Q-050. Q-019, Q-033, Q-113, Q-126/C-29 and Q-130 need no change in Human Resources files (reasons under Open points). No personal data, no policy content. Nothing invented: where a source names no exact operation, it is listed, not written.

## Changed

| File | Change | Source |
| --- | --- | --- |
| `ontologies/management/tools/operations/new-hire-intake.yaml` | New command `mgmt:operation/new-hire-intake/record-withdrawal` (outputs the fact only to `pt:` and `bss:subdomain/membership-hiring`; preconditions [1]; guarantees [3, 12]; error `mgmt.withdrawn.selected-person-withdrew`; `ai_agent: with_person`; approval before effect by `mgmt:role/people-and-pay-framework-steward`); new emitted event `mgmt:event/new-hire-intake/selected-person-withdrew` (contract `talent-acquisition-to-membership-hiring-procedures-and-hires`, counterpart `pt:subdomain/membership-hiring`); `bss:subdomain/membership-hiring` added as a `to` on `approve-hire` and `decline-hire`; open questions on withdrawal and on the board's appointee reworded | C-06 item 1; Q-104 (round 2 and 3); Q-018 |
| `ontologies/management/knowledge-catalog/contracts/new-hire-intake.md` | Outputs: approval/decline also to Business Support's Membership & hiring; new output "That the selected person withdrew"; new guarantee 12 (fact only, team decides next step); withdrawal error row filled in; guarantee 10 now names drawn row 168 and the `board-reporting` `precedes` edge; Related capabilities note on that edge; open question 6 widened, new open question 7 | C-06; Q-104; Q-018 |
| `ontologies/management/knowledge-catalog/capabilities/new-hire-intake.md` | Withdrawal moved to "settled"; the "no context-map row" sentence on the board's appointee replaced | C-06; Q-018 |
| `ontologies/management/knowledge-catalog/specifications/new-hire-intake.feature` | New Scenario Outline "The handing-over team is told only that the selected person withdrew" (Product Team, Business Support Team); header updated | C-06; Q-104 |
| `ontologies/management/knowledge-catalog/contracts/talent-acquisition-to-membership-hiring-procedures-and-hires.md` | Exposed row "That the selected person withdrew"; withdrawal error row filled in | C-06; Q-104 |
| `ontologies/management/knowledge-catalog/contracts/termination-decision.md` | New output "Notice that a termination case has started" (to the member's team, own row, no grounds); new precondition 4 (member told first); new guarantee 8 (no routine Governance request; follow-up under `not-held`; optional request after the notice); error-row next step and open question 6 reworded; sources added | C-01; Q-036 (round 3 agreed wording) |
| `ontologies/management/tools/operations/termination-decision.yaml` | `request-original-tmlu`: preconditions [1, 4], guarantees [5, 6, 8], when-to-use and when-not-to-use name the precondition; open question on what the team is told reworded (no sending operation written: none is named) | C-01; Q-036 |
| `ontologies/management/knowledge-catalog/capabilities/termination-decision.md` | Open question 6: start-of-case notice settled | C-01 |
| `ontologies/management/knowledge-catalog/specifications/termination-decision.feature` | Two scenarios: team told only after the member, no grounds, no routine Governance request; a case ending without termination produces no departure notice | C-01; Q-036 |
| `ontologies/management/knowledge-catalog/contracts/offboarding.md` | New conditional input "That a leaver's device is not returned" from Workplace technology & support; new guarantee 14 (Employment & separation decides; remote lock at once, remote wipe only after the hold check, both in Workplace technology & support); open question 4 updated; source added | C-20 |
| `ontologies/management/knowledge-catalog/capabilities/offboarding.md` | Exception "equipment not returned" narrowed: who decides is settled | C-20 |
| `ontologies/management/tools/operations/offboarding.yaml` | Open question added (no consumed event or deciding operation written: neither is named) | C-20 |
| `ontologies/management/knowledge-catalog/contracts/corrective-outcome-decisions.md` | Second fraud-findings input row (main branch, from Accounting & financial reporting); precondition 1 and guarantee 8 widened | Q-025 |
| `ontologies/management/tools/operations/corrective-outcome-decisions.yaml` | Input "Findings of a fraud investigation in Accounting & financial reporting that concern an employee" from `mgmt:subdomain/accounting-financial-reporting`, conditional, no event (contract not written) | Q-025 |
| `ontologies/management/knowledge-catalog/capabilities/corrective-outcome-decisions.md` | Open question 10 closed for the main branch | Q-025 |
| `ontologies/management/knowledge-catalog/specifications/corrective-outcome-decisions.feature` | Scenario "Findings of the main-branch fraud investigation are acted on without re-investigating" | Q-025 |
| `contracts/aggregate-people-risk-reporting.md`, `tools/operations/aggregate-people-risk-reporting.yaml` (two operations), `contracts/retention-risk-review.md`, `tools/operations/retention-risk-review.yaml`, `contracts/organizational-well-being-to-enterprise-risk-aggregate-people-risk.md` | `mgmt.undecided.people-risk-aggregation-level` replaced by `mgmt.not-permitted.fact-identifies-a-person` (merge or withhold, reason to Enterprise risk); open questions now say only the size threshold is open (policy content, open question 13) | Q-044 (option A) |
| `ontologies/management/knowledge-catalog/contracts/role-competency-definition.md` | Open question 7: no Management code is added; agreement of the skills framework stays on the Technical side | Q-043 |
| `ontologies/management/tools/operations/workforce-planning.yaml` | `events`: consumes `mgmt:event/venture-establishment/team-capacity-needs-stated` on `propose-workforce-plan` (counterpart Product portfolio management); input note; open questions reworded | Q-050 |
| `ontologies/management/knowledge-catalog/contracts/workforce-planning.md` | Links name the cross-domain contract; open question 2 settled for the venture case | Q-050 |
| `ontologies/management/knowledge-catalog/contracts/conditions-of-employment-publication.md` | Input rows: insurers' condition through `hand-over-condition-required`; risk-position condition from `risk-assessment-and-treatment/record-agreed-treatment` (no longer "through Insurance programme management") | C-06 item 4; Q-031 |
| `ontologies/management/tools/operations/conditions-of-employment-publication.yaml` | Input note names the two emitters of the consumed event | C-06 item 4; Q-031 |
| `ontologies/management/knowledge-catalog/contracts/leave-administration.md` | Related capabilities: `triggers` Responsibility deputy cover; `pt:long-absence-cover` `requires` leave administration | Q-048 |

## Graph changes needed

Management graph (`ontologies/management/knowledge-graph/graph.yaml`):

- Q-048: change `mgmt:capability/leave-administration` `precedes` `mgmt:capability/responsibility-deputy-cover` (line 31913) to `triggers`, condition "only the notice of a long absence (leave-administration guarantee 7)", basis Q-048.
- Q-048: remove `mgmt:capability/leave-administration` `precedes` `pt:capability/long-absence-cover` (line 31919). The replacing edge `pt:capability/long-absence-cover` `requires` `mgmt:capability/leave-administration` goes in the Product Team graph (Human Resources 16; sender `mgmt:operation/leave-administration/record-long-absence`).
- Q-018: add `mgmt:capability/board-reporting` `precedes` `mgmt:capability/new-hire-intake`, condition "only for a successor CEO or CTO appointed by the board", not `requires` (not in the graph today). Basis: open register-2 Confirmation 1; Q-018.
- No new capability, journey stage or role in Human Resources. The `Document` node for the new contract rows needs nothing; the new operation is a tool-design item only.

## Error codes needed

- **Retire** `mgmt.undecided.people-risk-aggregation-level` (Q-044 A). After this apply no contract table or tool-design `errors` list cites it (checked by grep).
- **Widen** `mgmt.not-permitted.fact-identifies-a-person`: "Raised by" adds `mgmt:catalog/contract/aggregate-people-risk-reporting`, `mgmt:catalog/contract/retention-risk-review` and `mgmt:catalog/contract/organizational-well-being-to-enterprise-risk-aggregate-people-risk`; handling "merged with another group or withheld, with the reason given to Enterprise risk" (Risk & Compliance 7; Q-044).
- **Retire** `mgmt.undecided.competencies-and-technical-skills-framework` and `mgmt.undecided.individual-or-aggregate-outcome` (Q-043). No contract table or errors list cites either; only prose "no longer used" remains.
- **Widen** `mgmt.withdrawn.selected-person-withdrew`: "Raised by" now also by `record-withdrawal`; meaning unchanged; what happens afterwards is "the handing-over team is told the fact only and decides in its own Membership & hiring" (Q-104; C-06).
- No new code needed.

## Context-map links implied

| From (team, subdomain) | To (team, subdomain) | Label | Source |
| --- | --- | --- | --- |
| Management, Employment & separation | Product Team, Responsibilities & TMLUs | Notice that a termination case under the TMLU procedures concerning a member has started; the original TMLU is to be handed to Governance (never the grounds; after the member is told; not the departure notice) | Q-036 round 3; C-01 |
| Management, Employment & separation | Business Support Team, Responsibilities & TMLUs | Same | Q-036 round 3 item 4; C-01. Receiving subdomain taken from `bss:capability/tmlu-record-keeping` `part_of`; confirm with `bss-team-management` |
| Management, Employment & separation | Technical Team, Responsibilities & TMLUs | Same | Q-036 round 3 item 4; C-01. Receiving subdomain taken from `tech:capability/tmlu-record-keeping` `part_of`; confirm with `tech-team-management` |
| Management, Talent acquisition | Business Support Team, Membership & hiring | The outcome of a hire the team handed over: approval at intake, a decline, or the selected person's withdrawal, to Membership & hiring | Q-104 (W-16); now every outcome has an emitter (C-06) |
| Management, Accounting & financial reporting | Management, Employment & separation | Findings of the main-branch fraud investigation (already drawn, Management `context-map.md` line 163) | Q-025: no new row; its cross-domain contract is still to be written by `mgmt-finance-investor-relations` |

Also for the cartographer: the withdrawal of `mgmt-strategy-governance`'s widening of row 331 and its mirrors (Q-036 round 3).

## Other domains' files

- `mgmt-strategy-governance`: `ontologies/management/knowledge-catalog/contracts/product-portfolio-management-to-talent-acquisition-team-capacity-needs.md`, open question 4: mark answered for the venture case (consumer `mgmt:operation/workforce-planning/propose-workforce-plan`, not vacancy design; Q-050). Same contract, "Required"/Links if it lists consumers: name `propose-workforce-plan`. `ontologies/management/tools/operations/board-reporting.yaml`: name the event that passes the board's appointee to Talent acquisition (Q-018: the event id is Governance's); once named, Human Resources adds the `consumes` entry on `record-selected-hire`.
- `mgmt-strategy-governance`: `ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml`: the `not-held` follow-up keeps the precondition "the member has been told the case has started"; no routine request operation (Q-036 round 3 item 3).
- `mgmt-finance-investor-relations`: write the cross-domain contract for the row Accounting & financial reporting to Employment & separation (main-branch fraud findings; Q-025); once its event id exists, Human Resources adds the `consumes` entry on `corrective-outcome-decisions/record-corrective-outcome`.
- `mgmt-shared-operations`: `ontologies/management/tools/operations/device-provisioning-and-lifecycle.yaml`, `record-device-not-returned`: output to `mgmt:subdomain/employment-separation` (C-20); name its event so offboarding can consume it.
- `mgmt-risk-compliance`: `ontologies/management/tools/operations/insurance-programme-management.yaml` new command `hand-over-condition-required` and `risk-assessment-and-treatment.yaml` `record-agreed-treatment` both emit `mgmt:event/conditions-of-employment-publication/condition-required-by-insurer-or-risk-position` (Q-031; C-06 item 4). Human Resources' consumer is already in place.
- `pt-management`: `ontologies/product-team/tools/operations/member-selection-and-hiring.yaml`: consume `mgmt:event/new-hire-intake/selected-person-withdrew` on the operation it names (Q-104 round 3; its work item). Product Team graph: add `pt:capability/long-absence-cover` `requires` `mgmt:capability/leave-administration` (Q-048).
- `bss-team-management`: `ontologies/business-support/tools/operations/hiring-under-corporate-procedures.yaml` (or the operation it names): consume `hire-approved`, `hire-declined-on-condition` and `selected-person-withdrew` from Talent acquisition (Q-104). Its contract `hiring-under-corporate-procedures.md` line 75 "Open" can then name the withdrawal notice. Its TMLU tool designs: the input `from` for the case-start notice changes to `mgmt:subdomain/employment-separation` (Q-036 item 4).
- `tech-team-management`: same input `from` change in its TMLU tool design (Q-036 item 4).

## Open points

- **No sending operation for the case-start notice (Q-036, C-01).** The sources name the sender (Employment & separation), the content and the receiver, not an operation. *Proposal* (builds on `termination-decision.yaml`, contract guarantee 8): a command `mgmt:operation/termination-decision/notify-team-of-case-start`, `ai_agent: none` (the capability is human-only), output to the member's team's Responsibilities & TMLUs, precondition 4. To adopt it, the steward or The Board accepts a new operation (C-06 covered only six commands).
- **No operation records Employment & separation's decision on a device not returned (C-20).** *Proposal* (builds on `offboarding.yaml`, contract guarantee 14): a command `mgmt:operation/offboarding/record-device-not-returned-decision` consuming Shared Operations' event. Same adoption condition. When a device counts as not returned stays policy content (Q-074).
- **The withdrawal event's second counterpart.** One event cannot name two counterparts in an `events` entry; `selected-person-withdrew` names `pt:` and the output carries `bss:` (as for `hire-approved`). The cross-domain contract named covers Product Teams only; Business Support's own hire has no contract (tool-design open question 4).
- What happens to an employment agreement or eligibility record already started for a person who withdraws is not recorded (new-hire-intake contract open question 7).
- Q-019: who sets the base pay of a successor CEO or CTO role stays parked (Management domain map).
- Q-033: the two Human Resources conditions (no case on a copy; a copy never offered in place of the original) are already termination-decision precondition 3 and guarantee 5; nothing changed.
- Q-126 / C-29: Member transfer handover and Transfer candidate availability are Technical files; Advancement outcome intake already receives every agreed move (Human Resources 10). No Human Resources change.
- Q-113: `employee-handed-back` is already emitted by `hand-over-employee`; consumers are `pt-management`'s.
- Q-130: recovering a bonus already paid depends on state wage-deduction law (and Canadian provincial employment standards), not in the RAG: evidence (E), then policy content (P). No change to `bonus-payout`.
- Checks not run here (no shell in this pass): `validate_tools.py`, `generate_tools.py` (a new permission `mgmt:permission/new-hire-intake/record-withdrawal` will be assembled), `validate_catalog.py`, `generate_catalog_index.py`.
