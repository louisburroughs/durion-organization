---
id: tech:catalog/contract/technical-service-offering
status: accepted
steward: tech:role/innovation-disseminator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/technical-service-offering
graph_nodes: [tech:capability/technical-service-offering]
sources:
  - tech:catalog/capability/technical-service-offering
  - tech:catalog/specification/technical-service-offering
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - mgmt:catalog/contract/service-standards-alignment
  - mgmt:catalog/contract/service-agreement-management
  - bss:catalog/contract/service-catalog-publication
  - mgmt:catalog/contract/shared-services-management-to-packaging-dissemination-service-agreements
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-081)
---

# Technical service offering: capability contract

Promises Business Support's Service catalog & service levels and the Management Team's Shared services management that a description of a Technical Team service reaches them only once the Innovation disseminator has approved it, that it describes only what the Technical Team actually offers, and that it never offers to run anything in production. Written for `mgmt:journey/service-agreement-lifecycle`, stage 2. The terms "drafted offering description" and "technical service offering description" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The reason to describe | That a Technical Team service is newly offered, its agreement falls due for renewal, the approved service standards changed, or the service changed (journey trigger) | Shared services management (row "service agreements: research, tools, methods"), or the Technical Team itself when its offering changes | no | always |
| The research services on offer | What research the Technical Team offers | Technology researcher; Technology research & experiments | no | when the service includes research |
| The methods on offer | The portability and migration methods the Technical Team offers | Portability method steward; Technology portability & migration methods | no | when the service includes those methods |
| The sandbox scope | The tools-development sandbox scope, without production service | Sandbox steward; Tools-development sandboxes | no | when the service includes sandboxes |
| What has been packaged | Packaged innovations the team offers for adoption | Packaging & dissemination (same subdomain) | no | when the service includes them. Open: what a description holds (open question 1) |
| The approval | Approved or declined, as fit to pass on | Innovation disseminator (`tech:role/innovation-disseminator`) | no | before anything passes on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted offering description | The description as drafted, awaiting approval; passed to nobody | Innovation disseminator | no |
| The technical service offering description | The approved description of a Technical Team service | Service catalog & service levels (row "service catalog"); Shared services management (row "service agreements: research, tools, methods") | no |
| That the description was declined | That the drafted description is not passed on | Innovation disseminator; whoever drafted it | no |

## Preconditions

1. A reason to describe a Technical Team service is stated: one of the journey's triggers (entry, Starts when; first scenario).
2. Each item described is one the Technical Team actually offers (outcome of `tech:journey/technical-service-offering-cycle`; scenario "Only what the Technical Team actually offers is described").
3. For approving or declining: an offering description has been drafted (graph mode reason; first and second scenarios).
4. The Innovation disseminator has approved the description, before it passes on (graph mode reason; first and second scenarios).

## Guarantees

1. An approved description passes to Service catalog & service levels and to Shared services management, for the check against service standards and the agreement of terms ("An approved description passes to the service catalog and the service agreement"; both context-map rows).
2. *Proposed.* A drafted description that the Innovation disseminator has not approved, or has declined, reaches neither the catalog nor the agreement, and both stay as they were ("A drafted description is not passed on until the Innovation disseminator approves it").
3. No service described has the Technical Team run a tool, a component or a service in production or in a product, and the sandbox scope described is tools development only ("No service is offered that would have the Technical Team run something in production"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, points 1 and 2; Management context map, Technical Team row).
4. Nothing is described as on offer that the Technical Team does not offer ("Only what the Technical Team actually offers is described").
5. The capability publishes no catalog listing, sets no service level and agrees no service agreement, and a described service obliges no team to use it ("Describing the offering publishes nothing and agrees nothing"; Technical domain map, purpose).

Not promised, because nothing recorded supports it: what a description holds (open question 1); proposed service levels for a Technical Team service (open question 2); a listing in the service catalog, which Service catalog & service levels publishes; what follows a decline (open question 4).

## Error behaviour

