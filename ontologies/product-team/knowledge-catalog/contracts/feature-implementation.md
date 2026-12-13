---
id: pt:catalog/contract/feature-implementation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/feature-implementation
graph_nodes: [pt:capability/feature-implementation]
sources:
  - pt:catalog/capability/feature-implementation
  - pt:catalog/specification/feature-implementation
  - pt:catalog/contract/project-management-to-product-engineering-planned-work
  - pt:catalog/contract/mandatory-change-planning
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - mgmt:catalog/contract/standards-to-product-engineering-approved-standards
  - tech:catalog/contract/mandatory-change-tooling
  - tech:catalog/contract/cross-team-migration-method
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7)
---

# Feature implementation: capability contract

Promises the Product Team, and the Management Team tracking a mandatory change, that the product is built only to planned work from an approved plan and to behaviour the approved catalog and contracts describe, that no built change stands before the Product engineer has approved it, that approved changes go to DevOps for deployment, and that a declared mandatory change is built by the team in its own product. Written for `tech:journey/mandatory-change-method-supply`, stage 6 ("Planning and carrying out of the change in each product"); the capability's other journeys were read for inputs and triggers only. It sits in **Product engineering** (`pt:subdomain/product-engineering`). Draft of a candidate capability; all roles are candidates and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The planned work | The work the team has planned for itself, from an approved plan; for a mandatory change, the change as planned work | Project management (row "planned work"; [`project-management-to-product-engineering-planned-work`](project-management-to-product-engineering-planned-work.md)); for a mandatory change, made by `pt:capability/mandatory-change-planning` | no | always |
| The approved catalog and contracts | The behaviour the product must have, as the approved catalog and contracts describe it | Contracts & MCP tool catalog (row "contracts, MCP catalog"; graph relation "source of contracts and MCP catalog") | no | always |
| The designs | What the change looks like to its users | Product design & UX (row "designs"); Product designer (graph contributing role) | no | when the change has a user experience |
| The approved standards | The standards the product is built within | Standards, Management Team ([`standards-to-product-engineering-approved-standards`](../../../management/knowledge-catalog/contracts/standards-to-product-engineering-approved-standards.md)). None is written | no | always |
| The method for the mandatory change | How each team makes the declared change in its own product | Technology portability & migration methods, Technical Team (`tech:catalog/contract/cross-team-migration-method`). Open: no context-map row carries it to a Product Team subdomain (open question 2) | no | for a mandatory change, when a method is supplied |
| The tooling for the mandatory change | Approved pipeline tooling with which the team makes and shows the change | CI/CD practices & pipeline tooling, Technical Team (`tech:catalog/contract/mandatory-change-tooling`, outputs). Open: the row "pipeline tooling, CI checks" lands in DevOps, not here (open question 2) | no | for a mandatory change, when tooling is supplied |
| A drafted change | What the change to the product consists of, built by AI or the Product engineer | Product engineering (graph mode reason) | no | always |
| The approval | That the Product engineer approves or declines the built change | Product engineer | no | always, before a change stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The built change, awaiting approval | A change built to planned work, not yet standing | Product engineer | no |
| A release | An approved change, ready for deployment | DevOps (row "Product engineering \| DevOps \| releases") | no |
| A change sent back to catalog change | That the planned work needs behaviour the approved catalog and contracts do not describe | Catalog stewardship & change control, through the journey *Changing product behavior through the catalog first*. Open: no context-map row runs from Product engineering to it (open question 7) | no |
| The implemented operations | That an operation is implemented, so that its documentation (OpenAPI.yaml) and permissions (permissions.yaml) can feed the generation of the MCP tool catalog in the pipeline | Contracts & MCP tool catalog (MCP catalog generation), after implementation (Product Ontology 7). Open: no context-map row runs from Product engineering to it | no |
| How far the change has come | The state of the work in the product, for Project management and the mandatory change's progress | Project management. Open: no row carries it back (open question 3) | no |

## Preconditions

1. Before work is built: it is planned work from an approved plan (scenario "Only planned work from an approved plan is built"; made true by `pt:capability/work-planning`, through the cross-domain contract *planned work*).
2. Before behaviour is built: the approved catalog and contracts describe it (scenario "Behaviour is built only once the approved catalog and contracts describe it"; domain map; guidelines rule 3, *Established*).
3. Before a change stands: the Product engineer has approved it (scenario "A built change stands only once the Product engineer has approved it"; graph candidate mode).
4. For a mandatory change: the Management Team has declared it with its fixed date and the team has planned it into its approved planned work (scenario "A declared mandatory change is built by the team in its own product"; made true by `mgmt:capability/mandatory-cross-team-change-coordination` and `pt:capability/mandatory-change-planning`, guarantee 1).
5. Before a change goes to DevOps: the Product engineer has approved it and its automated tests have passed (scenario "A built change stands only once the Product engineer has approved it"; made true by `pt:capability/automated-testing`, precondition 4; Product Development 7).
6. Before a design is built: it is not held for a known accessibility barrier, or the team has recorded an exception by consensus where no legal accessibility obligation applies (scenario "A design held for a known accessibility barrier is not built"; made true by `pt:capability/accessibility-design`; Product Development 14).

