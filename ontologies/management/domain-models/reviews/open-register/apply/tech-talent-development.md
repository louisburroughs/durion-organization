---
id: mgmt:domain-model/review/open-register/apply/tech-talent-development
status: draft
owner: Management Team (Governance)
---

# Open register, apply: `tech-talent-development`

Carries the final answers of `FINAL-SET.md` that name this agent first or change a file of Talent Development (tech-059 to tech-064, bss-038, bss-061, mgmt-062) and the W rows of `register-technical.md` that name it first (tech-020, tech-021). Only Technical Talent Development catalog and tools files were edited. Each changed entry has the source line `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)` (for tech-021, a W row, the id is cited from `register-technical.md`). No graph, `errors.md`, glossary, domain map, context map or generated file was edited. tech-062 changes nothing (Option A: no rule proposed; the recorded TD 11 rule stands). tech-089, tech-091 (P) and tech-094 (R) were not answered. No new capability is added by any of these items; bss-038 widens an existing one.

## Changed

| Item | File | What changed |
|---|---|---|
| tech-059 | `technical/knowledge-catalog/capabilities/advancement-criteria-definition.md` | Exception added: criteria that do not match the published role and pay framework are not published, no advancement is decided on them, the team revises them or sends a request in the next report, the framework stays as published; a request for a missing role goes to Talent acquisition and the Management Team decides. Open question 3 closed. |
| tech-059 | `technical/knowledge-catalog/specifications/advancement-criteria-definition.feature` | Two scenarios added (mismatch not published; request for a missing role). |
| tech-059 | `technical/knowledge-catalog/contracts/advancement-criteria-definition.md` | Precondition 7 and guarantee 6 added; the undecided pay-check error row replaced by `tech.declined.advancement-criteria-do-not-match-role-and-pay-framework`; open question 3 closed. |
| tech-059 | `technical/tools/operations/advancement-criteria-definition.yaml` | `publish-criteria`: precondition 7, guarantee 6, the new code in place of the undecided one; notes reworded. |
| tech-059, tech-063 | `technical/knowledge-catalog/capabilities/advancement-and-transfer-reporting.md`, `.../specifications/advancement-and-transfer-reporting.feature`, `.../contracts/advancement-and-transfer-reporting.md`, `technical/tools/operations/advancement-and-transfer-reporting.yaml` | The report also tells the Management Team of agreed criteria (no member names) and is also sent to Talent acquisition's role and pay frameworks (tech-063, guarantee 11); a request about the framework travels in the next report (tech-059, guarantee 12). Inputs, outputs, two scenarios and operation guarantees added. |
| tech-063 | `technical/knowledge-catalog/capabilities/advancement-criteria-definition.md`, `.../contracts/advancement-criteria-definition.md`, `.../specifications/advancement-criteria-definition.feature` | Open question 1 closed (the report is Advancement and transfer reporting); guarantee 7 and one scenario added. |
| tech-063 | `technical/knowledge-catalog/capabilities/readiness-review.md`, `.../contracts/readiness-review.md`, `technical/tools/operations/readiness-review.yaml` | States that readiness review leaves stage 1 of `mgmt:journey/pay-change-after-advancement` (open question closed; the edge removal is the Management graph's). |
| tech-064 | `technical/knowledge-catalog/capabilities/advancement-and-transfer-reporting.md`, `.../specifications/advancement-and-transfer-reporting.feature`, `.../contracts/advancement-and-transfer-reporting.md`, `technical/tools/operations/advancement-and-transfer-reporting.yaml` | Definition of a ready member left unselected for long (finding stands, listed as available, unselected for the whole of the set period); reported as a count. Precondition 2, guarantee 4, scenario and operation notes now say only the period (tech-089) is open. |
| tech-064 | `technical/knowledge-catalog/capabilities/transfer-candidate-availability.md`, `.../contracts/transfer-candidate-availability.md` | The definition stated in the exceptions; source line added. |
| tech-060 | `technical/knowledge-catalog/capabilities/mentor-matching.md`, `.../contracts/mentor-matching.md`, `.../specifications/mentor-matching.feature`, `technical/tools/operations/mentor-matching.yaml` | A match for a member a Product Team hired directly is made from the team's request only (role and responsibilities, what mentoring is asked for, availability, the member's agreement); no TMLU content, no assessment; the member's goals only if the member agrees; assessment only with agreement. Input row, guarantee 8, scenario and notes added; open question 4 closed. |
| tech-061 | `technical/knowledge-catalog/capabilities/experiment-based-learning.md`, `.../contracts/experiment-based-learning.md`, `.../specifications/experiment-based-learning.feature`, `technical/tools/operations/experiment-based-learning.yaml` | The member's own agreement to join an experiment is needed: precondition 7, guarantee 9, a scenario, the input made required, the undecided code replaced by `tech.not-ready.member-has-not-agreed-to-join-experiment`. |
| tech-061 | `technical/knowledge-catalog/capabilities/development-planning.md`, `.../contracts/development-planning.md`, `.../specifications/development-planning.feature`, `technical/tools/operations/development-planning.yaml` | Joining an experiment is a plan revision agreed by the member and the matched mentor (guarantee 7, scenario); `approve-development-plan` guarantee 7 added. |
| tech-061 | `technical/knowledge-catalog/capabilities/external-training-and-certification.md`, `.../contracts/external-training-and-certification.md`, `.../specifications/external-training-and-certification.feature`, `technical/tools/operations/external-training-and-certification.yaml` | Purchase route: within the agreed budget line the team buys without further approval, procurement advice is advice and not a gate, a budget change goes to consensus; the undecided route code replaced by `tech.undecided.training-purchase-limit-not-set` (the limit is tech-091); one scenario added; open question 2 closed in part. |
| bss-038 | `technical/knowledge-catalog/capabilities/learning-effectiveness-review.md`, `.../contracts/learning-effectiveness-review.md`, `.../specifications/learning-effectiveness-review.feature`, `technical/tools/operations/learning-effectiveness-review.yaml` | Widened to collect the Technical Team's own member feedback (input, output, guarantee 7, a scenario, new operation `tech:operation/learning-effectiveness-review/record-member-feedback`, kind command, mode unchanged ai-assisted, no approval). |
| bss-061 | `technical/knowledge-catalog/capabilities/capability-assessment.md`, `.../contracts/capability-assessment.md`, `.../capabilities/development-planning.md`, `.../capabilities/readiness-review.md` | Where each restricted store sits stated (Option C): assessments in Onboarding & capability assessment, development plans in Mentoring & skill growth, readiness findings in Advancement & transfer pathways; every store needs a named holder under the retention schedule (holder not named). |
| tech-021 | `technical/knowledge-catalog/contracts/new-hire-onboarding.md` | The code `tech.undecided.placement-or-own-selection` is no longer named in this contract (it was named only in a closed open question). No Talent Development tool design uses it. |
| tech-020 | none | The three specifications named (`responsibility-allocation`, `tmlu-negotiation`, `commitment-matching`) belong to Team Management capabilities; not edited here (see Other domains' files). |
| mgmt-062 | none in catalog | A stage note in two journeys, which is graph text (see Graph changes needed). |

## Graph changes needed

| Item | Team graph | Change (add/remove edge or node, exact ids) |
|---|---|---|
| tech-063 | Management | Remove the `uses` edge from `mgmt:journey/pay-change-after-advancement` stage 1 to `tech:capability/readiness-review`; stage 1 keeps `mgmt:capability/advancement-outcome-intake` and `tech:capability/advancement-and-transfer-reporting` (Board choice; Management steward). |
| bss-038 | Technical | `tech:journey/talent-practice-review`, stage 2 "Collection of member feedback": add the use of `tech:capability/learning-effectiveness-review` and remove the gap "No Technical Team capability covers collecting members' feedback on their development." (the stage's roles `bss:role/people-practice-trainer` and `mgmt:role/reward-and-retention-specialist` are as the graph has them; whether to add `tech:role/capability-assessor` is for the steward and was not decided). |
| bss-038 | Management | In stage 1 of `mgmt:journey/hiring-procedure-maintenance`, replace the `uses` edge to `bss:capability/recruiting-partner-performance-review` by one to `bss:capability/people-practice-materials-feedback` (the answer's own text; Business Support and Management side). |
| mgmt-062 | Technical | Stage note on stage 3 "Admission to the team" of `tech:journey/graduate-and-developing-employee-placement`: "If the team declines, nothing starts; the matter returns to Talent acquisition, and any further ask must state what has changed." If stages have no note field, put it in the journey `description`. Keep the existing `tech:capability/placed-person-admission` edges. No new edge or property type. |
| mgmt-062 | Management | The same stage note on stage 2 of `mgmt:journey/technical-team-placement`; `mgmt-human-resources` rewords that stage's gap so a decline returns the person to stage 1. |

## Error codes needed

| Item | Team | Code | Meaning |
|---|---|---|---|
| tech-059 | Technical | `tech.declined.advancement-criteria-do-not-match-role-and-pay-framework` | Criteria drafted or agreed do not match the published role and pay framework; they are not published, no advancement is decided on them, and the framework stays as published. Raised by `tech:catalog/contract/advancement-criteria-definition`. |
| tech-061 | Technical | `tech.not-ready.member-has-not-agreed-to-join-experiment` | A member is to be shown as learning on an experiment and the member and the Mentor have not agreed the joining as a revision of the plan. Raised by `tech:catalog/contract/experiment-based-learning`. |
| tech-061 | Technical | `tech.undecided.training-purchase-limit-not-set` | A paid training arrangement is to be bought and the limit for paid training (`tech-091`) has not been set. Raised by `tech:catalog/contract/external-training-and-certification`; replaces `tech.undecided.training-purchase-route-not-defined`. |
| tech-059 | Technical | retire `tech.undecided.advancement-criteria-pay-check-not-defined` (mgmt-099 rule) | No contract or tool design of Talent Development uses it now; replaced by the declined code above. Keep the row, mark it retired with its replacement; flag any competency question citing it for retest. |
| tech-061 | Technical | retire `tech.undecided.member-joining-experiment-agreement-not-defined` (mgmt-099 rule) | No contract or tool design uses it now; replaced by `tech.not-ready.member-has-not-agreed-to-join-experiment`. Same handling. |
| tech-061 | Technical | retire `tech.undecided.training-purchase-route-not-defined` (mgmt-099 rule) | No contract or tool design uses it now; replaced by `tech.undecided.training-purchase-limit-not-set`. It is still cited in Technical `competency-questions.md` (two lines) and in `survey-knock-on/tech-talent-development.md`; retire after those are retested. |
| tech-021 | Technical | retire `tech.undecided.placement-or-own-selection` | No Talent Development file uses it any more. Still cited by `commitment-matching`, `responsibility-allocation` and `tmlu-negotiation` contracts (Team Management), Management contracts and competency questions; retire when those are updated. |

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |
|---|---|---|---|---|
| bss-061 | Technical, Onboarding & capability assessment | Business Support, Privacy & data protection | Privacy referral for the restricted stores of assessments, development plans and readiness findings (one row for the whole domain; the stores sit in Onboarding & capability assessment, Mentoring & skill growth and Advancement & transfer pathways). Runs alongside the assessment and does not stop it. | Customer-supplier (the cartographer to confirm; the final set names the row and no pattern) |
| tech-063 | Technical, Advancement & transfer pathways | Management, Talent acquisition (role and pay frameworks) | "Agreed advancement criteria", from the report that already goes to Talent retention; the existing "advancement & transfer outcomes" row goes to Talent retention only. | Customer-supplier (cartographer to confirm; subdomain per the graph's capability `mgmt:capability/role-and-pay-frameworks`, to be confirmed) |
| tech-059 | Technical, Advancement & transfer pathways | Management, Talent acquisition | A request for a role missing from the published framework (goes to Talent acquisition; the Management Team decides). May share the row above. | As above |
| tech-060 | Product Team, Membership & hiring | Technical, Mentoring & skill growth | The team's request for a mentor (role and responsibilities, what mentoring is asked for, availability, the member's agreement; no TMLU content, no assessment). Already named as an open row in the mentor-matching contract; no row exists. | Customer-supplier (service on request) |

## Domain map

| Item | Team | Open question closed, or text that now states an old position |
|---|---|---|
| tech-059 | Technical | Close the open question on what follows when criteria do not match the published framework (TD 2): Option B. |
| tech-060 | Technical | Close the open question on what a match for a member a Product Team hired directly is made from (TD 10): Option A. |
| tech-061 | Technical | Close the open questions on the member's agreement to join an experiment and the route for paid training (TD 8); the limit stays open (`tech-091`, P). |
| tech-062 | Technical | Close the TD 11 question on sharing about a named graduate by stating that the recorded rule stands and the law is evidence (E). |
| tech-063 | Technical | Close the TD 1 question on the report that informs the Management Team of agreed criteria (Option B). |
| tech-064 | Technical | Close the TD 3 question on what a ready member left unselected for long is; the period stays open (`tech-089`, P). |
| tech-082, tech-083 | Technical | Text on the declined-placement limit and decline-record retention stays open (P); not answered here. |

## Other domains' files

| Item | Agent | File | What it needs |
|---|---|---|---|
| tech-020 | `tech-team-management` | `technical/knowledge-catalog/specifications/responsibility-allocation.feature` (line 63), `tmlu-negotiation.feature` (line 65), `commitment-matching.feature` (line 54) | Reword "the Management Team has proposed a person's placement in the Technical Team" to "the role holder has decided the person's placement" (conflicts OUTCOME row 7). These are Team Management files, so not edited here; the register notes the owner's agreement to reword is not recorded. |
| tech-021 | `tech-team-management` | contracts `commitment-matching.md`, `responsibility-allocation.md`, `tmlu-negotiation.md` | Remove the sentence naming `tech.undecided.placement-or-own-selection` so the code can be retired. |
| tech-021 | `mgmt-human-resources` | `management/knowledge-catalog/contracts/technical-team-placement.md` and the Management competency questions | Same removal. |
| tech-059 | `mgmt-human-resources` | role and pay framework entries (`mgmt:capability/role-and-pay-frameworks`) | Needs agreement that a request for a missing role goes to Talent acquisition and the Management Team decides (the Board's condition); the Management entry should state it. |
| tech-063 | `mgmt-human-resources` | `management/knowledge-catalog/capabilities/advancement-outcome-intake.md` and the journey `mgmt:journey/pay-change-after-advancement` | Intake receives the agreed-criteria report too (Board's condition: also sent to Talent acquisition's frameworks); remove readiness review from stage 1. |
| tech-060 | `pt-management` | Product Team entry for the request for a mentor (`pt:capability/...`, if any) | The request carries the content listed in tech-060; needs agreement from `pt-management`. |
| tech-061 | `bss-procurement-advisory` | procurement advice entries | Needs agreement that for paid training within the line, advice is not a gate. |
| tech-061 | `tech-team-management` | `technical/knowledge-catalog/capabilities/budget-tracking.md` | Confirm that the check against the agreed line needs no further approval; the edge `external-training-and-certification` requires `budget-tracking` is still proposed. |
| bss-038 | `bss-people-enablement`, `mgmt-human-resources` | stage 1 of `mgmt:journey/hiring-procedure-maintenance`; `bss:capability/people-practice-materials-feedback` | The replacement `uses` edge (their side). |
| bss-061 | `bss-data-management-security` | privacy referral entries | Name the holder of each restricted store under the retention schedule (the Board's condition); the Technical entries do not name one. |

## Open points

| Item | Why it could not be carried through |
|---|---|
| tech-062 | Option A states no rule; nothing to change. Which law applies to sharing about a named graduate is evidence (E), not answered. |
| tech-089, tech-091 | The period after which a finding lapses, and the limit for paid training, are policy content (P) and are not set; the files say so. |
| tech-082, tech-083 | The declined-placement waiting period and the retention of decline records are P rows; not answered. |
| tech-020 | The three specifications are Team Management's; the owner's agreement to the rewording is not recorded. Left to `tech-team-management`. |
| tech-063 | No typed edge was proposed between `advancement-criteria-definition` and `advancement-and-transfer-reporting`: the final answer names none. The report's second destination (Talent acquisition's frameworks) has no event, no cross-domain contract and no context-map row yet. |
| bss-038 | Whether the member feedback is held in the same record as findings, who may read it and for how long, are not stated; no role exists for a Technical Team member giving feedback. The stage 2 role list was not changed. |
| bss-061 | No named holder of each restricted store is given by the answer; the condition is stated in the entries as unmet. |
| mgmt-062 | The exact field for a stage note is not known in the graph schema; the notes say to use the journey `description` if stages have none. |
