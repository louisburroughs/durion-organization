---
id: tech:catalog/contract/shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry
status: accepted
steward: tech:role/semantic-registry-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/shared-semantic-model-registry
  to: pt:subdomain/catalog-stewardship-change-control
  carries: "The product's proposed prefix, checked against the registry by the team, and the new prefix entry the team records there; the registry approves nothing"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/shared-semantic-model-registry, pt:subdomain/catalog-stewardship-change-control, tech:capability/semantic-model-registration, pt:capability/ontology-bundle-setup]
sources:
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - tech:catalog/capability/semantic-model-registration
  - tech:catalog/contract/semantic-model-registration
  - pt:catalog/contract/ontology-bundle-setup
  - ontologies/product-team/domain-models/decisions-steward-survey.md (pt4-064)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-059)
---

# Shared semantic model registry to Catalog stewardship & change control, prefix entry: cross-domain contract

Promises every Product Team that it can check its proposed ontology prefix against the prefixes listed in the shared model registry, and record its new prefix there once its ontology setup has recorded it; and promises that the registry approves, declines or checks nothing about a prefix. A product's graph-id prefix must be unique across Durion's products; keeping it unique is the team's own check (pt3-045).

## Context-map link realized

- Technical Team context map, Product Teams: "Shared semantic model registry | The product's proposed prefix, checked against the registry by the team, and the new prefix entry the team records there; the registry approves nothing (fourth open register, pt4-064) | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Catalog stewardship & change control | (same wording) | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word the row identically and agree that it runs both ways. The `from`/`to` in the front matter follow the template's form; the link is two-way.

## Owner

Shared semantic model registry (Technical Team, Knowledge Engineering) owns this contract, because what is exposed is the registry's record and the check against it. The Product Team keeps the meaning of its prefix (fifth open register, tech5-059 A, 11 December 2026, draft). A subdomain says where the responsibility lives; the accountable role is a separate question.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The listed prefixes | The prefixes recorded in the registry, each with the team that recorded it, for the team's own check | no | Whenever a team checks (`tech:operation/semantic-model-registration/read-registry-entry`) |
| The prefix entry | That the team's new prefix is listed, with the team that recorded it | no | Once recorded (`tech:operation/semantic-model-registration/record-prefix-entry`; `tech:catalog/contract/semantic-model-registration`, guarantee 9) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The new prefix entry | The prefix the team's ontology setup recorded, with the team that records it | no | Once setup records the prefix (`pt:catalog/contract/ontology-bundle-setup`, output "The new prefix entry", guarantee 10) |

## Permitted interactions

Kind of interface: an **open host service** ("Knowledge Engineering → Product Teams | Open host service", Technical context map, section 2). It is never an approval gate (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Shared semantic model registry | List the prefixes; record a prefix entry as the team gives it | Approve, decline or check a prefix; change a team's prefix or its meaning; change a team's ontology |
| Catalog stewardship & change control (a Product Team) | Check its proposed prefix against the listed prefixes; record its new prefix entry | *Proposed:* Change or remove another team's prefix entry |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Prefix (of a product ontology) | none | The graph-id prefix of a product's ontology (`pt:catalog/contract/ontology-bundle-setup`); not in a glossary yet |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The registry is asked through this link to approve, decline or check a prefix | `tech.declined.outside-semantic-model-registration` | Makes its own check against the listed prefixes |
| The proposed prefix is already listed (the team's own check) | `pt.declined.ontology-prefix-already-listed` | The Product Team puts another prefix to the team for its consensus decision |

## Links

- Capability contracts on each side: [`semantic-model-registration.md`](semantic-model-registration.md); Product Team: `pt:catalog/contract/ontology-bundle-setup`.
- Specification: [`../specifications/semantic-model-registration.feature`](../specifications/semantic-model-registration.feature), scenario "A prefix entry is listed and nothing about it is approved".

## Open questions

1. Whether a prefix entry can be changed or removed later (for example when a product is retired) is not recorded; `pt.not-permitted.ontology-prefix-change` covers the Product Team's side only.
2. "Prefix" has no glossary entry in either team.
