---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/mgmt-human-resources
status: draft
owner: Management Team (Governance)
---

# Leftovers apply notes: mgmt-human-resources (L1, L2)

Files changed (all in Management, `part_of` Talent acquisition): `knowledge-catalog/capabilities/technical-team-placement.md`, `knowledge-catalog/specifications/technical-team-placement.feature`, `knowledge-catalog/contracts/technical-team-placement.md`, `tools/operations/technical-team-placement.yaml`. Each now cites `leftovers/OUTCOME.md (L1)` and `(L2)` in its sources.

## Changed

| Point | File | What changed |
|---|---|---|
| L1 | capabilities/technical-team-placement.md | Exceptions name `tech:capability/placed-person-admission` as the source of the decline; decline record is the team-level reason only, no person is marked unfit. Open question 10 states the decision. |
| L2 | capabilities/technical-team-placement.md | Exceptions: new bullet with the repeat-ask rule (no repeat ask to the same team unless it states what changed against the record; role holder may place elsewhere or leave the person; no count; limit or waiting period is Technical Team policy content). Retention of decline records left open (Records management & retention). Removed "the Technical Team decides whether and when one may be asked" (replaced by the rule). |
| L1 | specifications/technical-team-placement.feature | "A declined placement returns..." gains: decline reaches placement from placed person admission; person not marked unfit. |
| L2 | specifications/technical-team-placement.feature | "A further placement ... new admission" no longer says the team decides whether and when; two scenarios added: same person not put to same team again without a stated change; a further ask that states the change goes to a new admission (no count, no limit set). |
| L1 | contracts/technical-team-placement.md | Guarantee 9 names the source capability and the no-profile, not-unfit rule; Related capabilities row (relates to placed person admission). |
| L2 | contracts/technical-team-placement.md | Precondition 3 and guarantee 10 added; error row for `mgmt.not-ready.repeat-ask-without-stated-change`; open question 7 (retention of decline records). |
| L1, L2 | tools/operations/technical-team-placement.yaml | `record-placement-decline`: input `from` now `tech:subdomain/membership-hiring`, second input (the team's record of whether it would consider another ask and what would have to change), new open_note. `propose-placement-options` and `record-placement`: precondition 3, guarantee 10 and the new error. |

## Graph changes needed

| Point | Team graph | Change |
|---|---|---|
| L1 | Management (`ontologies/management/knowledge-graph/graph.yaml`) | Add edge `from: mgmt:capability/technical-team-placement`, `to: tech:capability/placed-person-admission`, `type: relates_to`, `props.role: "Source of a declined placement (the Technical Team's decline with a team-level reason)"`. The new node is added by the Technical Team's steward from `tech-team-management`'s notes; add this edge once it exists. |
| L2 | Management | None. |

## Error codes needed

| Point | Team | Code | Meaning |
|---|---|---|---|
| L2 | Management | `mgmt.not-ready.repeat-ask-without-stated-change` | A further placement of a person the Technical Team declined was asked for into the same team without stating what has changed against the Technical Team's record; the person is not put to the team again. |

## Context-map links implied

None. The link from the Technical Team to Talent acquisition (uncompleted placement, team-level reason; Management context map, Technical Team and Talent acquisition row) already exists; only the source capability's name is added to its message, which is the Technical Team's side (`tech-team-management`) and the cartographer's wording choice. Optional: name `Placed person admission` as the source on both maps' row.

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
|---|---|---|
| L1, L2 | Management | Where the domain map or its open questions say a declined placement's source capability, or a limit on repeated asks, is open: close it by citing `leftovers/OUTCOME.md` (L1, L2). Keep open: how long decline records are kept (Records management & retention); any limit or waiting period (Technical Team policy content). Do not change the Decisions from review rows. |

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| L1 | tech-team-management | Technical catalog entry, specification, contract and tool design for `tech:capability/placed-person-admission` | Gives a decline to `mgmt:capability/technical-team-placement` as the uncompleted placement, with a team-level reason and no comparison. |
| L2 | tech-team-management, tech-talent-development | Same entry and contract | The decline record states whether the team would consider another ask and what would have to change; a declined person is not marked unfit and no development plan or onboarding starts on a decline. |

## Open points

| Point | Why it could not be carried through |
|---|---|
| L1 | Whether the edge from placement to the new capability is `relates_to` or `triggers` was not specified by the decision; `relates_to` proposed. Which stage of `tech:journey/developing-employee-placement` uses the new capability is for `tech-talent-development`. |
| L2 | Retention period of decline records: open (Records management & retention). Limit or waiting period: Technical Team policy content, not set. |