## Guarantees

1. No built change stands on a draft the Product engineer has not approved; a declined draft does not stand (scenario "A built change stands only once the Product engineer has approved it").
2. Nothing in an unapproved work plan is built as planned work (scenario "Only planned work from an approved plan is built").
3. No behaviour is built that the approved catalog and contracts do not describe; such work is taken to catalog change first (scenario "Behaviour is built only once the approved catalog and contracts describe it").
4. A declared mandatory change is built by the team in its own product; the Technical Team makes no change in it (scenario "A declared mandatory change is built by the team in its own product"; Management policy, points 2 and 3).
5. An approved change whose automated tests pass leaves this capability only as a release to DevOps; nothing is deployed here, and a mandatory change counts as carried out only once Release deployment has deployed it (scenarios "A built change stands only once the Product engineer has approved it" and "Built changes are deployed in DevOps, not here"; Product Development 7 and 9).
6. A choice that departs from an approved standard is not built without an exception Standards has granted (Product Team domain map, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?"). No scenario: no approved standard is written.
7. It changes no catalog entry, contract, plan or roadmap and tracks no mandatory change to its date (capability entry, Exceptions; cross-domain contract *planned work*, Permitted interactions). No scenario.
8. When a design is revised during building, the build follows the new version (scenario "The build follows a design revised during building"; Product Development 14).
9. A Technical Team method or tooling, for a mandatory change or otherwise, is an optional input the team fits to its own choices; only Management-approved standards bind (scenario "A Technical Team method or tooling for a mandatory change is an optional input"; Product Development 3).
10. The MCP tool catalog is generated only after the operations it holds are implemented; implementation comes first (scenario "The MCP tool catalog is generated only after implementation"; Product Ontology 7).

It promises nothing about how progress goes back, or what follows a missed date (open questions 3 and 4).

## Error behaviour

New codes are proposed in the run's notes; those marked existing are defined.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A built change is to stand and the Product engineer has not approved it (precondition 3) | `pt.not-ready.feature-change-not-approved` | The product is unchanged (guarantee 1) | Take the change to the Product engineer |
| The Product engineer declines a built change | `pt.declined.feature-change-not-accepted` | The change does not stand | Change it and propose it again |
| A built change is looked for and none exists | `pt.not-found.feature-change-not-found` | Nothing is changed | Check which change is meant |
| Work to build is asked for and the team has none planned | `pt.not-found.planned-work-not-found` (existing) | Nothing is built as planned work | Have a plan drafted and approved |
| Work is to be built from a plan that has not been approved (precondition 1) | `pt.not-ready.work-plan-not-approved` (existing) | Nothing in the draft is built (guarantee 2) | Wait for the members' approval of the plan |
| The planned work needs behaviour the approved catalog and contracts do not describe (precondition 2) | `pt.not-ready.behaviour-not-in-approved-catalog` | The behaviour is not built (guarantee 3) | Take it to catalog change (Catalog change control) |
| A change is to be built as a mandatory change and none has been declared (precondition 4) | `mgmt.not-ready.mandatory-change-not-declared` (existing) | Nothing is built as a mandatory change | It can still be built as ordinary planned work |
| The Technical Team is asked to make the change in the product | `tech.not-permitted.mandatory-change-run-by-technical-team` (existing) | Nothing is made in the product by the Technical Team (guarantee 4) | The team builds it; for cover, the Management Team arranges it |
| The capability is asked to deploy a change itself | `pt.not-permitted.deployment-sits-in-devops` (existing) | Nothing is deployed here (guarantee 5) | Pass the release to Release deployment in DevOps |
| A choice departs from an approved standard and no exception has been granted | `pt.declined.choice-departs-from-approved-standard` (existing) | It is not built (guarantee 6) | Choose within the standard, or ask Standards for an exception |
| A choice must be checked against an approved standard and none is written | `pt.undecided.approved-standards-not-written` (existing) | Nothing is assumed about the standard | Stop and raise the open question with Standards |
| A change is to go to DevOps and its automated tests have not passed (precondition 5) | `pt.declined.change-failed-automated-tests` (existing) | It is not passed to DevOps (guarantee 5) | Correct the change, or fix a broken test as its own change |
| A design held for a known accessibility barrier is to be built (precondition 6) | `pt.not-ready.design-held-for-accessibility-barrier` | It is not built | Remove the barrier, or record an exception by team consensus where no legal accessibility obligation applies |
| The method or the tooling is to reach Product engineering and no row carries it | `mgmt.undecided.mandatory-change-method-and-tooling-route` (existing) | Nothing is taken over an assumed link | Stop and raise the open question (open question 2) |
| How far the change has come is to go back to Project management and no row carries it | `pt.undecided.progress-from-product-engineering-not-agreed` | The change's state stays recorded here; nothing is reported on an unrecorded link | Stop and raise the open question (open question 3) |
| The team will miss, or has missed, the fixed date | `mgmt.undecided.missed-fixed-date-handling` (existing) | Work goes on; nothing else is assumed | Raise it through Mandatory change planning (open question 4) |

## Rules enforced

- `mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management`: precondition 4, guarantees 4 and 7 (points 1 to 3).
- Product-ontology guidelines, rule 3 (*Established*): precondition 2 and guarantee 3. No catalog entry restates it.
- Product Team domain map, Decisions from review (exceptions to an approved standard): guarantee 6.
- Precondition 3 and guarantee 1 rest on the graph's candidate mode, not on a catalog rule.

## Related capabilities

Edges within `tech:journey/mandatory-change-method-supply` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/feature-implementation` | requires | `pt:capability/mandatory-change-planning` | Precondition 4: a mandatory change is built only once it is the team's approved planned work (its guarantee 1); same stage 6 |
| `tech:capability/mandatory-change-tooling` | precedes | `pt:capability/feature-implementation` | Stage 4 before stage 6. Mere order: the tooling is an optional input (Product Development 3) |
| `tech:capability/cross-team-migration-method` | precedes | `pt:capability/feature-implementation` | Stage 5 (publication of the method) before stage 6. Mere order: the method is an optional input (Product Development 3) |
| `pt:capability/feature-implementation` | requires | `pt:capability/automated-testing` | Outside this journey: a change passes to DevOps only after its automated tests pass (precondition 5; decisions-steward-survey, Product Development 7) |
| `pt:capability/feature-implementation` | requires | `pt:capability/accessibility-design` | Outside this journey: a known accessibility barrier holds the design (decisions-steward-survey, Product Development 14) |
| `pt:capability/feature-implementation` | requires | `pt:capability/usability-testing` | Outside this journey: usability testing is required for any change to a user workflow, otherwise at the team's choice (decisions-steward-survey, Product Development 14) |

Not reported: an edge with `tech:capability/technology-transfer-support` or `tech:capability/adoption-support` (stage 7, support to teams applying the method). The row "Product engineering | technology transfer support | Two-way" exists, but no source says what passes on it for a mandatory change.

## Links

- Capability entry: [`../capabilities/feature-implementation.md`](../capabilities/feature-implementation.md)
- Specification: [`../specifications/feature-implementation.feature`](../specifications/feature-implementation.feature)
- Rules: [`mandatory-cross-team-change-declared-in-shared-services-management`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md); guidelines rule 3 (`guidelines/product-ontology/README.md`)
- Decisions: Product Team domain map, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?"; Management domain map, "Who runs a change that every Product Team must make by a fixed date?"; Technical domain map, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?".
- Cross-domain contracts it relies on: [`project-management-to-product-engineering-planned-work`](project-management-to-product-engineering-planned-work.md); [`standards-to-product-engineering-approved-standards`](../../../management/knowledge-catalog/contracts/standards-to-product-engineering-approved-standards.md). None yet for "contracts, MCP catalog" (Product Ontology domain's to write) or "technology transfer support" (Technical Team's).

## Open questions

Question 1 was for the steward; the rest are parked.

1. Settled on 7 December 2026 (Product Development 3): the Technical Team's method and tooling are optional inputs; the team must make the change by the fixed date, and only Management-approved standards bind. Needs agreement from `tech-delivery-practices-tooling` and `tech-architecture-standards`.
2. How the method and the tooling reach Product engineering: no row carries the method into a Product Team; the tooling row lands in DevOps.
3. How far a change has come reaches Project management by no recorded link (the planned-work row runs one way; its contract, open question 1).
4. What follows when the team will miss the fixed date.
5. Who approves a built change beyond the accountable role, and whether a higher-risk change needs the team's agreement.
6. Discoveries made while building leave for Local innovation (row "discoveries"); no contract or scenario covers them here.
7. No context-map row carries planned work that needs uncatalogued behaviour from Product engineering back to Catalog stewardship & change control.