`tech.declined.components-are-provided-not-run` exists; the other codes are new and are reported in the run notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A description is drafted with no reason stated (no trigger of the journey) | `tech.not-ready.no-offering-change-stated` | Nothing is drafted | State the trigger: a new service, a renewal, a standards change or a service change |
| An item the Technical Team does not offer is put forward for the description | `tech.declined.item-not-on-offer` | It is not described (guarantee 4) | Remove it, or have the item packaged or the method offered first |
| The description would have the Technical Team run something in production or in a product | `tech.declined.production-service-not-offered` | That service is not part of the offering (guarantee 3) | Describe the practice or tooling the Product Team runs itself |
| The description is asked to put a tool or component into a product, or to make a team use it | `tech.declined.components-are-provided-not-run` | Nothing is run and nothing is required of any team (guarantee 5) | The Product Team adopts by its own choice; a requirement on every team comes only from a standard approved in Standards |
| A description is to be approved or declined and none has been drafted | `tech.not-ready.offering-description-not-drafted` | Nothing is approved or passed on | Have the description drafted first |
| *Proposed.* A description is to pass on before the Innovation disseminator has approved it | `tech.not-ready.offering-description-not-approved` | Nothing passes on (guarantee 2) | Put the drafted description to the Innovation disseminator |
| The Innovation disseminator declines the drafted description | `tech.declined.offering-description-declined` | Nothing passes on; catalog and agreement unchanged (guarantee 2). Open: what follows (open question 4) | *Proposed:* Redraft and propose again |
| This capability is asked to publish a listing, set a service level or agree the agreement | `tech.declined.listing-and-agreement-sit-elsewhere` | Nothing is published, set or agreed here (guarantee 5) | Ask Service catalog & service levels, or Shared services management |
| *Proposed.* An approved description is asked for and none exists for the service | `tech.not-found.offering-description-not-found` | Nothing is returned; no draft is returned in its place | Check which service is meant, or have it described |
| *Proposed.* What a description must hold is needed, to draft or approve one | `tech.undecided.offering-description-contents-not-defined` | No description is judged against an invented criterion | Stop and raise the open question (open question 1) |
| *Proposed.* Proposed service levels for a Technical Team service are asked for | `tech.undecided.technical-service-levels-not-placed` | No service level is proposed here on an assumption | Stop and raise the open question (open question 2) |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (points 1 and 2): guarantee 3, `tech.declined.production-service-not-offered`.
- Technical domain map, purpose, "Demonstrate, don't police" (no catalog entry): guarantee 5, `tech.declined.components-are-provided-not-run`.
- *Proposed.* The capability's candidate mode (graph: "a role holder approves each because agreements commit the team"): preconditions 3 and 4, guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `mgmt:journey/service-agreement-lifecycle` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Technical service offering | precedes | Service standards alignment (`mgmt:capability/service-standards-alignment`) | Stage 2 then stage 3. Not `requires`: that contract's inputs are the agreement and Business Support's described service, and whether it needs the described service is open (its open questions 3 and 5) |
| Technical service offering | precedes | Service agreement management (`mgmt:capability/service-agreement-management`) | Stage 2 then stage 4. Not `requires`: that contract covers Business Support's services only (its entry, open question 8) |
| Technical service offering | precedes | Service catalog publication (`bss:capability/service-catalog-publication`) | Stage 2 then stage 5, publication of the agreed service. Order only; publishing the listing sits in Service catalog & service levels |

## Links

- Capability entry: [`../capabilities/technical-service-offering.md`](../capabilities/technical-service-offering.md)
- Specification: [`../specifications/technical-service-offering.feature`](../specifications/technical-service-offering.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); scope decision "Production operations".
- Cross-domain contracts it relies on: none exists for the row "service catalog" (open question 5). For the row "service agreements: research, tools, methods", the Management Team's cross-domain contract [`shared-services-management-to-packaging-dissemination-service-agreements`](../../../management/knowledge-catalog/contracts/shared-services-management-to-packaging-dissemination-service-agreements.md) names this capability as the Technical side (open register, tech-081 and mgmt-076).

## Open questions

1. What a description holds (entry, open question 1): preconditions 3 and 4 cannot be checked against a stated criterion.
2. Settled (Shared Operations 10): the Technical Team drafts the service levels of its own services; where in the team is open (entry, open question 2).
3. Settled (Shared Operations 10): the service catalog lists Technical Team services.
4. What follows a decline when a renewal is falling due (entry, open question 4).
5. The row "service agreements: research, tools, methods" is settled in its party (open register, tech-081 and mgmt-076, Board choice): the Technical party is `tech:subdomain/packaging-dissemination` through this capability, as the single contact point, and the agreement names the subdomain that provides each service; Business Support's side of the other row stays `bss:subdomain/service-catalog-service-levels`. Its cross-domain contract is `mgmt:catalog/contract/shared-services-management-to-packaging-dissemination-service-agreements`. The row "service catalog" has no cross-domain contract (entry, open question 5). Until they exist, this contract emits no event.
