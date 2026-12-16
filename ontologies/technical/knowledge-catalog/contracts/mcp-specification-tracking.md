---
id: tech:catalog/contract/mcp-specification-tracking
status: accepted
steward: tech:role/mcp-generator-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/mcp-specification-tracking
graph_nodes: [tech:capability/mcp-specification-tracking]
sources:
  - tech:catalog/capability/mcp-specification-tracking
  - tech:catalog/specification/mcp-specification-tracking
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 13)
---

# MCP specification tracking: capability contract

Promises the Technical Team that a published change to the MCP specification is recorded in Durion's own terms with its effect on the generators assessed, and that no generator update goes to release without the MCP generator maintainer's approval; and promises every Product Team that tracking regenerates no product's tool catalog and asks nothing of the team. It states no law. The grouping of inputs and outputs, and the names "specification change record", "effect assessment" and "generator update", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The published specification change | That the MCP specification body has published a new or changed version, and what changed | External party: Specification bodies OpenAPI · MCP · OKF (Technical context map, section 3, "MCP specification", into the Technical Team), through the anti-corruption layer. *Proposed:* Open: through what it is received (entry, open question 4) | no | always |
| The current generators | Which generators exist and which version of the specification each supports | MCP tool generation (same subdomain; MCP tool catalog generation) | no | to assess the effect |
| *Proposed.* The effect on agent frameworks and model integration | How the change bears on agent frameworks and model integration | Agent tooling engineer (`tech:role/agent-tooling-engineer`), contributing role in the graph. Open: how it reaches this capability (entry, open question 5) | no | when the change touches them |
| *Proposed.* The limits of unattended watching | Which sources, versions and parts of the specification are watched with no person present | Open: not recorded (entry, open question 1) | no | Open |
| The approval or decline of a generator update | That the MCP generator maintainer approves or declines a proposed update | MCP generator maintainer (`tech:role/mcp-generator-maintainer`) | no | before an update goes to release |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The specification change record | The published change, in Durion's own terms | MCP generator maintainer; held in MCP tool generation | no |
| The effect assessment | Which generators the change affects, and how | MCP generator maintainer | no |
| The proposed generator update | What the generators need to change to support the specification change | MCP generator maintainer, for approval | no |
| The approved generator update | A generator update the MCP generator maintainer has approved for release | MCP tool catalog generation (same subdomain; `tech:journey/mcp-specification-change-uptake`, stage 3). *Proposed:* Open: where tracking stops and generation begins (entry, open question 2) | no |

## Preconditions

1. The MCP specification body has published a new or changed version of the specification (specification, first scenario, Given; `tech:journey/mcp-specification-change-uptake`, trigger).
2. For a generator update to be proposed: the change is recorded and its effect assessed (second scenario, Given).
3. For a generator update to go to release: the MCP generator maintainer has approved it (second scenario; graph mode reason).

## Guarantees

1. A published change to the MCP specification is recorded in Durion's own terms, and the MCP generator maintainer is given an assessment of its effect on the generators ("A published change to the MCP specification is recorded in Durion's own terms and its effect on the generators assessed"; Technical context map, section 3).
2. No generator update goes to release without the MCP generator maintainer's approval ("A generator update waits for the MCP generator maintainer's approval before release").
3. *Proposed.* The specification may be watched, a change recorded and an update proposed with no person present, and no generator is changed until the update is approved ("Watching the specification needs no person and changes no generator by itself"; rests on the candidate mode and its secondary mode).
4. Tracking regenerates no Product Team's tool catalog and asks nothing of a team; regenerating its own catalog is left to the Product Team ("Tracking regenerates no product's tool catalog and asks nothing of a team"; Technical domain map, scope decision "Production operations"; context-map design rules).
5. Tracking runs and tracks no change every team must make by a fixed date (entry, Exceptions; Technical domain map, Decisions from review; no scenario of its own).
6. *Proposed.* Nothing is recorded on a guess: when the specification cannot be read, no change is recorded (entry, open question 4; no scenario of its own).
7. A change to the MCP specification does not start the scouting journey: it is taken up in `tech:journey/mcp-specification-change-uptake`, and nothing is passed from here to scouting or the research agenda ("A specification change is taken up in its own journey, not in scouting"; decisions-steward-survey, Experimentation & Innovation 13).

## Error behaviour

All codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` and `provider-unavailable` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* An assessment, a proposal or an approval is asked for a specification change that has not been recorded | `tech.not-found.mcp-specification-change-not-found` | Nothing changes | Checks which change is meant, or records it first |
| A generator update is proposed before the change's effect on the generators has been assessed | `tech.not-ready.mcp-change-effect-not-assessed` | No update is proposed (precondition 2) | Assesses the effect first |
| A generator update is to be taken forward to release and the MCP generator maintainer has not approved it | `tech.not-ready.generator-update-not-approved` | The update does not go to release (guarantee 2) | Waits for the approval |
| *Proposed.* The MCP generator maintainer declines a proposed generator update | `tech.declined.generator-update-declined` | The update does not go to release; the change record stands. Open: what follows (entry, open question 3) | Stops and raises the open question |
| *Proposed.* Watching or recording is to run with no person present and no limits are set, or the case lies outside them | `tech.undecided.mcp-watch-limits-not-set` | Nothing is recorded unattended | Stops and raises the open question (entry, open question 1); a person may record it |
| *Proposed.* A change is to be passed to a subdomain outside AI & Agent Engineering, by a link no context-map row carries | `tech.undecided.mcp-change-handover-not-agreed` | Nothing crosses on an assumed link; the change record stands | Stops and raises the open question (entry, open question 5) |
| Tracking is asked to release a generator, regenerate a product's tool catalog, tell adopting teams, run or track a mandatory change, track the OpenAPI specification or knowledge formats, or start the scouting journey with a specification change | `tech.declined.outside-mcp-specification-tracking` | None of it is done here (guarantees 4, 5 and 7) | The change is taken up in MCP specification change uptake; MCP tool catalog generation for the release; the Product Team for its catalog; Component adoption support for notice to adopting teams; Shared services management (Management Team) for a mandatory change; API documentation & contract tooling for the OpenAPI specification; the Shared semantic model registry for knowledge formats |
| *Proposed.* The published specification cannot be read | `tech.provider-unavailable.mcp-specification-not-readable` | No change is recorded on a guess (guarantee 6). Open: what follows (entry, open question 4) | Tries again later |

## Rules enforced

- Technical domain map, purpose and scope decision "Production operations"; context-map design rules (Product Teams are customers; never a routine approval gate): guarantee 4. Recorded; no catalog entry.
- Technical domain map, Decisions from review, mandatory cross-team change: guarantee 5. Recorded; no catalog entry.
- "External parties always connect through an anti-corruption layer" (context-map design rules; Technical context map, section 3): guarantee 1 ("in Durion's own terms").
- Guarantees 2 and 3 rest on the graph's candidate mode and its reason; no rule in a catalog states them.

## Related capabilities

This contract was written for `tech:journey/technology-scouting-to-experiment`, stage 1. The capability leaves that stage (decisions-steward-survey, Experimentation & Innovation 13), so the edges first reported for it (`parallel_with` Technology scouting, `parallel_with` Model provider watch, `precedes` Research agenda setting) are withdrawn. Edges within `tech:journey/mcp-specification-change-uptake` are not otherwise reported here; the graph holds the edge MCP specification tracking `triggers` Generator validation for other languages (`tech:capability/generator-validation-for-other-languages`; AI & Agent Engineering 4). Which journey this contract is anchored to is open (entry, open question 6).

## Links

- Capability entry: [`../capabilities/mcp-specification-tracking.md`](../capabilities/mcp-specification-tracking.md)
- Specification: [`../specifications/mcp-specification-tracking.feature`](../specifications/mcp-specification-tracking.feature)
- Rules: none in a catalog; see Rules enforced.
- Decisions: Technical domain map, purpose, scope decision "Production operations", and Decisions from review, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?"
- Cross-domain contracts it relies on: none. The only recorded link outside the domain is with an external party.

## Open questions

1. Decided: a change to the MCP specification does not start `tech:journey/technology-scouting-to-experiment`; the capability leaves its stage 1, and the change is taken up in `tech:journey/mcp-specification-change-uptake` (Experimentation & Innovation 13; entry, Starts when).
2. The limits of unattended watching; the fourth input is open (entry, open question 1).
3. Where tracking stops and generator update begins; the fourth output is open there (entry, open question 2).
4. Decided by the same row: nothing is passed to scouting or the research agenda (guarantee 7; entry, Exceptions).
5. What follows a declined update (entry, open question 3).
6. Through what the specification is received and what follows when it cannot be read (entry, open question 4).
7. Guarantees 5 and 6 have no scenario of their own.
