---
id: mgmt:domain-model/review/survey-knock-on/conflicts-open-points/leftovers/apply
status: draft
owner: Management Team (Governance)
---

# Carrying the leftover decisions into the ontology (brief)

On 9 December 2026 The Board confirmed the five answers in `OUTCOME.md` (L1 to L5). They are decisions, already recorded in each team's `decisions-steward-survey.md` ("What the open points left") and domain map. **You carry decisions through; you do not invent.** The "Notes carried with it" column is part of each decision.

## Each domain agent, for the points it is given

Follow "Each domain agent" of `../../APPLY.md` (steps 1 to 4), with these differences: the decision is the row in `leftovers/OUTCOME.md`; your own answers are in `leftovers/round-1/` and `leftovers/round-2/`; the source line to add is `- ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (<point>)`; your notes file is `leftovers/apply/<your-agent-name>.md`, its first column the point. Where a file says the point is open, close it by stating the decision.

**New capabilities.** L1 adds `tech:capability/placed-person-admission` (owner: `tech-team-management`) and L3 adds `pt:capability/team-risk-reporting` (owner: `pt-management`). The owning agent writes, in its own catalog and tools folders, the capability entry, specification, contract and tool design, following the existing ones in its team as a model (for L3, `bss:capability/team-risk-reporting`). In its notes, under **Graph changes needed**, it gives the node exactly: id, label, description, `props.status: candidate`, `props.mode` (one of deterministic, ai-autonomous, ai-led-human-approved, ai-assisted, human-only), `props.provider: in-house`, the `part_of` subdomain, the `owned_by` role (an existing role id) and every edge the decision implies (`relates_to`, `requires`, `triggers` and journey stage changes, with ids). Copy the format of its team's existing capability nodes.

In a `tools/operations/*.yaml`: a command's verb is one of approve, decline, dispose, hand-over, issue, propose, publish, record, request, withdraw; an `ai-led-human-approved` command has `approval.required: true` and `moment: before_effect`; an `approver_role` is a role id that exists in a graph; every error code used must be defined or listed under **Error codes needed** with its meaning.

## Stage 2

As "Stage 2" of `../../APPLY.md`, reading `leftovers/apply/*.md` and writing `leftovers/apply/stage2-<team>.md` and `leftovers/apply/stage2-context-maps.md`. The stewards add the two new capability nodes and their edges from the owning agents' notes. Do not change the Decisions from review rows already added.
