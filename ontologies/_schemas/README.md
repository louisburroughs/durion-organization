# Knowledge-graph format

A deliberately small, human-editable format: one YAML file lists a team's nodes and the typed edges between them. It is easy to review in a pull request and simple to load into a graph library, a graph database or RDF later.

```yaml
graph: technical          # graph name (the team folder)
prefix: tech              # prefix every node id in this file uses
version: 0.1.0

nodes:
  - id: tech:subdomain/ci-cd-practices-pipeline-tooling
    type: Subdomain
    label: "CI/CD practices & pipeline tooling"
    description: optional text
    props: {}             # any extra key/values
    sources: []           # ids of catalog entries or RAG documents that support this node

edges:
  - from: tech:subdomain/ci-cd-practices-pipeline-tooling
    to: tech:domain/delivery-practices-tooling
    type: part_of
    props: {}
```

**Node ids** are `<prefix>:<kind>/<slug>` (the team node is `<prefix>:team`; domains are `<prefix>:domain/<slug>`, subdomains `<prefix>:subdomain/<slug>`, capabilities `<prefix>:capability/<slug>` and roles `<prefix>:role/<slug>`). Ids are stable: rename the `label`, not the id.

**Node types:** `Team`, `Domain`, `Subdomain`, `Capability`, `Journey`, `Concept`, `Actor`, `Entity`, `Rule`, `Activity`, `Document`. *Proposed* for the data and UI layers (below; no graph here uses them yet): `ValueType`, `State`, `Event`, `AuditRequirement`, `Persona`, `UserGoal`, `View`, `UIAction`, `Archetype`.

**Edge types:**

| Type | Meaning |
| --- | --- |
| `owned_by` | Domain, capability or entity is the responsibility of a team or actor |
| `part_of` | Is a component of (a subdomain is part of its domain) |
| `is_a` | Is a kind of |
| `relates_to` | General association (prefer a specific type) |
| `requires` | Prerequisite: needs the target first |
| `triggers` | Starting this starts the target |
| `precedes` | Happens before the target in a sequence |
| `parallel_with` | Can run at the same time as the target |
| `governed_by` | Constrained by a rule or policy |
| `uses` | Depends on a capability, tool or entity |
| `documented_by` | Evidence or catalog entry for this node |
| `transitions_to` *(Proposed)* | A state can move to the target state (data layer, below) |
| `refers_to` *(Proposed)* | An entity refers to an entity in another aggregate (data layer) |
| `serves` *(Proposed)* | A user goal serves a capability, or a view a user goal (UI layer) |
| `follows_archetype` *(Proposed)* | A view follows a screen pattern (UI layer) |
| `supersedes` *(Proposed)* | Replaces the target, which is `deprecated` or `retired` |

No node or edge holds personal data in its label, description or `props`. A Concept names a kind of fact, never a fact about a person; an Actor is a role, never a person.

**Approval of teams, domains and subdomains** (The Board, 15 December 2026). `Team`, `Domain` and `Subdomain` nodes carry `props.status`: `draft` until the team's own agents agree them by consent, `proposed` once they have, and `accepted` once the Management agents (Governance) agree them as authoritative and The Board confirms. `props.decision` names the "Decisions from review" row that accepted the node. Approval covers the node only: its name, its scope text in the domain map and its place (`part_of`). The domain map's open questions and decisions stay a living record, and the domain map document stays `draft` until every level in it is approved. **Approval of capabilities** (The Board, 15 December 2026, approval round 3): a `Capability` node, slots included, goes from `candidate` to `accepted` the same way, with `props.decision`. Approval covers its name, its description, the subdomain it is `part_of` and the nodes it `relates_to`; `mode`, `mode_secondary`, `mode_reason` and `provider` stay proposals until the tool designs are approved, and the roles it is `owned_by` until the roles are. **Approval of roles** (The Board, 15 December 2026, approval round 4a): an `Actor` role node goes from `candidate` to `accepted` the same way, with `props.decision`. Approval covers its name, its description, the domains it `relates_to`, and the `owned_by` edges from the capabilities it is accountable for, and its own `relates_to` edges to the capabilities it contributes to. A role is never a person; who holds it is not recorded. **Approval of journeys** (The Board, 15 December 2026, approval round 4b): a `Journey` node goes from `candidate` to `accepted` the same way, with `props.decision`. Approval covers its name, its description, its home domain, the order of its stages, and the capabilities (`uses`) and roles each stage names; a stage's `gap` is not approved and stays open, gathered in the round's list. **Approval of policies and invariants** (The Board, 15 December 2026, approval round 5a): a policy or invariant in a knowledge catalog goes from `draft` to `accepted` the same way. Its front matter gets `status: accepted`, `version: 1.0.0`, a steward that is an accepted role (never a person) and `decision`, the row that accepted it. Its `Rule` node gets `props.status` and `props.decision` to match. Approval covers the rule's title, statement, kind, graph nodes and steward, and for an external constraint the jurisdiction it names. Its open questions, figures still to be set and evidence still needed stay open. Approval runs from the top of the graph down: teams, then domains and subdomains, then capabilities, roles and journeys, then catalog entries, contracts and tool designs.

