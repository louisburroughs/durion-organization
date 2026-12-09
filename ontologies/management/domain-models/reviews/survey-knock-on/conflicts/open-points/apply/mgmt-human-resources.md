---
id: mgmt:domain-model/review/survey-knock-on/conflicts/open-points/apply/mgmt-human-resources
status: draft
owner: Management Team (Governance)
---

# Open points applied: Human Resources (`mgmt-human-resources`), point P1

## Changed

| Point | File | What changed |
|---|---|---|
| 1 | `ontologies/management/knowledge-catalog/capabilities/technical-team-placement.md` | Source line added; Exceptions states the return of a declined placement; open question 10 closed (limit on declines and when to ask again stay policy content) |
| 1 | `ontologies/management/knowledge-catalog/specifications/technical-team-placement.feature` | Source line added; scenarios "A declined placement returns for a new decision" and "A further placement into the same team is a new admission" |
| 1 | `ontologies/management/knowledge-catalog/contracts/technical-team-placement.md` | Source line added; old "open" sentence removed from guarantee 7; guarantee 9 added; error row for a hand-over asked after a decline |
| 1 | `ontologies/management/knowledge-catalog/contracts/talent-acquisition-to-onboarding-capability-assessment-placed-people.md` | Source line added; Required section and error table state that a decline returns to Talent acquisition and no hand-over happens |
| 1 | `ontologies/management/tools/operations/technical-team-placement.yaml` | New command `record-placement-decline` (verb record, mode unchanged, ai-assisted so no approval block); record-placement open note updated; open question added |

## Graph changes needed

| Point | Team graph | Change |
|---|---|---|
| 1 | management | Journey `mgmt:journey/technical-team-placement`: add a return path from the admission stage back to the placement decision (stage 1 of the same journey, as the stage sequence allows); no new node or id |
| 1 | management | None to capability ids: `mgmt:capability/technical-team-placement` stays the owner of the return |

## Error codes needed

None. The decline reuses `mgmt.not-ready.placement-not-decided`.

## Context-map links implied

| Point | From | To | Message or service | Pattern |
|---|---|---|---|---|
| 1 | Technical Team (admission) | Management Team, Talent acquisition | A declined placement, with a team-level reason | Outcome back to Talent acquisition; the Technical Team's context-map link is to point at Talent acquisition (not Employment & separation). No new link between teams unless the existing row is one-way: then make it two-way for this message |

## Domain map

| Point | Team | Open question closed, or text that states an old position |
|---|---|---|
| 1 | Management | Placement row (Talent acquisition): add one sentence that a declined placement returns to Talent acquisition as an uncompleted placement; Employment & separation holds the record only. Close any open question on where a decline returns |

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| 1 | `tech-talent-development` | Technical journeys `tech:journey/new-hire-onboarding-and-assessment`, `tech:journey/developing-employee-placement` and the Onboarding & capability assessment entries | State the decline as a team-level record with no comparison, that no Technical journey starts on a decline, and that a further placement is a new admission consensus |
| 1 | `tech-team-management` | Membership & hiring entries on admission by consensus | Admission to the team may be declined; the Technical Team decides whether and when a further placement may be asked |

## Open points

| Point | Why it could not be carried through |
|---|---|
| 1 | A limit on the number of declines, and when the Technical Team may be asked again: policy content, not set by the decision |
| 1 | Which Technical Team subdomain gives the decline is not named; the operation names Onboarding & capability assessment as the existing link does |
| 1 | `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` need regenerating (`generate_tools.py`) for the new operation's permission |
| 1 | The older review note `reviews/technical-team-placement.md` still states the old position; not edited |
