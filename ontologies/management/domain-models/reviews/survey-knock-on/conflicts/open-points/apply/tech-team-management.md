---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/apply/tech-team-management
status: draft
owner: tech-team-management
---

# Open points applied: tech-team-management (point P1)

## Changed

| Point | File | What changed |
|---|---|---|
| P1 | `ontologies/technical/knowledge-catalog/capabilities/member-selection.md` | Open question 5: "how a declined placement returns" closed by stating the decision (returns to `mgmt:capability/technical-team-placement`, Talent acquisition, as an uncompleted placement; role holder decides again; employment unchanged, Employment & separation holds the record only; team-level reason, no comparison; no applicant record, no Technical journey; further placement is a new admission consensus). The separate open part (which capability records the admission) is left open. Source line added to `sources`. |

## Graph changes needed

| Point | Team graph | Change |
|---|---|---|
| P1 | technical | None required. Optional, for the steward: a stage note on `tech:journey/graduate-and-developing-employee-placement` (stage "Admission to membership") recording the decline path "returns to `mgmt:capability/technical-team-placement`; no Technical journey on a decline". |

## Error codes needed

None.

## Context-map links implied

| Point | From | To | Message or service | Pattern |
|---|---|---|---|---|
| P1 | Technical, Membership & hiring | Management, Talent acquisition (`mgmt:capability/technical-team-placement`) | Declined placement returned, with the team's team-level reason (no comparison of people) | Customer/supplier; Technical context map has no such row now (checked: only "new hires placed" from Onboarding & capability assessment). Management's map needs the matching row. Both teams' maps. |

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
|---|---|---|
| P1 | Technical | `domain-models/domain-map.md` line 138, Decisions from review row "Is placement in the team part of hiring...": ends "how a declined placement returns is open". Decisions from review rows must not be changed; the decision is in `decisions-steward-survey.md` "Open points from the conflicts", row 1. Nothing edited. |

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| P1 | tech-talent-development | `ontologies/technical/knowledge-catalog/capabilities/graduate-intake.md` (lines 79, 124), `new-hire-onboarding.md` (line 58), contracts `graduate-intake.md` (line 110) | Close "how a declined placement returns" with the decision; state that no applicant record is created and the person is not put on a Technical journey on a decline. |

## Open points

| Point | Why it could not be carried through |
|---|---|
| P1 | Which Membership & hiring capability records the admission (and the decline) is not decided; no new capability proposed. |
| P1 | Whether and when a further placement may be asked is left to the Technical Team's consensus; no count or time limit set. |
