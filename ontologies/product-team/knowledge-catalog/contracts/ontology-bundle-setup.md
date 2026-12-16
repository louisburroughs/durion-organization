---
id: pt:catalog/contract/ontology-bundle-setup
status: accepted
steward: pt:role/catalog-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/ontology-bundle-setup
graph_nodes: [pt:capability/ontology-bundle-setup]
sources:
  - pt:catalog/capability/ontology-bundle-setup
  - pt:catalog/specification/ontology-bundle-setup
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/03-knowledge-authority.md
  - guidelines/product-ontology/08-how-to-build.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 15)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-080)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-129)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-045, A4)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-064, R-15)
---

# Ontology bundle setup: capability contract

Promises the team, and the roles that build on the bundle, that the product's ontology bundle records only what the team has decided by consensus as its name, prefix and decision rights, keeps its prefix permanently, treats the curated catalog as proprietary by default, and assigns no intellectual property. It sits in **Catalog stewardship & change control** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stage 4. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's decision on the bundle | The ontology's name, its prefix and the team's decision rights for substantive changes, as agreed by consensus | Consensus decisions & escalation (Consensus decision-making), on the row "The team's decision rights, and its consensus on the first model" (open question 4). The decision rights require consensus for the first model, the context map and agent tool exposures, and say how ordinary entries are approved (Product Ontology 1) | no | always |
| The stewardship allocation | Which role holds the stewardship of each domain, as a role id (`<prefix>:role/<slug>`); who holds the role stays in the team's own records | Responsibilities & TMLUs (Responsibility allocation), on the new row "Responsibilities & TMLUs to Catalog stewardship & change control: stewardship of each domain allocated as a responsibility, by role" (open questions 2 and 4; drawn in the Product Team context map, section 1; cross-domain contract `pt:catalog/contract/responsibilities-tmlus-to-catalog-stewardship-change-control-stewardship-allocation`, draft) | no | always |
| The domain list | The product's domains, which the stewardship follows | Domain modeler (`pt:role/domain-modeler`), Domain modeling & context mapping | no | always |
| The layout and identifier conventions | The bundle layout, identifier and front-matter conventions, an input the team adopts | Ontology engineering methods (Technical Team), on the existing row "Domain modeling & context mapping \| ontology methods, coaching \| Into the Product Team" (open question 5) | no | always |
| The prefix check | Whether the proposed prefix is already listed in the shared model registry | The team's own check against the shared model registry (Technical Team, Shared semantic model registry), on the two-way row "The product's proposed prefix, checked against the registry by the team, and the new prefix entry the team records there; the registry approves nothing" (fourth open register, pt4-064); the registry approves nothing (open question 6) | no | always |
| An explicit publication decision | A decision to publish part of the curated catalog | Consensus decisions & escalation (Consensus decision-making), as the team's consensus decision on the row "The team's decision rights, and its consensus on the first model" (open question 7). Licensing to others stays reserved outside the team (guarantee 5) | no | when one is made |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The ontology bundle | The bundle with its name, prefix, root index and routing description, licence, record of stewards and decision rights, and the status of each layer | Catalog stewardship & change control; read by the team's members and domain agents | no (each steward is a role id, never a named member; open question 2) |
| The prefix | The bundle's permanent prefix | Contract and tool curator (`pt:role/contract-and-tool-curator`), Contracts & MCP tool catalog, for contracts, tools and graph ids (inside one domain) | no |
| The new prefix entry | The prefix, recorded by the team in the shared model registry once setup records it | Shared semantic model registry (Technical Team), on the same two-way row (fourth open register, pt4-064). The entry is received by the Technical operation `tech:operation/semantic-model-registration/record-prefix-entry` (Proposal, deterministic; it approves nothing), under the cross-domain contract `tech:catalog/contract/shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry`, owned by the Shared semantic model registry (fifth open register, tech5-059) | no |
| The status of each layer | Which layers are *Proposed:* empty, drafted or in use | Catalog stewardship & change control | no |

## Preconditions

1. The team has decided by consensus the ontology's name, its prefix and its decision rights (`pt:capability/consensus-decision-making`; `pt:catalog/invariant/consensus-not-voting`; scenarios "The bundle is set up on the team's own decisions" and "Nothing the team has not decided is recorded as the bundle's name, prefix or decision rights").
2. The stewardship of each domain has been allocated as a responsibility (`pt:capability/responsibility-allocation`; graph relation to Responsibilities & TMLUs; scenario "The bundle is set up on the team's own decisions").

## Guarantees

