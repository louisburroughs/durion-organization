---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/apply/tech-talent-development
status: draft
owner: tech-talent-development
---

# Open points, apply notes: `tech-talent-development` (P1)

## Changed

| Point | File | What changed |
|---|---|---|
| P1 | `ontologies/technical/knowledge-catalog/capabilities/graduate-intake.md` | Source line added. Exceptions: the "how a declined placement returns stays open" clause replaced by the decision (returns to `mgmt:capability/technical-team-placement` as an uncompleted placement; no applicant record; no Technical journey; team-level reason, no comparison; a further placement is a new admission consensus). Open question 3: declined-placement part closed. |
| P1 | `ontologies/technical/knowledge-catalog/specifications/graduate-intake.feature` | Two scenarios added: a declined placement starts nothing; a further placement into the same team is a new admission consensus. |
| P1 | `ontologies/technical/knowledge-catalog/contracts/graduate-intake.md` | Source line added. Open question 1 closed on the return route. Error behaviour row for `tech.not-ready.person-not-admitted-by-team`: what the caller does next states the return. |
| P1 | `ontologies/technical/knowledge-catalog/capabilities/new-hire-onboarding.md` | Source line added. The "stays open" clause replaced by the decision, including the developing-employee case (the person is told; their own team's route continues). |

## Graph changes needed

| Point | Team graph | Change |
|---|---|---|
| P1 | `ontologies/technical/knowledge-graph/graph.yaml` | None exact. If `tech:journey/graduate-intake` has an admission stage, its ending on a decline (nothing starts; the placement returns to `mgmt:capability/technical-team-placement`) is a journey property the knowledge-steward may record; no id named here. |

## Error codes needed

None. `tech.not-ready.person-not-admitted-by-team` already covers a person not admitted; the decline is carried by the return route, not a new code.

## Context-map links implied

| Point | From (team, subdomain) | To | Message or service | Pattern |
|---|---|---|---|---|
| P1 | Technical, Membership & hiring (admission) | Management, Talent acquisition | Declined placement returned, with a team-level reason and no comparison | Outcome says the Technical Team's link points to Talent acquisition (not Employment & separation). Check the existing Technical row; tech-team-management owns the admission side. Not added by me. |

## Domain map

| Point | Team | Open question closed, or text that states an old position |
|---|---|---|
| P1 | Technical | Any Talent Development or Membership & hiring text saying a declined placement returns to Employment & separation, or "stays open", is to cite OUTCOME.md point 1 and say Talent acquisition. |

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| P1 | tech-team-management | `ontologies/technical/knowledge-catalog/capabilities/member-selection.md` (line 82 mentions the old position) and the entry that records admission | Replace the open return with the decision; name the capability that records admission and the decline with its team-level reason. |
| P1 | mgmt-human-resources | `mgmt:capability/technical-team-placement` entry, specification and contract | State the uncompleted-placement return, the role holder deciding again, and that Employment & separation holds the record only. |

## Open points

| Point | Why |
|---|---|
| P1 | Which Membership & hiring capability records the admission and the decline is not named; for tech-team-management. I stood aside on where the decline returns, as recorded in OUTCOME.md. |
