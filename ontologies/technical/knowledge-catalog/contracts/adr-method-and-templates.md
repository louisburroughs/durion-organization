---
id: tech:catalog/contract/adr-method-and-templates
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/adr-method-and-templates
graph_nodes: [tech:capability/adr-method-and-templates]
sources:
  - tech:catalog/capability/adr-method-and-templates
  - tech:catalog/specification/adr-method-and-templates
  - tech:catalog/capability/adr-and-ddr-practice
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/engineering-principles-architecture
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/README.md
  - mgmt:rag/organizational-operating-model
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 16)
---

# ADR method and templates: capability contract

Promises teams a method, with templates and guidance, for recording architecture decisions as ADRs linked to the business decisions they implement, drafted with AI help and adopted by a person holding the Reference architect role before it is offered; and promises that the method records, approves or rejects no team's decision and binds no team beyond an approved standard. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The template need | That an ADR template or its guidance needs adding or changing, and why | Specification practice coach (`tech:role/specification-practice-coach`), from `tech:journey/specification-method-release`, stage 1 (trigger) | no | for a revision |
| The product-ontology guidelines on decision records | Guide 3, "Decision records", and rule 10, which the method must stay consistent with | Published in the organization ontology. *Proposed:* Open: no context-map row names the route | no | always |
| The decision record practice | How DDRs are recorded alongside specifications, for the ADR templates to align with | Specification & contract methods, Knowledge Engineering (`tech:capability/adr-and-ddr-practice`; graph relation "Alignment of the ADR templates with the DDR practice"), over the agreed link between ADR and DDR practice (Knowledge Engineering 10). The link carries identifiers only, in both directions (decided 9 December 2026, tech-057) | no | when aligning with the DDR practice |
| The Reference architect's decision | Whether a drafted method is adopted or set aside | Reference architect (`tech:role/reference-architect`) | no | for a draft to stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The ADR method and templates | How an architecture decision is recorded as an ADR and linked to the business decision it implements, with templates and guidance | *Proposed:* Teams that record architecture decisions; in the graph, Product engineering (Product Team). Open: no context-map row carries it (entry, open question 2) | no |
| A drafted revision | A method, *Proposed:* drafted with AI help, awaiting the Reference architect's decision | Reference architect; held in Architecture decision practice (ADRs) | no |

## Preconditions

1. For a method to be offered: the Reference architect has adopted it (scenario "A drafted method is not offered until the Reference architect adopts it"; graph mode AI-assisted).
2. *Proposed.* For an adoption or a setting aside: a drafted revision exists (scenario "A draft the Reference architect sets aside does not stand").
3. For the method to be read: an adopted method exists (guarantee 1).
4. *Proposed.* For the method to reach a Product Team: a route is agreed. Open (entry, open question 2).
5. For a revision that touches the DDR practice: it is aligned over the agreed link with DDR practice in Specification & contract methods (Knowledge Engineering 10).

## Guarantees

1. An adopted method asks that each architecture decision be kept as an ADR linked to the business decision it implements (scenario "An adopted method links each architecture decision to the business decision it implements"; Technical domain map; guide 3, *Established*).
2. A drafted revision is not offered until the Reference architect adopts it; *Proposed:* a draft set aside does not stand; the method adopted before stands meanwhile (scenarios 2 and 3).
3. *Proposed.* An AI agent only helps draft: no revision is adopted, set aside or offered without a person holding the Reference architect role (graph mode AI-assisted and mode reason; entry, How it is done).
4. The Technical Team records, approves or rejects none of a team's architecture decisions, and nothing the method adds binds a team unless a standard approved in Standards says so (scenario "The method records and approves no team's architecture decisions"; Technical domain map, scope decision "Architecture & platform services" and Decisions from review "Who approves technical standards?"; context map design principle 2).
5. The method holds no personal data (entry, Personal data).
6. ADR practice is this capability's, in Architecture decision practice (ADRs); DDR practice sits in Specification & contract methods, and the two are kept aligned over an agreed link ("ADR practice sits here and DDR practice in Specification & contract methods"; Technical steward-survey decisions, Knowledge Engineering 10).
7. For a Product Team's architecture decision, the method links the ADR to the team's consensus record as its business decision, where the choice needed the team's consensus (one that changes cost, vendors or the whole product, hosting and providers included); a choice made inside the product by its engineers needs no consensus record ("A team's architecture decision links to its consensus record"; Product Team steward-survey decisions, Product Development 16).
8. The ADR template has a non-goals section, as domain decision records do (Technical domain map, Decisions from review, "What do the engineering principles leave for The Board? (15 December 2026)", point 7).

