---
id: tech:catalog/contract/architecture-demonstration
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/architecture-demonstration
graph_nodes: [tech:capability/architecture-demonstration]
sources:
  - tech:catalog/capability/architecture-demonstration
  - tech:catalog/specification/architecture-demonstration
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/engineering-principles-architecture
  - tech:catalog/contract/adoption-support
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 6)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Architecture demonstration: capability contract

Promises that a working demonstration is built only to an aim the Reference architect has set, only in a tools-development sandbox, and is shown to no team until the Reference architect confirms it honestly demonstrates the value; and promises that a demonstration asks and gives no approval, requires nothing of a team and records no adoption. Written for `tech:journey/innovation-adoption-by-a-team`, stage 1. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The item to demonstrate | The architecture to be shown working; in this journey, the packaged innovation a team asked to see | Packaging & dissemination (Innovation packaging). *Proposed:* Open: no context-map row carries it to this subdomain (entry, open question 3); whether an item that is not an architecture is demonstrated here (entry, open question 1) | no | always |
| The team's request to see it | That a team asks to see the item working | *Proposed:* A Product Team, through Adoption support (Packaging & dissemination). An input fact, not a request to approve. Open: the division with Adoption support (entry, open question 2) | no | in this journey |
| *Proposed.* The demonstration aim | What the demonstration must show | Reference architect (`tech:role/reference-architect`) (graph mode reason) | no | always |
| A ready tools-development sandbox | A non-production environment in which the demonstration can run | Tools-development sandboxes (Sandbox provisioning). *Proposed:* Open: no context-map row carries it to this subdomain (entry, open question 3) | no | always |
| Working builds of shared components | Builds of the shared components the demonstration uses | Component maintainer (`tech:role/component-maintainer`), Reusable frameworks & components (same domain, shared kernel) | no | when the demonstration uses shared components |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A built demonstration | That a demonstration has been built to the aim and awaits the Reference architect's confirmation | Reference architect | no |
| The confirmed demonstration | That the demonstration honestly shows the value it was set to show, and where in a tools-development sandbox it can be seen | *Proposed:* Packaging & dissemination (Adoption support), to show to the asking team. Open: no row carries it (entry, open question 3) | no |
| The declined demonstration | That the Reference architect found a demonstration does not honestly show the value; it is shown to no team | Reference architect; *Proposed:* recorded in Reference architectures & patterns | no |

## Preconditions

1. There is an architecture to demonstrate; in this journey, a packaged innovation a team has asked to see (journey trigger and stage 1; first scenario). An item that is not an architecture is demonstrated by Adoption support (Experimentation & Innovation 6; guarantee 6).
2. *Proposed.* The Reference architect has set the demonstration aim ("Nothing is built before the demonstration aim is set"; graph mode reason).
3. A tools-development sandbox is ready for the demonstration (first scenario; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1; `tech:journey/reference-architecture-lifecycle`, stage 2).
4. For a demonstration to be shown or read as confirmed: the Reference architect has confirmed it (first and third scenarios).

## Guarantees

1. *Proposed.* A demonstration is built only to the aim the Reference architect set ("Nothing is built before the demonstration aim is set").
2. A demonstration runs only in a tools-development sandbox: never in production, in a team's product or in a Product Team's own sandbox ("A demonstration runs only in a tools-development sandbox"; sandbox policy, points 1 and 2).
3. A demonstration is shown to no team until the Reference architect confirms it honestly demonstrates the value; a declined one is shown to no team ("A demonstration is built to the aim ... confirmed before any team sees it"; "A demonstration the Reference architect declines is shown to no team"; graph mode reason).
4. A demonstration asks the team for no approval, gives none and requires nothing; the team decides by its own consensus whether to adopt ("A demonstration leaves the decision with the team"; Technical domain map, "Demonstrate, don't police"; repository context-map design rules).
5. A demonstration records no recommendation and no adoption in the recommendation and adoption register (same scenario; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 1).
6. Only architectures are demonstrated here; a packaged tool or method is demonstrated by Adoption support, with Packaging & dissemination confirming it honestly shows the value (steward survey, Experimentation & Innovation 6; open register 2, confirmations point 16).

Not promised, because nothing recorded supports it: that teams are told a demonstration exists (entry, open question 3); how long a confirmed demonstration stays available (entry, open question 6).

## Error behaviour

