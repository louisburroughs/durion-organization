---
id: mgmt:domain-model/review/open-register-2/apply/mgmt-human-resources
status: draft
owner: Management Team (Human Resources)
---

# Apply notes: `mgmt-human-resources` (second open register)

Items carried: mgmt2-007, mgmt2-011 (with "Founders are not hired"), mgmt2-013, mgmt2-014, mgmt2-015, mgmt2-022, mgmt2-033, tech2-059, pt2-025 (items in `FINAL-SET.md` that name this agent first or change a Human Resources file), and the W row mgmt2-028 (`register-management.md`). mgmt2-027 is not carried: this agent stood aside and no Human Resources file changes. Only files of capabilities `part_of` a Human Resources subdomain were edited; each changed entry, specification and contract cites `open-register-2/FINAL-SET.md (<item id>)`. No file edited says "Governance team".

## Changed

| Item | File | Change |
| --- | --- | --- |
| mgmt2-011 | `ontologies/management/knowledge-catalog/capabilities/new-hire-intake.md` | Exceptions: "The board handles hires for the CEO and CTO founder roles" replaced by: a founder is not hired; when a founder leaves the board appoints a successor CEO or CTO (in Governance), the Management Team's hiring journey assists and gives the board its view, the board makes the appointment; which steps assist, where the hand-over to the board sits and how a successor reaches intake are points to confirm. Source line added. |
| mgmt2-011 | `ontologies/management/knowledge-catalog/contracts/new-hire-intake.md` | Guarantee 10 reworded to the same effect (scenario name updated); source line added. |
| mgmt2-011 | `ontologies/management/knowledge-catalog/specifications/new-hire-intake.feature` | Scenario "A hire for a CEO or CTO founder role is not taken in through a team's hiring" replaced by "A founder is not hired; the board appoints a successor CEO or CTO" and "Any other C-suite role is filled through the Management Team's own hiring" (+1 scenario); comment naming the points to confirm; source added. |
| mgmt2-011 | `ontologies/management/tools/operations/new-hire-intake.yaml` | `record-selected-hire` `when_not_to_use`: founder-role hire wording replaced; whether and how an appointed successor is recorded here is a point to confirm. |
| mgmt2-013 | `ontologies/management/knowledge-catalog/contracts/complaint-intake.md` and entry | No change: guarantee 11 and precondition 2 already say a complaint about the whole Management Team, or about someone working in Governance (a disputed personal stake included), is received in complaint intake, and a C-level subject goes to the board. The `hands_to` text is `mgmt-team-management`'s journey. |
| mgmt2-014, mgmt2-015 | `ontologies/management/knowledge-catalog/capabilities/offboarding.md` | Used by: termination stage 6 named "Offboarding: removal of access, then recovery of devices", with the hold re-check; both separation journeys hand to `mgmt:journey/workplace-leaver-recovery`, which alone holds the hold-check stage (stage 5). Sources added. |
| mgmt2-033 | `ontologies/management/knowledge-catalog/capabilities/corrective-outcome-decisions.md` | Exceptions: findings of the outside fraud investigation (anyone in Accounting & financial reporting, mgmt2-032) reach Employment & separation from Compliance (row of mgmt2-022) and are acted on here without re-investigating; HR does not instruct or join the investigator; the investigator decides no employment. Open question 10 closed for the outside-investigation branch. Source added. |
| mgmt2-033 | `ontologies/management/knowledge-catalog/contracts/corrective-outcome-decisions.md` | New input row (findings from Compliance); precondition 1 widened to that input; new guarantee 8. Source added. |
| mgmt2-033 | `ontologies/management/knowledge-catalog/specifications/corrective-outcome-decisions.feature` | New scenario "Findings of an outside fraud investigation are acted on without re-investigating"; source added. |
| mgmt2-033 | `ontologies/management/tools/operations/corrective-outcome-decisions.yaml` | `record-corrective-outcome`: new conditional input from `mgmt:subdomain/compliance`; "The investigation findings" made conditional; guarantee 8 added. |
| mgmt2-033 | `ontologies/management/knowledge-catalog/capabilities/complaint-investigation.md` | Open question 9 closed for the outside investigation (stays apart; no second investigation). Source added. |
| pt2-025 | `ontologies/management/knowledge-catalog/capabilities/role-and-pay-frameworks.md` | Exceptions: the frameworks set roles and base pay only and hold no bonus rules; not used at stage 1 of `pt:journey/bonus-structure-and-payout`, no `precedes` to `pt:capability/bonus-structure-design`. "A Product Team's reading of the corporate bonus and pay rules" removed from Used by. Source added. |
| pt2-025 | `ontologies/management/knowledge-catalog/contracts/role-and-pay-frameworks.md` | New guarantee 11 (no bonus rules); source added. |
| pt2-025 | `ontologies/management/knowledge-catalog/specifications/role-and-pay-frameworks.feature` | New scenario "The frameworks hold no bonus rules"; source added. |
| mgmt2-007 | `ontologies/management/knowledge-catalog/capabilities/role-and-pay-frameworks.md` | Where it sits: the costing at stage 2 of `mgmt:journey/yearly-pay-rate-adjustment` uses `bss:capability/budget-planning-advice`; the stage's gap stays. Source added. |
| mgmt2-028 | `ontologies/management/tools/operations/hr-payroll-system-configuration.yaml` | Checked: test-before-effect is carried (precondition 4, `record-configuration-change-test`, `approve-rate-load` errors); stage 4 of `mgmt:journey/hr-payroll-system-change` already uses this capability with no gap. The stale open-question sentence "The gap ... should name this capability" replaced by that statement. |
| tech2-059 | none | No change: no stage-note field; `mgmt:journey/technical-team-placement` keeps its stage 2 `gap` (FINAL-SET mgmt-062). |

