---
id: mgmt:domain-model/review/survey-knock-on/tech-talent-development
status: draft
owner: Management Team (Governance)
---

# Survey knock-on, pass 1: Technical Team, Talent Development

Decisions: the Talent Development rows of `ontologies/technical/domain-models/decisions-steward-survey.md` (Talent Development 1 to 11 and other 12 to 20), plus Experimentation & Innovation 11, which names this domain. TD stands for Talent Development, E&I for Experimentation & Innovation. Skipped: the "Same as" rows (other 13, 17, 18 and 20), and other 12, 15, 16 and 19, which change no file of this domain (they are listed under Other domains' files). All paths below are under `ontologies/technical/` unless stated. `validate_catalog.py` and `validate_tools.py` could not be run in this pass (no shell was available). The edits were checked against the validators' rules by reading them: no new error code is put in backticks or in an operation's error list, no operation id was changed, every precondition and guarantee number an operation lists exists in its contract, every `from` or `to` is a graph node, `open` or an external party, and every approver is an Actor node.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| TD1, TD2 | knowledge-catalog/capabilities/advancement-criteria-definition.md | Views of Product Teams and Business Support invited inside the capability; the team agrees by consensus; no Management approval, Management informed by report; publication reads the published role and pay framework, neither framework waits. Open questions 1 and 4 closed, 3 updated. |
| TD1, TD2 | knowledge-catalog/specifications/advancement-criteria-definition.feature | First scenario extended; two added (views invited before agreement; criteria not published before the role and pay framework is published). |
| TD1, TD2 | knowledge-catalog/contracts/advancement-criteria-definition.md | Inputs for selecting teams' views and the published role and pay framework; preconditions 5 and 6; guarantee 5; approval-not-defined row removed; two rows with codes to add; pay-check row reworded for a mismatch; `requires mgmt:capability/role-and-pay-frameworks` proposed. |
| TD1, TD2 | tools/operations/advancement-criteria-definition.yaml | propose-criteria inputs from Product Team and Business Support Membership & hiring; publish-criteria takes the framework from Talent acquisition, preconditions 2, 3, 5, 6, guarantees 1 to 5; approval-not-defined code removed. |
| TD1, TD3, TD5 | knowledge-catalog/capabilities/readiness-review.md | Capability assessor finds with the Mentor's input; finding lapses after a set period; transfer journeys start at the finding; finding kept in the team's own record. Open questions 1, 3, 6 and 8 updated. |
| TD1, TD3, TD5 | knowledge-catalog/specifications/readiness-review.feature | Three scenarios added (lapse; a finding to advance decides nothing, the team decides by consensus; the finding stays in the team). |
| TD1, TD3, TD5 | knowledge-catalog/contracts/readiness-review.md | Advancement finding goes to Consensus decisions & escalation; guarantees 6 to 8; lapsed-finding row with a code to add; `precedes consensus-decision-making` proposed. |
| TD1, TD3, TD5 | tools/operations/readiness-review.yaml | record-readiness-finding output to Consensus decisions & escalation, guarantees 1 to 8; read-readiness-finding guarantees 1, 2, 6, 8. |
| TD3 | knowledge-catalog/capabilities/transfer-candidate-availability.md | A listing ends when its readiness finding lapses. |
| TD3 | knowledge-catalog/specifications/transfer-candidate-availability.feature | Scenario added: a listing ends when its readiness finding lapses. |
| TD3 | knowledge-catalog/contracts/transfer-candidate-availability.md | Precondition 1 needs a finding that has not lapsed; guarantee 6; lapsed-finding row with a code to add. |
| TD3 | tools/operations/transfer-candidate-availability.yaml | withdraw-listing takes the lapse from Advancement & transfer pathways; guarantees 1, 3, 6. |
| TD1, TD4, TD5, TD6 | knowledge-catalog/capabilities/advancement-and-transfer-reporting.md | Named outcomes only for advancement and transfer, counts otherwise; a persistent mentor shortfall is reported, not escalated; the TMLU is closed before a transfer is reported; the journey ends when the report is sent. Open questions 1, 3 and 4 closed, 6 updated. |
| TD1, TD4, TD5, TD6 | knowledge-catalog/specifications/advancement-and-transfer-reporting.feature | Six scenarios changed or added. |
| TD1, TD4, TD5, TD6 | knowledge-catalog/contracts/advancement-and-transfer-reporting.md | Inputs (consensus on advancement, TMLU closed, persistent shortfall); counts carry no personal data; preconditions 5 and 6, guarantees 6 to 9; three undecided rows removed; TMLU row with a code to add; edges changed (see Graph changes needed). |
| TD1, TD4, TD5, TD6 | tools/operations/advancement-and-transfer-reporting.yaml | Inputs, guarantees and errors updated; three undecided codes removed; open notes updated. |
| TD5, TD6 | knowledge-catalog/contracts/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes.md | Exposed rows: named outcomes or counts, persistent shortfall; permitted interactions; individual-or-aggregate row removed; open questions 1 and 5 closed. |
| TD6 | knowledge-catalog/capabilities/mentor-capacity-monitoring.md | The team sets the measure; persistence is stated and passed to reporting. Open question 1 updated. |
| TD6 | knowledge-catalog/specifications/mentor-capacity-monitoring.feature | Scenario added: a persistent shortfall is stated and passed on for reporting. |
| TD6 | knowledge-catalog/contracts/mentor-capacity-monitoring.md | Measure from the Technical Team; output "A persistent mentor shortfall"; precondition 3 reworded; guarantee 6; `triggers advancement-and-transfer-reporting` proposed. |
| TD6 | tools/operations/mentor-capacity-monitoring.yaml | Measure input from `tech:team`; record-mentor-shortfall outputs to Advancement & transfer pathways, guarantees 2 to 6. |
| TD4, TD5 | knowledge-catalog/capabilities/member-transfer-handover.md | No TMLU handed over; the hand-over tells the Management Team nothing. Open question 1 closed, 8 updated. |
| TD4, TD5 | knowledge-catalog/specifications/member-transfer-handover.feature | Scenario added: no TMLU and no notice to the Management Team go with the hand-over. |
| TD4, TD5 | knowledge-catalog/contracts/member-transfer-handover.md | "Notice to Management" output removed; guarantee 5; move-notice row now declined. |
| TD4, TD5 | tools/operations/member-transfer-handover.yaml | move-notice undecided code removed; guarantees 1 to 5. |
| TD8, TD10 | knowledge-catalog/capabilities/mentor-matching.md | Mentor matched first, from the assessment; the two acceptances are the approval; a member a Product Team hired directly is matched only on that team's request. Open questions 3, 4 and 7 closed. |
| TD8, TD10 | knowledge-catalog/specifications/mentor-matching.feature | Rewritten: match from the recorded assessment before the plan; no other approver; no pairing without an assessment; two scenarios for a Product Team's request. |
| TD8, TD9, TD10 | knowledge-catalog/contracts/mentor-matching.md | Inputs: recorded assessment, Product Team request; pairing goes to Development planning and Responsibilities & TMLUs; precondition 1 and guarantees 1 to 4 rewritten, 7 added; the directly-hired undecided row replaced by a code to add; edges changed (see Graph changes needed). |
| TD8, TD10 | tools/operations/mentor-matching.yaml | Inputs from Onboarding & capability assessment and Product Team Membership & hiring; approver and approve-pairing caller become the Mentor; outputs to Onboarding & capability assessment and Responsibilities & TMLUs; development-plan code replaced by assessment-not-recorded; directly-hired undecided code removed. |
| TD5, TD8, TD9 | knowledge-catalog/capabilities/development-planning.md | Mentor matched first; the person and the matched mentor agree each plan and revision, no Capability assessor approval; the plan is an input to the first TMLU; plans kept in the team's own record. Open questions 1, 2 and 3 closed, 4 and 5 updated. |
| TD5, TD8, TD9 | knowledge-catalog/specifications/development-planning.feature | Rewritten: matched mentor in every scenario; the plan passes to the first TMLU; revisions agreed the same way; no plan before a mentor is matched; plan stays in the team's record. |
| TD5, TD8, TD9 | knowledge-catalog/contracts/development-planning.md | Pairing input; output to Responsibilities & TMLUs; precondition 3 (mentor matched) and 4; guarantees 2 and 3 rewritten, 6 added; agreement-not-defined row removed, no-mentor row added (existing code); edges changed. |
| TD5, TD8, TD9 | tools/operations/development-planning.yaml | Pairing input; approver and approve caller become the Mentor; outputs to Responsibilities & TMLUs; agreement-not-defined code removed. |
| TD8, TD10 | knowledge-catalog/capabilities/experiment-based-learning.md | The researcher agrees to host; directly hired members learn only with a mentor matched on request. Open question 1 narrowed, 8 closed. |
| TD8 | knowledge-catalog/specifications/experiment-based-learning.feature | Host agreement in the first scenario; scenario added: a member joins only when its researcher agrees to host. |
| TD8, TD10 | knowledge-catalog/contracts/experiment-based-learning.md | Input split (researcher's agreement to host; member's agreement, open); precondition 6, guarantee 8; host row with a code to add; member-agreement code narrowed; directly-hired row replaced by a code to add. |
| TD8, TD10 | tools/operations/experiment-based-learning.yaml | record-learning-experiment takes the host agreement from the Technology researcher, preconditions 1 to 4 and 6, guarantee 8; directly-hired undecided code removed. |
| TD5, TD8 | knowledge-catalog/capabilities/external-training-and-certification.md | Paid training checked against the team's agreed budget; budget changes go to consensus; records kept in the team's own record. Open questions 1 and 4 closed. |
| TD5, TD8 | knowledge-catalog/specifications/external-training-and-certification.feature | Two scenarios added (budget check; completion kept in the team's record). |
| TD5, TD8 | knowledge-catalog/contracts/external-training-and-certification.md | Budget-check input; precondition 5; guarantee 3 rewritten, 8 added; budget-line row with a code to add; purchase-route code narrowed; record-holder row removed; `requires budget-tracking` proposed. |
| TD5, TD8 | tools/operations/external-training-and-certification.yaml | approve-training-arrangement takes the budget check and sends the arrangement to Team budget & profit-share allocation, precondition 5; record-training-completion outputs to Mentoring & skill growth, guarantee 8, record-holder code removed. |
| TD8 | knowledge-catalog/capabilities/learning-effectiveness-review.md | An adjustment is agreed by the Mentor and the member; no Talent pathway steward approval. Open question 1 closed. |
| TD8 | knowledge-catalog/specifications/learning-effectiveness-review.feature | Adjustment scenario: agreed by the Mentor and the member, no other approver, plan revision in Development planning. |
| TD8 | knowledge-catalog/contracts/learning-effectiveness-review.md | Approval input and proposed-adjustment output to the Mentor and the member; guarantee 3 rewritten; open question 1 closed. |
| TD8 | tools/operations/learning-effectiveness-review.yaml | propose-adjustment and approve-adjustment: approver, caller and input become the Mentor. |
| TD7, other 14 | knowledge-catalog/capabilities/new-hire-onboarding.md | Order employment, placement proposed, admission by consensus, onboarding; a developing employee is proposed by themselves or their team; lab access in Identity & access management, existing sandbox. Open question 1 closed, 6 and 7 updated. |
| TD7, other 14 | knowledge-catalog/specifications/new-hire-onboarding.feature | Rewritten: admission in the first two scenarios; scenarios added for a person not admitted and for lab access. |
| TD7, other 14 | knowledge-catalog/contracts/new-hire-onboarding.md | Inputs: proposed placement, team's admission, lab access; preconditions 2 and 3 rewritten; guarantees 7 and 8; placement-or-selection row replaced by a code to add. |
| TD7, other 14, TD9 | tools/operations/new-hire-onboarding.yaml | Admission input from Membership & hiring; lab access input from Identity & access management; first-TMLU output to Responsibilities & TMLUs; placement-or-selection code removed. |
| TD7, TD11, E&I11 | knowledge-catalog/capabilities/graduate-intake.md | After admission, no part in stage 1 identification; a university is a separate kind of party; feedback from Talent Development's facts, to a research partner only after Management agreement and a research agreement. Open questions 1, 3 closed, 2 and 5 narrowed. |
| TD7, TD11 | knowledge-catalog/specifications/graduate-intake.feature | First scenario needs admission; two scenarios added (not admitted; nothing to a research partner without agreement). |
| TD7, TD11, E&I11 | knowledge-catalog/contracts/graduate-intake.md | Admission input; feedback output; precondition 2 rewritten; guarantees 5 and 6; two rows with codes to add; source-exchange code narrowed; identifying-whom-to-place now declined. |
| TD7, TD11 | tools/operations/graduate-intake.yaml | Admission input from Membership & hiring; guarantees 5 and 6; placement-or-selection code removed. |
| TD5, TD7, TD8 | knowledge-catalog/capabilities/capability-assessment.md | Assessment passes to mentor matching and development planning; kept in the team's own record, not reported to Management. Open questions 2, 4 and 5 updated. |
| TD5, TD8 | knowledge-catalog/specifications/capability-assessment.feature | Pass-on scenario now to mentor matching and development planning; scenario added: the assessment stays in the team's record. |
| TD5, TD8 | knowledge-catalog/contracts/capability-assessment.md | Output to Mentoring & skill growth; guarantee 4 rewritten, 6 added; `mentor-matching requires capability-assessment` proposed. |
| TD5, TD8 | tools/operations/capability-assessment.yaml | record-assessment outputs to Mentoring & skill growth; guarantee 6. |
| TD2 | knowledge-catalog/capabilities/technical-skills-framework.md | The skills framework and the role and pay framework are drafted in parallel and neither waits. Open questions 1 and 2 partly settled. |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| TD1 | Technical | `tech:journey/advancement-criteria-setting`: remove the selecting teams' capabilities from stage 2 (views are invited inside Advancement criteria definition) and the stage 4 gap on Management approval. (applied: the stage 2 gap on consultation was left as it is: the row does not name it) |
| TD2 | Technical | Add `tech:capability/advancement-criteria-definition` requires `mgmt:capability/role-and-pay-frameworks`. (applied) |
| TD1 | Technical | Add `tech:capability/readiness-review` precedes `tech:capability/consensus-decision-making`; remove the stage 2 gap on who decides advancement in `tech:journey/member-advancement`. (applied) |
| TD3 | Technical | `tech:journey/transfer-to-product-team` and `tech:journey/transfer-to-business-support`: remove the readiness-review stage, since the journeys start at the finding. (applied) |
| TD6 | Technical | Replace `tech:capability/mentor-capacity-monitoring` precedes `tech:capability/advancement-and-transfer-reporting` with `triggers`. (applied) |
| TD6 | Technical | Remove `tech:capability/advancement-and-transfer-reporting` parallel_with `tech:capability/escalation-to-management` (escalation only follows failed consensus). (applied) |
| TD4 | Technical | Add `tech:capability/tmlu-record-keeping` precedes `tech:capability/advancement-and-transfer-reporting`. (applied) |
| TD8 | Technical | Remove `tech:capability/mentor-matching` requires `tech:capability/development-planning`; add `mentor-matching` requires `capability-assessment` and `development-planning` requires `mentor-matching`. (applied) |
| TD8 | Technical | `tech:journey/new-hire-onboarding-and-assessment`: swap stages 5 (plan) and 6 (match). (applied) |
| TD9 | Technical | Replace `mentor-matching` precedes `tmlu-negotiation` with `tech:capability/tmlu-negotiation` requires `mentor-matching`; add `tmlu-negotiation` requires `development-planning`; remove the stage 7 gap on the plan and the first TMLU. (applied: the stage 7 gap on the plan and the first TMLU removed in `tech:journey/new-hire-onboarding-and-assessment`) |
| TD8 | Technical | Add `tech:capability/external-training-and-certification` requires `tech:capability/budget-tracking`; remove the stage 5 gap on where a certification is recorded in `tech:journey/external-training-and-certification`. (applied) |
| TD7 | Technical | `tech:journey/new-hire-onboarding-and-assessment` and `tech:journey/graduate-intake`: add an admission stage before onboarding and intake, and an edge from New-hire onboarding and Graduate intake requiring the admission capability (for `tech-team-management` to name, for example `tech:capability/member-selection`); remove the stage 1 placement-or-selection gaps. (not applied: no exact id (the admission capability is "for `tech-team-management` to name" and is still not named in the graph), and it conflicts with Human Resources 8 as carried in `mgmt:journey/technical-team-placement` ("a placed person needs no further team selection")) (not applied: no exact id (the admission capability is "for `tech-team-management` to name" and is still not named in the graph), and it conflicts with Human Resources 8 as carried in `mgmt:journey/technical-team-placement` ("a placed person needs no further team selection")) |
| E&I11, TD11 | Technical | `tech:journey/graduate-intake`, stage 4: Research partnership coordination stays only where a recorded research partnership exists; replace the feedback gap with the TD11 rule. (not applied: conflicts with the Experimentation & Innovation row (E&I 11), which removes the same use; graph unchanged until the two teams agree) (not applied: conflicts with the Experimentation & Innovation row (E&I 11), which removes the same use; graph unchanged until the two teams agree) |
| TD5 | Management | `mgmt:journey/employee-transfer-between-teams`: add `tech:capability/advancement-and-transfer-reporting` to stage 1. (applied: Management graph) |
| TD7 | Management | `mgmt:journey/technical-team-placement`: remove `tech:capability/graduate-intake` from stage 1; remove the stage 2 placement-or-selection gap. (applied: Management graph) |
| TD1 | Management | `mgmt:journey/pay-change-after-advancement`: whether `tech:capability/readiness-review` stays in stage 1, since the trigger is now the team's consensus on advancement. (not applied: asks whether a capability stays; no change is named) |
| TD10 | Product Team | `pt:journey/new-member-integration`: remove `tech:capability/mentor-matching` from stage 3 (a service on request, not a stage). (applied: the use removed and, with nothing left in it, stage 3 removed (stage 4 is now stage 3)) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| TD1 | Technical | tech.not-ready.selecting-team-views-not-invited | Criteria are to be agreed before Product Teams' and Business Support's views have been invited; nothing is agreed. (applied) |
| TD2 | Technical | tech.not-ready.role-and-pay-framework-not-published | Criteria are to be published before the Management Team's role and pay framework is published; nothing is published. (applied) |
| TD3 | Technical | tech.not-ready.readiness-finding-lapsed | A readiness finding is used, or a listing rests on one, after its set period has passed; a new review is needed. (applied) |
| TD4 | Technical | tech.not-ready.tmlu-not-closed-before-transfer-report | A transfer is to be reported before the member's Technical Team TMLU is closed; nothing is reported. (applied) |
| TD10 | Technical | tech.declined.mentoring-not-requested-by-product-team | A mentor or a learning experiment is sought for a member a Product Team hired directly and that team has not asked; no pairing is proposed. (applied) |
| TD8 | Technical | tech.not-ready.researcher-has-not-agreed-to-host | The Technology researcher who owns an experiment has not agreed to host the member; the member is not shown as learning on it. (applied) |
| TD8 | Technical | tech.not-ready.training-outside-agreed-budget-line | A paid training arrangement falls outside every line of the team's agreed budget; nothing is committed until the team agrees a budget change. (applied) |
| TD7 | Technical | tech.not-ready.person-not-admitted-by-team | Onboarding or graduate intake is asked for a person the Technical Team has not admitted by consensus; nothing starts. (applied) |
| TD11 | Technical | tech.not-ready.research-partnership-not-agreed | Feedback on graduates is to go to a research partner without Management agreement and a research agreement; nothing is told. (applied) |
| TD1 | Technical | tech.undecided.advancement-criteria-approval-not-defined | Retire: no longer raised. (applied) |
| TD1 | Technical | tech.undecided.advancement-decision-not-defined | Retire: no longer raised in this domain (the team decides by consensus). (not applied: tech.undecided.advancement-decision-not-defined is still used in member-advancement.md, competency-questions.md, tmlu-review.md and 1 more) |
| TD5 | Technical | tech.undecided.outcome-report-individual-or-aggregate | Retire: named for advancement and transfer, counts otherwise. (not applied: tech.undecided.outcome-report-individual-or-aggregate is still used in competency-questions.md) |
| TD6 | Technical | tech.undecided.mentor-shortfall-report-not-defined | Retire: carried by Advancement and transfer reporting. (not applied: tech.undecided.mentor-shortfall-report-not-defined is still used in steward-survey-sources.md, mentor-capacity.md, competency-questions.md) |
| TD5 | Technical | tech.undecided.move-notice-to-management-not-defined | Retire once the Management side stops citing it. (not applied: tech.undecided.move-notice-to-management-not-defined is still used in mentor-capacity.md, competency-questions.md, member-transfer-handover.md) |
| TD10 | Technical | tech.undecided.mentoring-for-directly-hired-members | Retire: replaced by tech.declined.mentoring-not-requested-by-product-team. (applied) |
| TD8 | Technical | tech.undecided.development-plan-agreement-not-defined | Retire once Team Management's files stop citing it. (not applied: tech.undecided.development-plan-agreement-not-defined is still used in competency-questions.md) |
| TD7 | Technical | tech.undecided.placement-or-own-selection | Retire once Team Management's and Management's files stop citing it; replaced by tech.not-ready.person-not-admitted-by-team. (not applied: tech.undecided.placement-or-own-selection is still used in new-hire-employment.md, technical-team-placement.md, steward-survey-sources.md and 8 more) |
| TD5 | Technical | tech.undecided.certification-record-holder-not-defined | Retire: records stay in the team's own record. (not applied: tech.undecided.certification-record-holder-not-defined is still used in external-training-and-certification.md) |
| TD2 | Technical | tech.undecided.advancement-criteria-pay-check-not-defined | Update meaning: what follows when the criteria do not match the published role and pay framework. (applied) |
| TD6 | Technical | tech.undecided.mentor-sufficiency-not-defined | Update meaning: the team sets the measure, persistence included, and has not set it. (applied) |
| TD8 | Technical | tech.undecided.member-joining-experiment-agreement-not-defined | Update meaning: only whether the member's own agreement is needed. (applied) |
| TD8 | Technical | tech.undecided.training-purchase-route-not-defined | Update meaning: only the purchase route and limit. (applied) |
| TD11 | Technical | tech.undecided.graduate-source-exchange-not-defined | Update meaning: only what may be shared about a named graduate. (applied) |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| TD1 | Membership & hiring (Product Team; Business Support Team) | Advancement & transfer pathways (Technical) | views on advancement and transfer criteria | Customer/supplier; mirror in both teams' maps (applied: technical) (applied: product-team) (applied: business-support) |
| TD2 | Talent acquisition (Management) | Advancement & transfer pathways (Technical) | published role and pay framework | Published constraint; mirror in the Management map (applied: technical) (applied: management, already present) |
| TD1 | Advancement & transfer pathways | Consensus decisions & escalation (Technical) | readiness finding for advancement | Inside the team, between domains: agreed message (applied) |
| TD1 | Consensus decisions & escalation | Advancement & transfer pathways (Technical) | advancement decision by consensus | Inside the team, between domains: agreed message (applied) |
| TD4 | Responsibilities & TMLUs | Advancement & transfer pathways (Technical) | TMLU closed on transfer | Inside the team, between domains: agreed message (applied) |
| TD6 | Advancement & transfer pathways | Talent retention (Management) | add "persistent mentor shortfall" to the existing "advancement & transfer outcomes" row | Existing row widened; mirror in the Management map (applied: technical) (applied: management, already present) |
| TD8, TD9 | Onboarding & capability assessment; Mentoring & skill growth | Responsibilities & TMLUs (Technical) | development plan and mentor match for the first TMLU | Inside the team, between domains: agreed message (applied) |
| TD8 | Onboarding & capability assessment ↔ Mentoring & skill growth | (same domain) | widen "development plans" to "assessments, pairings and development plans" (match from the assessment, plan with the matched mentor) | Shared model inside Talent Development (applied) |
| TD10 | Membership & hiring (Product Team) | Mentoring & skill growth (Technical) | request for a mentor for a directly hired member, and the mentoring service | Service on request; mirror in the Product Team map (applied: technical) (applied: product-team) |
| TD8 | Mentoring & skill growth | Team budget & profit-share allocation (Technical) | training cost checked against the agreed budget | Inside the team, between domains: agreed message (applied) |
| TD7 | Membership & hiring (Technical) | Onboarding & capability assessment | admission by consensus | Inside the team, between domains: agreed message (applied) |
| other 14 | Identity & access management (Business Support) | Onboarding & capability assessment (Technical) | lab access granted to an existing sandbox | Service; mirror in the Business Support map (applied: technical) (applied: business-support) |
| TD11, E&I11 | Universities & research community | Onboarding & capability assessment | change the existing "graduate hires" row's direction to Two-way (graduate feedback), through the anti-corruption layer | External party, anti-corruption layer (applied) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| TD7 | Technical | Decisions from review, "Is placement in the team part of hiring a Technical Team member?": still true, but reads as if placement alone brings a person in; TD7 adds the team's admission by consensus between placement and onboarding. (not applied: the added admission step conflicts with Human Resources 8 as carried in the Management graph ("a placed person needs no further team selection"); left for the steward) |
| TD1 to TD11 | Technical | No open question in the domain map is closed: it records none left from review. The Talent Development section's text states no old position. (applied: nothing to change in the domain map) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| TD4 | `tech-team-management` | `ontologies/technical/knowledge-catalog/contracts/tmlu-record-keeping.md` and its tool design | Closing the TMLU on transfer out, before the outcome report; record stays closed. |
| TD9 | `tech-team-management` | `ontologies/technical/knowledge-catalog/contracts/tmlu-negotiation.md`, `responsibility-allocation.md` and their tool designs | First TMLU takes the development plan and the mentor match; `tech.undecided.development-plan-agreement-not-defined` and the plan-and-first-TMLU question are settled. |
| TD7 | `tech-team-management` | `ontologies/technical/knowledge-catalog/capabilities/member-selection.md` (or the admission capability it names) | Admission by consensus after a proposed placement; stop citing `tech.undecided.placement-or-own-selection`. |
| TD6 | `tech-team-management` | `ontologies/technical/knowledge-catalog/contracts/escalation-to-management.md` | Escalation follows only failed consensus, not a mentor shortfall. |
| TD8 | `tech-team-management` | `ontologies/technical/knowledge-catalog/contracts/budget-tracking.md` | Training cost check against the agreed budget as an input from Mentoring & skill growth. |
| other 12 | `tech-team-management` | Responsibilities & TMLUs entries, contracts and tool designs | Steps a TMLU change passes and who reads a TMLU. |
| TD5 | `mgmt-human-resources` | `ontologies/management/knowledge-catalog/contracts/advancement-outcome-intake.md` | Named outcomes only for advancement and transfer, counts otherwise; persistent mentor shortfall; no notice from the hand-over. (applied) |
| TD5 | `mgmt-human-resources` | Contracts of the capabilities in `mgmt:journey/employee-transfer-between-teams` that cite the move notice | Transfer notice comes from Advancement and transfer reporting; stop citing `tech.undecided.move-notice-to-management-not-defined`. (applied: no Management file cited the code; the source is stated in advancement-outcome-intake, guarantee 8) |
| TD7 | `mgmt-human-resources` | `ontologies/management/knowledge-catalog/contracts/technical-team-placement.md`, `talent-acquisition-to-onboarding-capability-assessment-placed-people.md` | Placement is proposed; the Technical Team admits by consensus; stop citing `tech.undecided.placement-or-own-selection`. (not applied: conflicts with Human Resources 8 as carried in technical-team-placement, "a placed person needs no further team selection", and with its guarantee 3 that a role holder decides the placement; whether admission by consensus is a further selection is for the steward) |
| TD2 | `mgmt-human-resources` | `ontologies/management/knowledge-catalog/contracts/role-and-pay-frameworks.md` | Its published framework is read by advancement criteria publication; the frameworks are drafted in parallel. (applied) |
| other 14, other 15 | `bss-data-management-security` | `ontologies/business-support/knowledge-catalog/contracts/access-provisioning.md` and related | Lab access to an existing sandbox for a newly placed person; identity separate from accounts. |
| TD5 | `bss-data-management-security` | Records management & retention entries | The team's own record of assessments, plans, findings and course records. |
| TD10 | `pt-management` | `pt:journey/new-member-integration` files and `ontologies/product-team/domain-models/context-map.md` | Mentor matching is a service on request, not a stage. (applied for `pt-management`: agreed, and new-member-onboarding entry and specification updated; the journey stage and the context-map row are the graph steward's and the cartographer's) |
| other 14 | `tech-experimentation-innovation` | `ontologies/technical/knowledge-catalog/contracts/sandbox-provisioning.md` | The lab-access request is part of Sandbox provisioning; the person joins an existing sandbox. |
| TD8 | `tech-experimentation-innovation` | `ontologies/technical/knowledge-catalog/contracts/practical-experimentation.md` | The researcher's agreement to host a learning member. |
| TD11, E&I11 | `tech-experimentation-innovation` | `ontologies/technical/knowledge-catalog/contracts/research-partnership-coordination.md` | Leaves graduate intake stage 4 unless a recorded partnership exists. |
| TD11 | `mgmt-strategy-governance` | Governance entries on partnership agreement | Management agreement and a research agreement before anything is shared with a research partner. |
| other 16 | `tech-team-management`, `mgmt-finance-investor-relations` | Team budget and books entries | Each team's agreed budget is written to the Management Team's books. |
| other 19 | `pt-product-evolution` and the Product Team's owners | Product Team store entries | Help content, usability material and new-idea models in the team's own stores. (applied: pt-product-evolution, new-idea models already stated in proposed-ontology-drafting by Product Evolution 2; help content and usability material are other owners') |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| TD3 | The set period after which a readiness finding lapses is not stated. |
| TD3 | What counts as a ready member left unselected for long is not stated. |
| TD6 | The team has not set its measure of enough mentors or of persistence. |
| TD1 | Which report informs the Management Team of agreed criteria is not named. |
| TD2 | What follows when criteria do not match the published role and pay framework is not stated. |
| TD10 | What a match for a member a Product Team hired directly is made from (no Technical Team assessment). |
| TD8 | The purchase route and limit for paid training, and whether the member's own agreement to join an experiment is needed. |
| TD11 | What may be shared about a named graduate. |
| TD7 | Which capability in Membership & hiring records the admission; for `tech-team-management` to name. |
| other 13, 17, 18, 20 | "Same as" rows: carried by the owning domains' agents. |
| all | `validate_catalog.py` and `validate_tools.py` were not run (no shell); checked by reading their rules. |

## Pass 2: rows from other domains

Applied in this domain's files only (paths under `ontologies/technical/`). The ` (applied)` / ` (not applied: ...)` markers were not added to the other agents' notes files, because this run was told to edit only its own domain's files and this notes file; the outcome of each row is recorded here instead. `validate_catalog.py` and `validate_tools.py` could not be run (no shell). New error codes are written as "code to add" in contracts and in operation notes only, never in an operation's error list.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| `bss-data-management-security` | DMS 18 | knowledge-catalog/capabilities/capability-assessment.md | Exceptions: consent recorded by the team, personal data in the team's own restricted store under the retention schedule, sensitivity by Business Support's data classification, privacy referral alongside; Personal data section updated; source added. (applied) |
| `bss-data-management-security` | DMS 18 | knowledge-catalog/specifications/capability-assessment.feature | Three scenarios added (consent and restricted store; no assessment without consent; a privacy referral does not stop the assessment). (applied) |
| `bss-data-management-security` | DMS 18 | knowledge-catalog/contracts/capability-assessment.md | Consent input; precondition 3; guarantee 7; error row with code to add `tech.not-ready.assessment-consent-not-recorded`; open question 6 updated. (applied) |
| `bss-data-management-security` | DMS 18 | tools/operations/capability-assessment.yaml | record-assessment: consent input, preconditions 1 to 3, guarantees 1 to 7; open question updated. Readiness review and the other records of this domain were not changed: the row names "research and assessment entries", and only Capability assessment is an assessment entry with no consent rule yet. Where the restricted store sits is not agreed. (applied) |
| `bss-people-enablement` | People Enablement 6 | `tech:journey/talent-practice-review` stage 2 | Not applied: the decision says the Technical Team collects its own member feedback but names no capability, and none exists; naming one is either a new capability (graph node, owner and `part_of`) or widening Learning effectiveness review to take member feedback. For the steward; the graph change is the Technical knowledge-steward's. |
| `bss-team-management` | BSS Team Management 6 | knowledge-catalog/contracts/advancement-and-transfer-reporting.md, specifications/advancement-and-transfer-reporting.feature, capabilities/advancement-and-transfer-reporting.md, tools/operations/advancement-and-transfer-reporting.yaml | Input "Whether the first TMLU with the receiving team is agreed" (from `bss:subdomain/responsibilities-tmlus`, no context-map row yet); guarantee 10 (transfer to Business Support reported with that TMLU marked pending); scenario added; Exceptions line; propose and approve operations list guarantee 10. Also fixed a table broken by a paragraph in Related capabilities. (applied) |
| `mgmt-human-resources` | HR 8 | knowledge-catalog/contracts/new-hire-onboarding.md, specifications/new-hire-onboarding.feature, capabilities/new-hire-onboarding.md, tools/operations/new-hire-onboarding.yaml | A hire the Technical Team selected itself skips placement: input "The team's own selection"; placement and admission inputs now conditional; precondition 2 and guarantee 7 widened; scenario added. "Graduates go to Talent acquisition" already held in graduate-intake; `tech.undecided.placement-or-own-selection` was already gone from this domain's files (pass 1). (applied, in part) |
| `mgmt-human-resources` | HR 8 | new-hire-onboarding (as above) | "A placed person needs no further team selection" not applied: it may conflict with Talent Development 7 (the Technical Team admits a placed person by consensus). Both are recorded decisions; whether admission is a "further selection" is for the steward. Noted in the contract's and entry's open points. (not applied: possible conflict with Talent Development 7) |
| `mgmt-human-resources` | HR 9 | knowledge-catalog/contracts/advancement-and-transfer-reporting.md | Guarantee 6 now cites HR 9 (only role-changing outcomes cross by name); assessments, plans and findings already stayed in the team (Talent Development 5). (applied) |
| `mgmt-human-resources` | HR 12 | knowledge-catalog/contracts/technical-skills-framework.md, specifications/technical-skills-framework.feature, capabilities/technical-skills-framework.md, tools/operations/technical-skills-framework.yaml | The framework must fit the published competencies: precondition 3, guarantee 6, scenario added; `mgmt.undecided.competencies-and-technical-skills-framework` removed from the contract and both operations, replaced by code to add `tech.not-ready.skills-framework-does-not-fit-competencies`; approve operation takes the competencies, preconditions 2 and 3, guarantee 6. Still open: whether the Management Team must agree the framework. (applied) |
| `mgmt-team-management` | Mgmt Team Management 7 | knowledge-catalog/contracts/mentor-capacity-monitoring.md, specifications/mentor-capacity-monitoring.feature, capabilities/mentor-capacity-monitoring.md, tools/operations/mentor-capacity-monitoring.yaml | Mentor half: a shortfall is raised in one act with no separate approval; guarantee 2 reworded, scenario added, open question 3 (contract) and 5 (entry) closed, operation note updated (no approval block). Also fixed a table broken by a blank line in Related capabilities. The cover-gap half is `tech-team-management`'s. (applied) |
| `mgmt-team-management` | Mgmt Team Management 10 | conduct and conflict-of-interest application | Not applied: the capability is `part_of` Consensus decisions & escalation, owned by `tech-team-management`; nothing in this domain. (not applied: other domain's file) |
| `tech-experimentation-innovation` | E&I 11 | knowledge-catalog/capabilities/graduate-intake.md, contracts/graduate-intake.md | Already carried in pass 1 (see Changed, TD7, TD11, E&I11); no further change. (applied) |
| `tech-team-management` | Tech Team Management 6 | knowledge-catalog/contracts/development-planning.md | Input "The TMLU review's result"; precondition 5; Related row `development-planning requires tmlu-review` mirroring the TMLU review contract. No scenario or error code added (none named). (applied) |
| `tech-team-management` | Tech Team Management 6 | knowledge-catalog/contracts/member-transfer-handover.md | Related row now `membership-change-handling requires member-transfer-handover`, replacing `parallel_with`; open question 7 partly closed. (applied) |
| `tech-team-management` | Tech Team Management 6 | knowledge-catalog/contracts/mentor-capacity-monitoring.md, capabilities/mentor-capacity-monitoring.md | Use in stage 5 of `tech:journey/membership-adjustment-after-transfer` recorded (Rules enforced, open question 6, Used by). (applied) |
| `tech-team-management` | Tech Team Management 12 | development-planning contract | The edge is cited as Team Management 6, which the decision text names ("a new development plan requires the TMLU review's result"); Team Management 12 changes nothing in this domain's files. (applied, as Team Management 6) |

New error codes for the Technical `contracts/errors.md` (stage B): `tech.not-ready.assessment-consent-not-recorded` (an assessment is to be recorded and the person's consent has not been recorded; nothing is recorded) and `tech.not-ready.skills-framework-does-not-fit-competencies` (a revision is to be approved and does not fit the published role competencies; nothing is approved). `mgmt.undecided.competencies-and-technical-skills-framework` is no longer used in Technical files. (applied)