Not promised, because nothing recorded supports it: that teams receive it by an agreed route (open question 2) or are told when it changes (open question 3).

## Error behaviour

Codes not yet in `errors.md` are new and reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A drafted method is to be offered or read as the method and the Reference architect has not adopted it | `tech.not-ready.adr-method-not-adopted` | Nothing is offered; the method adopted before stands (guarantee 2) | Puts the draft to the Reference architect |
| *Proposed.* The Reference architect sets a drafted method aside | `tech.declined.adr-method-draft-not-accepted` | The draft does not stand (guarantee 2) | Changes the draft and proposes it again |
| *Proposed.* A draft is to be adopted or set aside and none exists | `tech.not-found.adr-method-draft-not-found` | Nothing changes | Has the method drafted first |
| *Proposed.* The method is asked for and none has been adopted | `tech.not-found.adr-method-not-found` | No draft is given in its place | Works from the product-ontology guidelines (guide 3) |
| The method is asked to record, approve or reject a team's architecture decision, or to bind a team on its own authority | `tech.declined.outside-adr-method-and-templates` | Nothing of it is done (guarantee 4) | The team records and decides its own; Technical standards and Standards for anything binding |
| *Proposed.* The method is to be passed to a Product Team and no route is agreed | `tech.undecided.adr-method-route-to-teams-not-agreed` | Nothing crosses on an assumed row; the method can still be read where it is held | Stops and raises the open question (entry, open question 2) |
| *Proposed.* Teams are to be told that the method changed | `tech.undecided.adr-method-change-notice-not-defined` | No notice is sent on an assumption | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantee 4, by analogy (the policy is written for Knowledge Engineering; entry, open question 5).
- Technical domain map, Decisions from review, "Who approves technical standards?" (only approved standards bind): guarantee 4.
- Context-map design rules ("never routine approval gates"): guarantee 4.
- [`tech:catalog/policy/engineering-principles-architecture`](../policies/engineering-principles-architecture.md), EP-ARC-17 (accepted, The Board, 15 December 2026). Which guarantee it backs is open.

## Related capabilities

Edges to other capabilities of `tech:journey/specification-method-release` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| *Proposed.* `tech:capability/adr-method-and-templates` | parallel_with | `tech:capability/adr-and-ddr-practice` | Both at stage 3, "Alignment of DDR practice with ADR practice", with no order given. ADR practice sits here and DDR practice there, with an agreed link (Knowledge Engineering 10); the graph change reported by Knowledge Engineering adds a `relates_to` between them |

## Links

- Capability entry: [`../capabilities/adr-method-and-templates.md`](../capabilities/adr-method-and-templates.md)
- Specification: [`../specifications/adr-method-and-templates.feature`](../specifications/adr-method-and-templates.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Architecture & Standards (Architecture decision practice (ADRs)), scope decision "Architecture & platform services", Decisions from review "Who approves technical standards?"; guidelines rule 10 (*Established*).
- Cross-domain contracts it relies on: none. No context-map row carries the ADR method to a Product Team or to Specification & contract methods.

## Open questions

1. Settled: ADR practice sits here, DDR practice in Specification & contract methods, with an agreed link (Knowledge Engineering 10; guarantee 6). The link carries identifiers only, in both directions (tech-057). The undecided error row for the overlap was removed.
2. How the method reaches Product Teams (entry, open question 2): precondition 4 and the first output are open.
3. How teams learn that the method changed (entry, open question 3).
4. Which Product Team capability records ADRs (entry, open question 4). What a team's ADR links to is settled (Product Development 16; guarantee 7).
5. No catalog rule states for Architecture & Standards what the accountability policy states for Knowledge Engineering; guarantee 4 applies that policy by analogy (entry, open question 5).