## Graph changes needed

All in `ontologies/management/knowledge-graph/graph.yaml`.

| Item | Change |
| --- | --- |
| mgmt2-007 | Add edge `mgmt:journey/yearly-pay-rate-adjustment` `uses` `bss:capability/budget-planning-advice`, `props.stage: 2`, `props.basis: "ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-007)"`. Stage 2's `gap` ("How the adjustment reaches each team's budget and P&L is not decided.") stays. |
| mgmt2-014 | `mgmt:journey/termination`, stage 6: `name` "Offboarding" becomes "Offboarding: removal of access, then recovery of devices"; roles unchanged; add `gap: "The hold is re-checked when the disposal takes effect (open register mgmt-032)."` |
| mgmt2-015 | `mgmt:journey/termination` `props.hands_to`: replace "offboarding stages as in voluntary-separation (this domain)" with "mgmt:journey/workplace-leaver-recovery: Recovering technology from a leaver: access, preservation, the hold check and disposal (mgmt-shared-operations)"; keep "Disputes & claims if the person brings a claim (mgmt-risk-compliance)". |
| mgmt2-015 | `mgmt:journey/voluntary-separation`: add `props.hands_to: ["mgmt:journey/workplace-leaver-recovery: Recovering technology from a leaver: access, preservation, the hold check and disposal (mgmt-shared-operations)"]`. No hold-check stage is added to either Human Resources journey. |
| pt2-025 | Remove edge `mgmt:capability/role-and-pay-frameworks` `precedes` `pt:capability/bonus-structure-design` (basis "pt:journey/bonus-structure-and-payout stages 1 and 2"). The stage 1 `uses` edge of `pt:journey/bonus-structure-and-payout` and the stage rename are in the Product Team graph (`pt-finance`). |

## Error codes needed

None.

## Context-map links implied

| Item | Row |
| --- | --- |
| mgmt2-022 | Management context map (table and `.dot`), Compliance -> Employment & separation: "findings of an outside fraud investigation that concern an employee, for any conduct outcome (controller-implicated branch of suspected-financial-fraud)", note "Decided 9 December 2026 (open register mgmt-065)". Also the cartographer's own item; apply once. Now read by `corrective-outcome-decisions` (input row, guarantee 8). |

## Domain map

None.

## Other domains' files

| Item | File | Row |
| --- | --- | --- |
| mgmt2-011 | Team Management files: `team-hiring-within-procedures` (entry, contract preconditions 1 and guarantee 5, open question 6, specification scenario "A founder role's selected person is handed over on the board's selection", tool design), `membership-needs-assessment`, `vacancy-definition`, `consensus-decision-making`, `member-selection` and `responsibility-allocation` (line 100, "recorded deviation (mgmt-026)") | Still say the board states the need, defines the vacancy, selects or hires for the founder roles; `mgmt-team-management` carries Board answer 1 in its own files. |
| mgmt2-015 | `mgmt:journey/workplace-leaver-recovery` (Shared Operations) | `hands_from` reads "Human Resources: separation of a team member"; it could name `mgmt:journey/voluntary-separation` and `mgmt:journey/termination`. Not required by the item; for `mgmt-shared-operations` to decide. |
| mgmt2-033 | `mgmt:catalog/contract/controller-fraud-outside-investigation` (Risk & Compliance) | Its output of findings to Employment & separation should match the input row added to `corrective-outcome-decisions` (only findings that concern an employee). `mgmt-risk-compliance`. |

## Open points

| Item | Point |
| --- | --- |
| mgmt2-011 | Point to confirm: which steps of `mgmt:journey/mgmt-member-hiring` assist the board's appointment of a successor CEO or CTO (stating the need, defining the vacancy, screening and proposing candidates are only examples in `BOARD-ANSWERS.md` row 1), and where the hand-over to the board sits. Not chosen here. |
| mgmt2-011 | Point to confirm: whether and how an appointed successor reaches `mgmt:capability/new-hire-intake` (offer, eligibility, agreement), and by which row, since no context-map row runs from Governance to Talent acquisition for it. To be checked against the founding documents once they are in the RAG. |
| mgmt2-033 | How findings of the main-branch investigation (`mgmt:capability/financial-fraud-investigation`, Accounting & financial reporting) reach Employment & separation has no context-map row (round 1 knock-on); not decided by this register. |
