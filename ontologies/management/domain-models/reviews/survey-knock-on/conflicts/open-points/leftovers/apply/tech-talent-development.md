---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/tech-talent-development
status: draft
owner: tech-talent-development
---

# Leftovers, apply notes: `tech-talent-development` (L1, L2)

`tech:capability/placed-person-admission` is owned by `tech-team-management`, which writes its entry, specification, contract and tool design. I wrote none of them.

## Changed

| Point | File | What changed |
|---|---|---|
| L1, L2 | `ontologies/technical/knowledge-catalog/capabilities/graduate-intake.md` | Sources L1 and L2 added. Exceptions: admission and decline recorded in `placed-person-admission`; a decline starts nothing and never starts onboarding or a development plan; the L2 rule (limits the asking not the person, team-level reason only, no unfit mark, no count, waiting period is Technical policy content, retention open). Open question 3: the "which capability records admission" part closed; retention of decline records stays open. |
| L1, L2 | `ontologies/technical/knowledge-catalog/specifications/graduate-intake.feature` | Two scenarios added: a decline recorded without profiling or an unfit mark; a further ask must state what has changed. |
| L1, L2 | `ontologies/technical/knowledge-catalog/contracts/graduate-intake.md` | Sources L1 and L2 added. Error behaviour row for `tech.not-ready.person-not-admitted-by-team` names `placed-person-admission` and the team-level reason. |
| L1, L2 | `ontologies/technical/knowledge-catalog/capabilities/new-hire-onboarding.md` | Sources L1 and L2 added. Exception names `placed-person-admission`; a decline starts neither onboarding nor development planning; no unfit mark. Open question 1: the capability named; the graph's admission stage and context-map row stay with the stewards. |
| L1, L2 | `ontologies/technical/knowledge-catalog/specifications/new-hire-onboarding.feature` | One scenario added: a declined person starts no onboarding and no development plan. |
| L2 | `ontologies/technical/knowledge-catalog/capabilities/transfer-candidate-availability.md` | Source L2 added. Exception added: a person the team declined is not marked unfit; their development plan continues where they are. |

No tool design changed: `tools/operations/graduate-intake.yaml` already takes the admission as an input fact and needs no change.

## Graph changes needed

| Point | Team graph | Change |
|---|---|---|
| L1 | `ontologies/technical/knowledge-graph/graph.yaml` | Add edge `tech:capability/placed-person-admission` `relates_to` `tech:capability/graduate-intake` and `relates_to` `tech:capability/new-hire-onboarding` (hand-over after an admission). The node itself and its other edges are in `tech-team-management`'s notes. |
| L1 | `ontologies/technical/knowledge-graph/graph.yaml` | In `tech:journey/graduate-and-developing-employee-placement`, stage 3 "Admission to the team": add `tech:capability/placed-person-admission` alongside `tech:capability/consensus-decision-making` (as `tech-team-management` and I both proposed in round 1). |

## Error codes needed

None. `tech.not-ready.person-not-admitted-by-team` still covers a person not admitted.

## Context-map links implied

None from me. The decline hand-back to Talent acquisition and the new edge from `mgmt:capability/technical-team-placement` belong to `tech-team-management` and `mgmt-human-resources`.

## Domain map

| Point | Team | Open question closed, or text that states an old position |
|---|---|---|
| L1, L2 | Technical | Any Talent Development text saying which capability records the admission or the decline is open: close it with L1. Retention of decline records stays open (Records management & retention). |

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| L1, L2 | tech-team-management | `ontologies/technical/knowledge-catalog/capabilities/placed-person-admission.md` and its specification, contract and tool design | State that a decline never starts onboarding or a development plan, that the person is not marked unfit, and that the decline record is the team-level reason only, not a profile of the person. |
| L2 | mgmt-human-resources | `mgmt:capability/technical-team-placement` contract and specification | Precondition: Talent acquisition does not put the same person to the same team again unless the ask states what has changed against the decline record. |

## Open points

| Point | Why |
|---|---|
| L2 | How long decline records are kept stays open (Records management & retention). Any waiting period is Technical policy content, not set here. |