**Approval of capability entries** (The Board, 15 December 2026; approval round 5b). A capability entry's front matter, like a rule's, carries `status: accepted`, `version: 1.0.0`, a `steward` that is the capability's accountable role (`owned_by`) and `decision`, the Decisions from review row that accepted it. A slot's steward is the role that owns the Management Team's own filler. Approval covers the entry text as written; its "How it is done" section (mode and provider) stays a proposal until the tool designs are approved, and open questions stay open. The `Capability` node's own `props.status` and `props.decision` record round 3, which covers the node, not the entry.

**Approval of specifications** (The Board, 15 December 2026; approval round 5c). A specification's header (the `# key: value` lines above `Feature:`) carries `# status: accepted`, `# version: 1.0.0`, a `# steward` that is its capability entry's steward and `# decision`, the Decisions from review row that accepted it. Approval covers only the scenarios a decision settles: a recorded decision, an accepted policy or invariant, or the accepted entry's text other than "How it is done" and its open questions. Every other scenario carries the Gherkin tag `@proposed` on the line directly above `Scenario:` and stays a proposal; the header line `# proposed: N scenarios tagged @proposed stay proposals (approval round 5c)` gives the count. A tagged scenario becomes approved only when a recorded decision settles it and the tag is removed.

**Approval of contracts** (The Board, 16 December 2026; approval round 6). A contract's front matter carries `status: accepted`, `version: 1.0.0`, a `steward` and `decision`, the Decisions from review row that accepted it. A capability contract's steward is its capability entry's steward; a contract between domains is stewarded by the providing side (where the Owner section names the side that is not the context-map "from" side, that side), and a change still needs the other side's consent. Approval covers only the terms a decision settles. Every other term is marked where it stands and stays a proposal: a numbered term starts `*Proposed.*` after its number, a table row starts its first cell with `*Proposed.*`, and a term proposed only in part carries `*Proposed:*` before the cell or clause. An error code in a team's `errors.md` is `accepted` (Status column) when an unmarked error row of an accepted contract uses it and its class is not `undecided`; an `undecided` code always stays `draft`. A marked term becomes approved only when a recorded decision settles it and the mark is removed.

**Approval of tool designs** (The Board, 16 December 2026; approval round 7). An operations file (`tools/operations/<capability-slug>.yaml`) carries `status: accepted`, `version: 1.0.0`, a `steward` that is its capability entry's steward and `decision`, the Decisions from review row that accepted it. Approval covers only the operations and events a decision settles. Every other operation or event carries `proposed: true` and a `proposed_note` that names the term, code, row or open point it rests on, and stays a proposal. An operation is proposed when it cites a precondition, guarantee, input or output row that its contract marks *Proposed* in whole or in part, cites an error code that is not `accepted` or an accepted code on a *Proposed* error row, or is `open: true`; an event is proposed unless the contract between domains it cites carries the fact in an unmarked row. `open: true` keeps its meaning (the contract leaves the point open) and always goes with `proposed: true`. `mode`, `provider`, `realization` and what follows only from them (an approval block, the `ai_agent` value, the callers, where no decision names them) are not approved. The assembled `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` take the status of the team's operations files when `generate_tools.py` runs. A mark is removed only when a recorded decision settles the operation or event. The format itself stays a Technical Team proposal; nothing in a tool design is implemented.

