---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply/tech-team-management
status: draft
owner: Management Team (Governance)
---

# Leftovers L1 and L2: tech-team-management

Source line added to each new entry: `ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L1)` and `(L2)`. I could not run the checks (no shell).

## Changed

| Point | File | What changed |
|---|---|---|
| L1, L2 | `ontologies/technical/knowledge-catalog/capabilities/placed-person-admission.md` | New capability entry (draft): records the team's admission or decline of a placed person; decline record content (team-level reason, whether another ask would be considered, what would have to change, date; no count, no profile); decline starts no onboarding or development plan; further ask is a new admission consensus; no limit set |
| L1, L2 | `ontologies/technical/knowledge-catalog/specifications/placed-person-admission.feature` | New specification, 7 scenarios |
| L1, L2 | `ontologies/technical/knowledge-catalog/contracts/placed-person-admission.md` | New capability contract (inputs, outputs, 4 preconditions, 7 guarantees, 3 new error codes, 3 typed edges) |
| L1, L2 | `ontologies/technical/tools/operations/placed-person-admission.yaml` | New tool design: record-admission, record-decline (open), read-admission-status; mode human-only, no AI agent may call |

No separate policy was written: L2 puts the rule in the decline record and in Talent acquisition's precondition, and sets no Technical limit. A policy would be needed only when the team sets a limit or waiting period.

## Graph changes needed

Technical graph, `ontologies/technical/knowledge-graph/graph.yaml`. Node format as the team's other capabilities.

| Point | Team graph | Change |
|---|---|---|
| L1 | technical | Add node: `id: tech:capability/placed-person-admission`, `type: Capability`, `label: "Placed person admission"`, `description: "Records the Technical Team's admission of a person placed with it by Talent acquisition, or its decline with a team-level reason and no comparison of people, and gives a decline to Technical team placement."`, `props: {status: candidate, basis: proposal, mode: human-only, mode_secondary: [ai-assisted], provider: in-house, mode_reason: "Admission is a consensus decision the members must reach themselves; AI can help keep the record and prepare the hand-over but cannot consent or record an outcome on a member's behalf."}`, `sources: ["tech:catalog/capability/placed-person-admission", "tech:catalog/contract/placed-person-admission"]` |
| L1 | technical | Add edge `tech:capability/placed-person-admission` `part_of` `tech:subdomain/membership-hiring` |
| L1 | technical | Add edge `tech:capability/placed-person-admission` `owned_by` `tech:role/membership-coordinator` |
| L1 | technical | Add edges `tech:role/consensus-facilitator` `relates_to` `tech:capability/placed-person-admission` (props role: "Support for the team's consensus on an admission") and `tech:role/talent-pathway-steward` `relates_to` `tech:capability/placed-person-admission` (props role: "Check of mentor capacity and staffing fit before the admission") |
| L1 | technical | Add edge `tech:capability/placed-person-admission` `relates_to` `mgmt:subdomain/talent-acquisition` (props role: "destination of a decline; source of the placement") |
| L1 | technical | Add edge `tech:capability/placed-person-admission` `requires` `tech:capability/consensus-decision-making` |
| L1 | technical | Add edge `tech:capability/placed-person-admission` `precedes` `tech:capability/graduate-intake` |
| L1 | technical | Add edge `tech:capability/placed-person-admission` `triggers` `mgmt:capability/technical-team-placement` (a decline returns an uncompleted placement; Human Resources adds its own edge from the placement capability, per its round 2) |
| L1 | technical | Add edge `tech:journey/graduate-and-developing-employee-placement` `uses` `tech:capability/placed-person-admission` with `stage: 3` (keep the existing `uses` of `tech:capability/consensus-decision-making` at stage 3) |

## Error codes needed

| Point | Team | Code | Meaning |
|---|---|---|---|
| L1 | technical | `tech.not-ready.placement-not-received` | An admission or a decline is to be recorded, or read, for a person Talent acquisition has not placed with the Technical Team; nothing is recorded. Next: wait for the placement. Contract `tech:catalog/contract/placed-person-admission`, preconditions 1. |
| L1 | technical | `tech.not-ready.admission-consensus-not-reached` | An admission or a decline is to be recorded and the team has not decided by consensus; nothing is recorded and nobody is handed on. Next: reach the decision through Consensus decision-making. Precondition 2. |
| L2 | technical | `tech.not-ready.decline-reason-not-team-level` | A decline is to be recorded without a team-level reason, or with a comparison of people; the decline is not recorded. Next: state a team-level reason that compares no people. Precondition 3. |

## Context-map links implied

| Point | From | To | Message or service | Pattern |
|---|---|---|---|---|
| L1 | Technical Team, Membership & hiring | Management Team, Talent acquisition | Already present (Technical context map line 224): reword the row's message to name the capability, "A declined placement (recorded by Placed person admission), returned to Talent acquisition as an uncompleted placement with a team-level reason, whether another ask would be considered and what would have to change, and no comparison of people". No new link. | Out to the team |

## Domain map

| Point | Team | Open question closed, or text that now states an old position |
|---|---|---|
| L1 | technical | Membership & hiring: add `Placed person admission` to the capability list. Technical decisions text "Still open: how a declined placement returns" (Conflict 7 row of `decisions-steward-survey.md`, line 158) is closed by L1 and L2; do not edit the existing decision rows, state the closure in a line citing OUTCOME.md (L1, L2) |
| L2 | technical | The Technical Team's policy content, "any limit or waiting period before a further ask" and "how long decline records are kept (Records management & retention)": record as open questions, not decided |

## Other domains' files

| Point | Agent | File | What it needs |
|---|---|---|---|
| L1, L2 | mgmt-human-resources | `ontologies/management/knowledge-catalog/capabilities/technical-team-placement.md`, its contract and specification | Name `tech:capability/placed-person-admission` as the source of the decline; add the precondition that Talent acquisition does not put the same person to the same team again unless the ask states what has changed against the team's record (the role holder may place elsewhere or leave the person); my specification scenario "A further ask for a declined person is a new admission" matches the existing "A further placement into the same team is a new admission" |
| L1 | tech-talent-development | `ontologies/technical/knowledge-catalog/capabilities/graduate-intake.md` and `new-hire-onboarding.md` (their contracts) | State that they follow `tech:capability/placed-person-admission`'s admission only; a decline starts no onboarding or development plan (already in their specifications, "A declined placement starts nothing in graduate intake"; "A declined person starts no onboarding and no development plan"); `placed-person-admission` already says so |
| L2 | mgmt-human-resources, bss (Records management & retention), Data Management & Security | none yet | How long decline records are kept stays open; they decide it |

## Open points

| Point | Why it could not be carried through |
|---|---|
| L1 | The Technical `tools/operations` file has no `tech:permission/placed-person-admission/*` entries: the generator assembles `permissions.yaml` and `access-capabilities.yaml` from it (run `python3 scripts/generate_tools.py`). No realization was proposed by Component sourcing; I put `build` as the team register, pending `tech-architecture-standards`. |
| L1 | No cross-domain contract was written for the decline's crossing to Talent acquisition (the context-map row exists); Human Resources's contract may carry it. |
| L2 | Retention of decline records, and any limit or waiting period, stay open by decision. |