`tech.not-found.packaged-innovation-not-found` and `tech.undecided.sandbox-data-rules-not-stated` (retired by K-21; settled by `tech.declined.data-not-allowed-in-sandbox`) are existing (Technical `errors.md`); every other code is new and is reported in the run notes. `tech.declined.tool-or-method-demonstrated-in-adoption-support` is proposed in the open register 2 confirmation notes (`confirm-apply/tech-architecture-standards.md`).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A demonstration is asked for an item that has no approved package | `tech.not-found.packaged-innovation-not-found` (existing) | Nothing is built | Checks whether the item has been packaged |
| *Proposed.* A demonstration is asked for before the Reference architect has set the aim | `tech.not-ready.demonstration-aim-not-set` | Nothing is built (guarantee 1) | The Reference architect sets the aim, then the demonstration is asked for again |
| *Proposed.* A demonstration is to be built and no tools-development sandbox is ready | `tech.not-ready.demonstration-sandbox-not-ready` | Nothing is built anywhere else (guarantee 2) | Asks the Sandbox steward for a sandbox, then tries again |
| A demonstration is asked to run in production, in a team's product or in a Product Team's own sandbox | `tech.declined.demonstration-outside-tools-development-sandbox` | Nothing runs there (guarantee 2) | Asks for a tools-development sandbox |
| A demonstration is to be shown, or read as confirmed, before the Reference architect has confirmed it, or after it was declined | `tech.not-ready.demonstration-not-confirmed` | It is shown to no team (guarantee 3) | Waits for the Reference architect's confirmation, or asks for a new demonstration |
| *Proposed.* A demonstration is asked about and none is recorded for that item | `tech.not-found.demonstration-not-found` | Nothing changes | Checks which item is meant, or asks for a demonstration |
| A demonstration is asked to approve, require or stop a team's adoption, or to record an adoption in the register | `tech.declined.demonstration-is-not-an-approval-or-requirement` | Nothing is approved, required, stopped or recorded (guarantees 4 and 5) | The team decides by its own consensus; adoptions go to the Recommendation and adoption register; a requirement on every team goes to the standards path |
| An item that is not an architecture (a packaged tool or method) is to be demonstrated here | `tech.declined.tool-or-method-demonstrated-in-adoption-support` (open register 2, confirmations point 16) | Nothing is built here (guarantee 6) | Adoption support (Packaging & dissemination) demonstrates it |
| Data other than synthetic data, the team's own test accounts, public data that relates to no person (The Board, P-21, 11 December 2026) or Durion's own non-personal artifacts is to go into the sandbox (customer or personal data never does; K-21, The Board, 10 December 2026; replaces the earlier open question) | `tech.declined.data-not-allowed-in-sandbox` | That data does not enter; the rest of the work goes on without it | Declines that data and says which kinds are allowed |

## Rules enforced

- `tech:catalog/policy/tools-development-sandboxes-are-non-production` (points 1 and 2): guarantee 2 and its declined error.
- `tech:catalog/policy/one-register-of-recommendations-and-adoptions` (point 1): guarantee 5.
- "Demonstrate, don't police" (Technical domain map, purpose; no catalog entry) and "Product Teams are customers ... never routine approval gates" (repository context-map design rules; no catalog entry): guarantee 4 and its declined error.
- [`tech:catalog/policy/engineering-principles-architecture`](../policies/engineering-principles-architecture.md), EP-ARC-05 (accepted, The Board, 15 December 2026). Which guarantee it backs is open.

## Related capabilities

Edges to other capabilities of `tech:journey/innovation-adoption-by-a-team`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| *Proposed.* Architecture demonstration | parallel_with | Adoption support (`tech:capability/adoption-support`) | Same stage (1), "Demonstration of the innovation". The *Proposed* division (build here, show there) is not recorded, so no `precedes` or `requires` is reported |
| *Proposed.* Architecture demonstration | precedes | Consensus decision-making (`pt:capability/consensus-decision-making`) | Order only: stage 1 before stage 2, and the trigger has a team that "sees it demonstrated and wants it". Not `requires`: a team may ask to adopt without a demonstration (journey trigger) |

No edge to Roadmap prioritization, Component adoption support, Feature implementation, Shipped component inventory, Shared asset dependency tracking, Innovation adoption reporting or the Recommendation and adoption register is reported: no source shows this capability giving them anything directly.

## Links

- Capability entry: [`../capabilities/architecture-demonstration.md`](../capabilities/architecture-demonstration.md)
- Specification: [`../specifications/architecture-demonstration.feature`](../specifications/architecture-demonstration.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"), scope decision "Production operations", Decisions from review "Lab environments"
- Cross-domain contracts it relies on: none. The row "reference architectures" out to Product engineering carries reference architectures, not demonstrations, and has no cross-domain contract yet; none is written here (entry, open question 3).

## Open questions

1. Decided (steward survey, Experimentation & Innovation 6): only architectures are demonstrated here; tools and methods by Adoption support (precondition 1, guarantee 6). `tech.undecided.demonstration-scope-beyond-architectures` is retired and replaced by the proposed `tech.declined.tool-or-method-demonstrated-in-adoption-support` (open register 2, confirmations point 16, 10 December 2026).
2. The division with Adoption support (entry, open question 2): the second output.
3. The rows that would carry the item in, the sandbox in, and the confirmed demonstration out (entry, open question 3).
4. What the Reference architect checks "honestly demonstrates the value" against (entry, open question 4): guarantee 3.
5. Settled: which data may enter the sandbox (K-21; P-21); `tech.declined.data-not-allowed-in-sandbox`.
6. How long a confirmed demonstration stays available, and what happens to it when the item is withdrawn (entry, open question 6).
7. No law is stated. Licence terms for third-party or open-source software run in a demonstration (US: federal copyright law and the contract law of the states involved, not listed; Canada differs federally and by province) have no source in the RAG.