**Capabilities** are `Capability` nodes with id `<prefix>:capability/<slug>`. Each is `part_of` the one subdomain that owns it, and `relates_to` every other subdomain or domain it spans, in any team, with `props.role` saying what that node contributes or receives. `props.status` is `candidate` until the capability is agreed, and `props.basis` is `map` (it restates the domain map's responsibility text) or `proposal` (a domain agent inferred it). The candidates were proposed by the domain agents in December 2026 for breadth, not depth.

A capability also records its **degree of automation** in two properties. `props.mode` says how the work is done: `deterministic` (rules or code, no judgement), `ai-autonomous` (AI within set limits; a role reviews outcomes afterwards), `ai-led-human-approved` (AI does the work; a role approves each result), `ai-assisted` (a person does the work with AI help) or `human-only`. It is the primary mode, the one that determines how much of a person's time the capability needs; `props.mode_secondary` lists up to two other modes where the capability mixes them. `props.provider` says who does it: `in-house` or `third-party` (an outside expert service such as legal, regulatory, tax or audit, which may itself be a person, AI or both). For a third-party capability the mode describes Durion's part in it. `props.mode_reason` is the proposing agent's one-sentence reason. These are candidates, like the capabilities.

**Roles** are `Actor` nodes with id `<prefix>:role/<slug>`. A role is a named set of responsibilities that someone holds, not a person or a position: one person may hold several roles, and one role may be held by several people or rotate. Each role `relates_to` the domains of its own team that it works in; the edge to its home domain has `props.home: true`, and every edge has `props.role` (what the role does there) and `props.subdomains` (the subdomains of that domain it works in). `props.status` and `props.basis` work as for capabilities.

A capability is `owned_by` the one role of its team that is accountable for it, and contributing roles `relates_to` the capability with `props.role` saying what they contribute. Both come from the domain agents and are candidates, like the roles.

**Journeys** are `Journey` nodes with id `<prefix>:journey/<slug>`: a sequence of stages that takes something from a trigger to an outcome, usually across subdomains and teams. A journey belongs to the team whose domain answers for its outcome; it `relates_to` that domain with `props.home: true`. `props.kind` is `lifecycle`, `cycle`, `event` or `request`; `props.trigger` and `props.outcome` are text; `props.stages` lists the ordered stages, each with a `name`, the `roles` involved (role ids from any team) and an optional `gap`. The journey `uses` each capability a stage uses (from any team), with `props.stage` giving the stage's number. `props.status` is `candidate` and `props.basis` is `proposal`.

**Abstract and concrete journeys** (*Proposed* by the Technical Team's Knowledge Engineering domain; adopted for this repository by the decisions of 4 and 5 December 2026 in the Management domain map; not yet an approved standard) describe once a journey that several teams run. They use the existing types and `is_a`; the additions are property names only.

- An **abstract journey** is a `Journey` node with `props.abstract: true`, held in the Management Team's graph with id `mgmt:journey/common-<slug>`. It is written for "the team". Each stage has a `name`, a stable `key` and an optional `gap`, and no `roles`. It has no home domain.
- A stage of an abstract journey `uses` either a **shared capability** (one existing capability that serves every team as it is) or a **slot**. An edge with `props.optional: true` marks a shared capability a team may leave out without recording anything.
- A **slot** is a `Capability` node with `props.abstract: true` and id `mgmt:capability/common-<slug>`: something every team does itself. It is not `part_of` a subdomain, has no owner, mode or provider, and is not counted as a candidate capability. A team's capability fills it with `<team capability> is_a <slot>`.
- A **concrete journey** is a team's own journey: `<journey> is_a <abstract journey>`. Each of its stages carries `of: <key>`, the abstract stage it realizes; stage names, roles and gaps stay the team's own.
- Whatever a concrete journey does beyond filling slots is listed in `props.deviations`. Each item has a `kind` (`add-capability`, `omit-capability`, `add-stage`, `omit-stage`, `move-stage` or `slot-unfilled`), the abstract `stage` key it concerns (for `add-stage`, the stage it follows, with the added stage's `name`), the `capability` where one is concerned, a `reason`, and a `decision` (the domain map and date of the "Decisions from review" row; empty while the difference is only proposed). `slot-unfilled` records a gap and needs no decision.
- `scripts/validate_graphs.py` compares each concrete journey with its shape. A difference that is listed is the team's individuality; a listed difference with no decision is a warning; a difference that is not listed, or a listed one that no longer matches, is an error.

**Branches** (*Proposed* by the Technical Team's Knowledge Engineering domain, `ontologies/technical/domain-models/reviews/journey-branches.md`, option B; adopted for this repository by The Board on 9 December 2026 and applied to `mgmt:journey/suspected-financial-fraud` only; not yet an approved standard) show a case in which one journey goes differently. They add property names only. Any journey may use `props.branches` where a recorded decision names the branch; the method stays a Technical Team proposal until Standards approves it (Confirmation 25, 10 December 2026; The Board, C-12, second confirmation cycle).

- The journey lists its branches in `props.branches`. Each has a `key` (a slug, unique in the journey), `when` (the condition, in words), `from_stage` and `to_stage` (the stages that differ; `to_stage` defaults to the last), `rejoins` (`false`, or the stage number after `to_stage` from which the journey goes on unbranched), an optional `omits` (capabilities the branch drops with nothing in their place) and a `decision` (empty while proposed). A branch has no stages of its own, and branches do not nest.
- A `uses` edge with `props.branch: <key>` belongs to that branch only, and carries exactly one of `replaces: <capability id>` (the unbranched `uses` edge at the same stage it displaces) or `adds: true`. An edge without `branch` belongs to every route.
- A stage whose roles change on a branch carries `variants`, each with the `branch` key and the whole list of `roles` on that route.
- A branch that sends the work into another journey with its own trigger and outcome is a `hands_to`, not a branch.
- `scripts/validate_graphs.py` checks the keys, stage ranges, `rejoins`, `replaces` targets, `omits`, variant roles and that every branch is used (a branch shown only through a stage's `variants` counts as used: The Board, C-13, 10 December 2026); branched edges are left out of the comparison with a journey's shape. A branch with no decision is a warning. The generated journey map shows a branch's capabilities and roles in the stages it changes.

**Catalog concepts** (*Proposed* by the Technical Team, first used for the journey *Hiring a team member*; not yet approved as a standard) use the existing types. Each carries `props.status` and names its catalog entry in `sources`.

| Catalog concept | Node | Id | Edges |
| --- | --- | --- | --- |
| Policy, invariant | `Rule`, with `props.kind` and `props.rule_kind` | `<prefix>:policy/<slug>`, `<prefix>:invariant/<slug>` | a capability or subdomain is `governed_by` it |
| Specification | `Document`, `props.kind: specification` | `<prefix>:specification/<slug>` | its capability is `documented_by` it |
| Contract | `Document`, `props.kind: contract`, `props.contract_kind` | `<prefix>:contract/<slug>` | its capability is `documented_by` it; for a cross-domain contract, each subdomain of this prefix's and other teams' graphs it joins is `documented_by` it |
| Glossary term | `Concept`, `props.glossary` | `<prefix>:term/<slug>` | a contract `relates_to` it with `props.role: shared-meaning`; the term `relates_to` the capabilities and rules its glossary row names |

A capability node lists its catalog entry and its contract in `sources`. Between capabilities, `requires` means a precondition of the source is true only because the target produced it (in any journey); `precedes` means the source merely comes first in a journey; `triggers` means finishing or starting the source starts the target with no separate request; `parallel_with` means neither needs the other's output. These edges carry `props.basis` and `props.note` and come from the contracts' "Related capabilities" tables.

**Status `deprecated`** (*Proposed*: The Board, 17 December 2026, Technical domain map, Decisions from review, "What do the guidelines take from the backend and frontend ontology specifications?", point 5). Besides `candidate`, `draft`, `proposed`, `accepted` and `retired`, `props.status` may be `deprecated`: still served, but being replaced. `retired` means no longer served. In OKF front matter both are `status: deprecated`; `deprecated` carries `superseded_by`, and `retired` carries `x-durion-retired: true` (guide 8, "Status"). A `deprecated` or `retired` node keeps its id; its replacement `supersedes` it.

**Data and UI layers** (*Proposed* by the Technical Team's Knowledge Engineering domain with the Technical agents' consensus; confirmed by The Board on 17 December 2026, Technical domain map, Decisions from review, both rows of that date; not yet an approved standard; no graph in this repository uses them yet). They are for a product that generates its code from its ontology. Records are written in the knowledge catalog (guide 8, steps 13, 15, 16 and 16a); the graph holds a node for each of the kinds below and the edges between them. Technology names never appear in these nodes.

| Layer | Node | Id | Notes |
| --- | --- | --- | --- |
| data | `Entity` (existing type) | `<prefix>:entity/<slug>` | `props.kind`: `entity` or `aggregate`; an entity in an aggregate is `part_of` it |
| data | `ValueType` | `<prefix>:value-type/<slug>` | money, quantity with unit, civil date, instant, effective-dated value, identifier, version token; a type shared through the Technical Team's shared semantic model registry is governed by the team that built it |
| data | `State` | `<prefix>:state/<entity-slug>/<state-slug>` | `part_of` its entity; `props.initial` and `props.terminal` (booleans) |
| data | `Event` | `<prefix>:event/<capability-slug>/<fact-slug>` | the tool designs' event id form; its record holds payload, version, ordering scope and consumers |
| data | `AuditRequirement` | `<prefix>:audit-requirement/<slug>` | what an operation records for audit, and its retention-schedule entry id |
| UI | `Persona` | `<prefix>:persona/<slug>` | `relates_to` one or more roles (`Actor`); grants nothing |
| UI | `UserGoal` | `<prefix>:user-goal/<slug>` | `serves` a capability |
| UI | `View` | `<prefix>:view/<slug>` | `serves` a user goal; `follows_archetype` an archetype; `governed_by` the accessibility rules |
| UI | `UIAction` | `<prefix>:ui-action/<slug>` | `part_of` its view |
| UI (design system) | `Archetype` | `<prefix>:archetype/<slug>` | a screen pattern from the product's design-system record |

- **Attributes are rows, not nodes** (The Board, point 8). An entity's attributes, with each one's type, unit, data class (Business Support's four classes) and personal-data flag, are rows in its catalog record. So are routes, design tokens, component contracts and error outcomes. Where a query needs an attribute's class or personal-data flag, the RDF export expands the rows into a separate **generated** named graph; they are never authored in `graph.yaml`.
- **Closed state models.** A lifecycle a program enforces is a state model record plus its `State` nodes. Each `transitions_to` edge carries `props.trigger` (the operation id) and `props.guards` (rule ids). A transition with no edge is forbidden. Screen states are not `State` nodes.
- **Formal rules** (The Board, point 6). A rule a program enforces keeps its `Rule` node; its formal form (a decision table or a typed expression) is in its catalog entry, and its true, false, boundary and unknown examples in its specification. The graph needs no new key for it.
- **References across aggregates** are `refers_to` edges with `props.cardinality` and `props.on_delete` (`restrict` or `transfer`; never cascade).
- **Generated, never authored here:** `Operation` (`<prefix>:operation/<capability-slug>/<action>`) and `Permission` (`<prefix>:permission/<slug>`) nodes and the edges from an operation (`realized_by` from its capability, `reads`, `writes`, `emits`, `consumes`, `requires_permission`, `audited_by`) and to it (`invokes` from a UI action) come from the authored tool designs and UI action records, into a separate generated named graph released with the revision. In this repository the tool-design facts stay private and are never exported (Technical domain map, 13 December 2026).
- **Bindings stay out of the graph.** A binding names a technology, so it is never a node in `graph.yaml`. Its versions are entries in the register of recommended components, and the link from each generated file to its semantic id is in the revision's traceability manifest. The export generates from those a separate **bindings** named graph per revision, holding only binding versions, their stack, `binds` edges to operations and views and `supersedes` edges between versions. A competency query reads it only when it names it.
- These types are in [`scripts/models.py`](../../scripts/models.py) so that a graph may use them; `Operation`, `Permission` and the generated edges are not, because `graph.yaml` never holds them.

**Property keys in use.** Every `props` key the four graphs use is listed below as it is (The Board, M2, 11 December 2026: listed with no change to the data). [`scripts/models.py`](../../scripts/models.py) gives each one a type; a key that is not listed still loads, and `scripts/validate_graphs.py` reports it as a warning. Keys this README did not describe before are marked *listed*.

| On | Keys |
| --- | --- |
| `Team` | `subtitle` (*listed*), `status`, `decision` |
| `Domain`, `Subdomain` | `status`, `decision` |
| `Capability` | `status`, `basis` (`map` or `proposal`), `mode`, `mode_secondary`, `mode_reason`, `provider`, `abstract` (a slot), `decision` (the row that accepted it) |
| `Actor` | `status` (`accepted` once approved), `decision` (the Decisions from review row that approved it), `basis` (`map`, `proposal`, or the decision that added the role, in words) |
| `Journey` | `status` (`accepted` once approved), `decision` (the Decisions from review row that approved it), `basis`, `kind`, `trigger`, `outcome`, `stages`, `hands_to` and `hands_from` (*listed*: the journeys or other work handed on or received, by id or in words), `abstract`, `branches`, `deviations` |
| a journey's stage | `name`, `roles`, `gap`, `key`, `of` (*listed*: the abstract stage key a concrete stage follows), `note` (*listed*), `variants` |
| `Rule` | `status`, `kind`, `rule_kind`, `decision` (the row that accepted it) |
| `Document` | `status`, `kind`, `contract_kind` |
| `Concept` | `status`, `glossary` |
| `relates_to` edge | `role`, `home`, `subdomains`, `basis`, `note` (*listed*) |
| `uses` edge | `stage`, `optional`, `branch`, `replaces`, `adds`, `basis` and `note` (*listed*) |
| `requires`, `precedes`, `triggers`, `parallel_with` edges | `basis`, `note`, `condition` (*listed*: when the edge holds, in words), `branch` (*listed*, on one `precedes` edge) |
| `owned_by`, `governed_by` edges | `basis` (*listed*) |
| *Proposed (17 December 2026; none in use):* `Entity` | `status`, `decision`, `kind` (`entity` or `aggregate`) |
| *Proposed:* `ValueType`, `Event`, `AuditRequirement`, `Persona`, `UserGoal`, `View`, `UIAction`, `Archetype` | `status`, `decision` |
| *Proposed:* `State` | `status`, `decision`, `initial`, `terminal` |
| *Proposed:* `Document` | `kind` also `threat-model` |
| *Proposed:* `transitions_to` edge | `trigger` (an operation id), `guards` (rule ids), `basis`, `note` |
| *Proposed:* `refers_to` edge | `cardinality`, `on_delete` (`restrict` or `transfer`), `basis`, `note` |

Edges may point at nodes in other teams' graphs by full id. Add a new node or edge type here and to [`scripts/models.py`](../../scripts/models.py), then regenerate [`knowledge-graph.schema.json`](knowledge-graph.schema.json) with `python3 scripts/generate_schema.py`, before using it. The JSON Schema is generated from the models (The Board, decision 1, 11 December 2026): never edit it by hand. It types every listed `props` key; a key that is not listed is still allowed.

Validate every graph with `python3 scripts/validate_graphs.py` (needs PyYAML, Pydantic, rdflib and pySHACL): it checks the format through the models, then runs the graph checks as SHACL shapes (`shapes/graph-checks.ttl`).