1. The bundle records its name, prefix, root index with a routing description, licence, each domain's steward, the team's decision rights and the status of each layer (scenario "The bundle is set up on the team's own decisions").
2. No name, prefix or decision right is recorded that the team has not decided by consensus; a vote or a tie-breaker sets none (scenario "Nothing the team has not decided is recorded as the bundle's name, prefix or decision rights").
3. Once set, the prefix is not changed, and the bundle's ids keep it (scenario "The prefix is permanent").
4. Unless an explicit publication decision says otherwise, the licence treats the curated catalog as Durion's proprietary intellectual capital (scenario "The curated catalog is proprietary by default and the licence assigns no intellectual property"; guide 3, *Established*).
5. Setting up the bundle assigns no intellectual property and licenses nothing to others (same scenario; `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`, points 4 and 5).
6. *Proposed.* No AI agent makes the team's decisions: AI and templates produce the bundle files around them (graph mode and mode reason; candidate). No scenario.
7. The recorded decision rights require the team's consensus for the first model, the context map and each agent tool exposure, and say how ordinary entries are approved in Catalog stewardship & change control (scenario "The decision rights say what needs the team's consensus"; Product Ontology 1).
8. Setup records no notice of the bundle as Durion IP; that notice follows the existing knowledge inventory and is updated when origin changes (scenario "Setup records no IP notice"; Product Ontology 15).
9. Each domain's steward is recorded as a role id (`<prefix>:role/<slug>`), never as a named member; who holds the role stays in the team's own records (scenario "Each steward is recorded as a role"; open register 3, pt3-045 oq 2 and conflict A4).
10. Before setup records a prefix, the team checks it against the shared model registry; a prefix already listed there is not recorded. Once recorded, the team records the new prefix in the registry, which approves nothing (scenario "The prefix is checked against the shared model registry"; pt3-045 oq 6).
11. Part of the curated catalog is published only on the team's consensus decision (the row "The team's decision rights, and its consensus on the first model"); setup licenses nothing to others, which stays reserved outside the team (guarantee 5; pt3-045 oq 7). No scenario of its own.
12. The Catalog steward prepares the setup and records the outcome, and approves nothing alone: the setup is approved by the team's consensus decision, recorded in the catalog version history as "the team" with the decision record id, never as a person (scenario "The setup is approved by the team's consensus and recorded as the team"; fourth open register, R-15, The Board, 11 December 2026; R-39).

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`; the others exist there.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The bundle is looked for and none is set up for the product | `pt.not-found.ontology-bundle-not-found` (*new*) | Nothing is returned as the bundle | Check which product is meant, or set the bundle up |
| The name, prefix or decision rights are to be recorded and the team has not agreed them | `pt.not-ready.bundle-decisions-not-agreed` (*new*) | Nothing is recorded for them (guarantee 2) | Put them to the team for its consensus decision |
| A vote or tie-breaker is offered as the team's decision | `pt.declined.vote-or-tie-breaker` | Nothing is recorded by it (guarantee 2) | Return to seeking consensus |
| A domain has no steward allocated | `pt.not-ready.domain-stewards-not-allocated` (*new*) | The bundle is not recorded as set up (guarantee 1) | Allocate the stewardship in Responsibility allocation |
| A steward is offered as a named member rather than a role id | `pt.declined.steward-named-as-person` (*new*) | Nothing is recorded as that domain's steward (guarantee 9) | Record the role that holds the stewardship; keep who holds it in the team's own records |
| The proposed prefix is already listed in the shared model registry | `pt.declined.ontology-prefix-already-listed` (*new*) | The prefix is not recorded (guarantee 10) | Put another prefix to the team for its consensus decision |
| A change of the prefix is asked for | `pt.not-permitted.ontology-prefix-change` (*new*) | The prefix stays (guarantee 3) | Keep the prefix; rename labels, never ids |
| The licence is to assign intellectual property or license it to others | `pt.not-permitted.matter-reserved-outside-team` | Nothing is assigned or licensed (guarantee 5) | Take it to Business Support's Intellectual property support, which prepares assignments for the Management Team |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 1, guarantee 2 and the error `pt.declined.vote-or-tie-breaker`.
- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: guarantee 5.
- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: the layout conventions are an input the team adopts; no guarantee rests on them.

Recorded statements the contract shows, without adding a rule: guidelines rule 15 and guide 3, Intellectual capital (*Established*), guarantee 4; graph description ("permanent prefix") and guide 1 (*Proposed*), guarantee 3.

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build` only. All are typed edges in the graphs.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/ontology-bundle-setup` | requires | `pt:capability/consensus-decision-making` | Precondition 1: the name, prefix and decision rights are the team's consensus decision (graph relation; stage 4) |
| `pt:capability/ontology-bundle-setup` | requires | `pt:capability/responsibility-allocation` | Precondition 2: the bundle records the stewardship allocated there (graph relation; stage 4) |
| `tech:capability/knowledge-graph-and-catalog-method` | precedes | `pt:capability/ontology-bundle-setup` | Stage 3 before stage 4. Order only: the conventions are an input the team adopts, on the existing row "Domain modeling & context mapping \| ontology methods, coaching \| Into the Product Team" (open question 5, decided) |
| `pt:capability/ontology-bundle-setup` | precedes | `pt:capability/existing-knowledge-inventory` | Stage 4 before stage 5. Order only |

## Links

- Capability entry: [`../capabilities/ontology-bundle-setup.md`](../capabilities/ontology-bundle-setup.md)
- Specification: [`../specifications/ontology-bundle-setup.feature`](../specifications/ontology-bundle-setup.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`ip-assignment-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md); [`product-teams-stay-accountable-for-their-ontologies`](../../../technical/knowledge-catalog/policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: steward survey, Product Ontology 1 and 15 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: [`responsibilities-tmlus-to-catalog-stewardship-change-control-stewardship-allocation.md`](responsibilities-tmlus-to-catalog-stewardship-change-control-stewardship-allocation.md) (draft, fourth open register, pt4-035). The layout conventions travel under `tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching` (Technical Team). None is written for the row "The team's decision rights, and its consensus on the first model" or for the prefix row with the shared model registry (pt4-064); the registry owns that one (tech5-059). Licence advice for the bundle travels, on the team's request, on the two-way row with Business Support's Intellectual property support ("The approved inventory, for recording the bundle as Durion IP by notice", widened with "licence advice for the bundle, on the team's request"; second confirmation cycle, 10 December 2026, Q-129); no cross-domain contract for it is written.

## Open questions

1. *Decided* (Product Ontology 1): guarantee 7.
2. *Decided* (open register 3, pt3-045 oq 2 and conflict A4): each steward is recorded as a role id, never a named member (guarantee 9). Guide 8, step 2 (*Proposed*) still names a person; its revision ("Name a steward for each domain as a role; who holds it stays in the team's own records") needs Standards' approval.
3. *Decided* (second confirmation cycle, 10 December 2026, Q-129): licence advice for the bundle is sought only on the team's request, never as a step of setup (Legal 6, as cited in Q-129), on the existing two-way row with Intellectual property support, widened with "licence advice for the bundle, on the team's request"; the licence stays proprietary by default (guarantee 4). `pt.undecided.bundle-licence-advice` is retired with no replacement. What is recorded as an IP asset, and when, is decided (Product Ontology 15; guarantee 8).
4. *Decided* (pt3-045 oq 4): the consensus decision travels on the row "The team's decision rights, and its consensus on the first model"; the stewardship allocation travels on a new row "Responsibilities & TMLUs to Catalog stewardship & change control: stewardship of each domain allocated as a responsibility, by role", now drawn in the Product Team context map, with its cross-domain contract written in the fourth open register (pt4-035).
5. *Decided* (pt3-045 oq 5): the conventions travel on the existing row "Domain modeling & context mapping | ontology methods, coaching | Into the Product Team" and are an input the team adopts; the `precedes` edge stays order only.
6. *Decided* (pt3-045 oq 6): the prefix is checked against the shared model registry before setup records it; the team checks it itself and records the new prefix there, and the registry approves nothing (guarantee 10). *Decided (fourth open register, pt4-064, 11 December 2026):* a two-way row between Catalog stewardship & change control and the Technical Team's Shared semantic model registry carries the prefix check and the new prefix entry. *Settled (fifth open register, tech5-059, 11 December 2026):* the entry is received by `tech:operation/semantic-model-registration/record-prefix-entry` (Proposal), under the cross-domain contract `tech:catalog/contract/shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry`, owned by the Shared semantic model registry. Closed.
7. *Decided* (pt3-045 oq 7): publishing part of the curated catalog is the team's consensus decision on the row "The team's decision rights, and its consensus on the first model"; licensing to others stays reserved outside the team (guarantee 11).
8. *Decided (fourth open register, R-15, pt4-089; The Board, 11 December 2026):* at stage 4 of `pt:journey/existing-product-ontology-build` the accountable role is `pt:role/catalog-steward`, who prepares the bundle setup and records the outcome; the approval itself is the team's consensus decision, recorded in the catalog version history as "the team" with the decision record id (R-39). Contributing: `pt:role/consensus-facilitator` (runs the consensus) and `pt:role/tmlu-steward` (allocates each domain's stewardship). The stage's gap is removed (guarantee 12).
