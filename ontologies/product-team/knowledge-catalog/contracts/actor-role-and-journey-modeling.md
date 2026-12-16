---
id: pt:catalog/contract/actor-role-and-journey-modeling
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/actor-role-and-journey-modeling
graph_nodes: [pt:capability/actor-role-and-journey-modeling]
sources:
  - pt:catalog/capability/actor-role-and-journey-modeling
  - pt:catalog/specification/actor-role-and-journey-modeling
  - pt:catalog/contract/strategic-domain-modeling
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/04-practitioner-research.md
  - guidelines/product-ontology/08-how-to-build.md
  - guidelines/product-ontology/09-capabilities-and-roles.md
---

# Actor, role and journey modeling: capability contract

Promises the team, Catalog stewardship & change control and Capability and specification writing a description of the product's actors, personas, roles and journeys that the Domain modeler has confirmed against the real domain, with personas, roles and access roles kept apart, journey gaps marked rather than filled, and no personal details; and that confirming it approves no meaning.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The model of the product's domain | The product's business scope, subdomains and bounded contexts, draft or agreed | Domain modeling & context mapping (Strategic domain modeling, Bounded context mapping) | no | always |
| Practitioner evidence of how the work is done | Findings about how practitioners work; never who said what | Practitioner researcher (`pt:role/practitioner-researcher`), Knowledge acquisition & practitioner research | no | when evidence exists |
| *Proposed.* Personas from design work | Kinds of people the product serves, as described in design | Product design & UX. Open: no context-map row runs this way (open question 2) | no | Open |
| *Proposed.* Customer needs and observed journeys | Needs and how customers move through their work, as found in discovery | Customer feedback & discovery. Open: no context-map row runs this way (open question 2) | no | Open |
| The glossary | The product's terms, draft or approved | Domain modeling & context mapping (Glossary drafting; stage 10 before stage 11) | no | when it exists |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted description of actors, roles and journeys | Actors and personas, roles with their home domain, journeys with their stages and the capabilities each uses, and the gaps found | Domain modeler (`pt:role/domain-modeler`) | no |
| The confirmed description of actors, roles and journeys | The description the Domain modeler has confirmed | The team's agreement of the model (Consensus decisions & escalation) and Catalog stewardship & change control (meaning approval) | no |
| Missing capabilities and gaps | Stages with no fitting capability, capabilities in no journey, and the open questions behind each | Contract and tool curator (`pt:role/contract-and-tool-curator`), Contracts & MCP tool catalog (Capability and specification writing) | no |

No input or output is personal data: personas are kinds of people, and practitioner evidence arrives as findings; interviews and observation records stay in Knowledge acquisition & practitioner research.

## Preconditions

1. A model of the product's domain exists, draft or agreed (`pt:capability/strategic-domain-modeling`). Specification, "Confirmed actors, roles and journeys are ready for the team's agreement", first Given.
2. For the description to be confirmed: *Proposed:* the Domain modeler has confirmed that it matches the real domain (graph, mode reason). Same scenario. Open: which role holder confirms (open question 1).

## Guarantees

1. A confirmed description is available for the team's agreement of the model and for meaning approval, and confirming it approves no meaning ("Confirmed actors, roles and journeys are ready for the team's agreement").
2. A draft is never relied on as the description before it is confirmed; a declined draft does not stand ("A drafted description is not relied on until it is confirmed").
3. No persona or role grants access; what a job may do is left to access roles in Contracts & MCP tool catalog ("Personas and roles grant no access").
4. A journey stage with no fitting capability, or an open question, is marked as a gap and never filled to answer the question; the missing capability is passed to Capability and specification writing ("A journey stage with no fitting capability is marked as a gap").
5. A persona describes a kind of person and carries no personal details of anyone interviewed or observed ("A persona describes a kind of person, never a real one").

## Error behaviour

Every code is defined in the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Actors, roles and journeys are asked to be drafted and no model of the product's domain exists | `pt.not-found.domain-model-not-found` | Nothing is drafted (precondition 1) | Has the domain modelled first |
| *Proposed.* A description is asked for and none, draft or confirmed, exists | `pt.not-found.actor-role-journey-description-not-found` | Nothing is returned | Has one drafted |
| A drafted description is to be relied on and the Domain modeler has not confirmed it | `pt.not-ready.actor-role-journey-description-not-confirmed` | Nothing is passed on as confirmed (guarantee 2) | Takes the draft to the Domain modeler |
| The Domain modeler declined the drafted description | `pt.declined.actor-role-journey-description-not-accepted` | The draft does not stand (guarantee 2) | Changes it and puts it again |
| A persona or a role is to be used to grant access | `pt.not-permitted.persona-or-role-grants-no-access` | Nothing is granted (guarantee 3) | Defines or uses an access role in Contracts & MCP tool catalog |
| A stage gap is to be closed by adding a role or capability that would settle an open question | `pt.not-permitted.open-question-settled-by-filling-a-stage` | The gap stays (guarantee 4) | Raises the question with the steward |
| A persona would carry personal details of a real person | `pt.not-permitted.personal-details-in-persona` | The persona is not drafted with them (guarantee 5) | Describes the kind of person only |
| The confirmed description is to be recorded in the catalog or treated as approved meaning | `pt.not-permitted.catalog-record-outside-change-control` | Nothing in the catalog changes (guarantee 1) | Takes it to the team's agreement and meaning approval |

## Rules enforced

No catalog policy or invariant. Recorded statements the contract shows, without adding a rule:

- Guidelines rule 5 (*Established*) and the graph's mode reason: precondition 2, guarantees 1 and 2.
- Guidelines rule 9 (*Established*) and guide 9, Roles: guarantee 3.
- Guide 9, Journeys (*Proposed*, rule 23): guarantee 4.
- Guide 4, Safeguards ("Keep personal details out of the catalog and the graph"): guarantee 5.

## Related capabilities

Only capabilities of `pt:journey/existing-product-ontology-build` are listed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Glossary drafting (`pt:capability/glossary-drafting`) | precedes | Actor, role and journey modeling | Order only: stage 10 before stage 11; the glossary is an input "when it exists" |
| Actor, role and journey modeling | precedes | Capability and specification writing (`pt:capability/capability-and-specification-writing`) | Stage 11 before stage 12; guarantee 4 passes the missing capabilities on. Not `triggers`: no source says the gaps start the writing |

## Links

- Capability entry: [`../capabilities/actor-role-and-journey-modeling.md`](../capabilities/actor-role-and-journey-modeling.md)
- Specification: [`../specifications/actor-role-and-journey-modeling.feature`](../specifications/actor-role-and-journey-modeling.feature)
- Rules: none in the catalog.
- Decisions (domain map "Decisions from review" row, ADR or DDR): none.
- Cross-domain contracts it relies on: none exist. Personas (Product design & UX) and observed journeys (Customer feedback & discovery) cross domains with no context-map row.

## Open questions

1. Which role holder confirms the draft: the Domain modeler (taken here, as accountable role), a holder of the role described, or a practitioner. If another, precondition 2 and the approver in the tool design change.
2. Personas from Product design & UX and observed journeys from Customer feedback & discovery have no context-map row into Domain modeling & context mapping.
3. The Product designer is named at stage 11 and has no edge to the capability.
