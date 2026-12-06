---
id: pt:domain-model/review/external-change-into-roadmap
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Taking an imposed change into the roadmap

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/external-change-into-roadmap` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-ontology-1`, `tech-architecture-standards-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-ontology-1` | Does Change impact tracing, whose graph description is 'what a change of meaning affects', assess an imposed change (a mandatory cross-team change, a retired standard, an ending AI model) that changes no meaning in the catalog? Guide 3 limits knowledge-first change control to changes in business meaning. If not, which capability assesses the effect on the product at stage 2 of pt:journey/external-change-into-roadmap (for example one in Product engineering, where the notice and approved standards arrive)? | The journey's stage 2 capabilities, and the stage's roles: the journey names the Product engineer, Site reliability engineer and Roadmap steward, none of whom has an edge to this capability, while the Catalog steward who owns it is not named. |
| `pt-product-ontology-1` | May a change of meaning be traced before it is approved, to inform the approval, or only after the catalog is updated (guide 3 order)? | The specification's outcome: a scenario would state either that a proposed change is traced or that it is not, and precondition 1 would change. |
| `tech-architecture-standards-1` | In pt:journey/external-change-into-roadmap, stage 4 ('Request for an exception, where needed'): when the imposed change is a mandatory cross-team change or an ending AI model rather than an approved standard, is an exception (or a later date) asked of Standards at all, and does the Technical Team advise on it? An exception to a retirement is described nowhere. | The journey's stages (whether stage 4 applies to two of the three triggers, or another capability is needed) and the advice specification's outcome. |
| `tech-architecture-standards-1` | Is the Technical Team's exception advice given to a team before it asks Standards (pt:journey/standards-exception, stage 2, before team agreement and submission), or only to Standards on a request already made (graph description; domain-map decision)? | The stages of pt:journey/standards-exception and the advice specification's outcome (who receives the advice). |
| `tech-architecture-standards-1` | Does the Technical Team advise Standards on a reported shortfall against an approved standard (Management graph, mgmt:journey/standard-non-conformance stage 2; Management contract guarantee 4), although the capability's description and the context-map row name advice on requests only? | The advice specification's outcome (a shortfall scenario) and the stages of mgmt:journey/standard-non-conformance. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-ontology-1` | pt:subdomain/project-management | pt:subdomain/catalog-stewardship-change-control | A declared mandatory cross-team change, received from Shared services management, to be assessed for its effect on the product (pt:journey/external-change-into-roadmap, stages 1 to 2). |
| `pt-product-ontology-1` | pt:subdomain/product-engineering | pt:subdomain/catalog-stewardship-change-control | A model-change notice or a retired approved standard, received from the Technical Team or Standards, to be assessed for its effect (stages 1 to 2). |
| `pt-product-ontology-1` | pt:subdomain/catalog-stewardship-change-control | pt:subdomain/product-roadmap-improvement | The impact report, as an input to the re-prioritization of the roadmap (stages 2 to 3). |
| `pt-product-ontology-1` | pt:subdomain/catalog-stewardship-change-control | pt:subdomain/product-engineering | The impact report's findings on code (graph description: 'across contracts, code, help content and positioning'). The domain-level coupling is a partnership; no subdomain row carries it. |
| `pt-product-ontology-1` | pt:subdomain/product-engineering | pt:subdomain/catalog-stewardship-change-control | Text references in code read for tracing. Also help content (Customer onboarding & education) and positioning (Marketing): the rows to those subdomains run outward only and carry the published language. |
| `tech-architecture-standards-1` | pt:subdomain/product-engineering | tech:subdomain/technical-standards | What the requesting team says about its requested exception ('talk with the team' in the graph mode reason); and, in pt:journey/standards-exception stage 2, advice to the team before it asks Standards |
| `tech-architecture-standards-1` | mgmt:subdomain/standards | tech:subdomain/technical-standards | The team's request for an exception, passed on for advice; the Technical-to-Standards row is one-way, into the Management Team |
| `tech-architecture-standards-1` | tech:subdomain/technical-standards | mgmt:subdomain/standards | Advice on a shortfall against an approved standard (mgmt:journey/standard-non-conformance stage 2); the row names advice on requests only |
| `tech-architecture-standards-1` | tech:subdomain/technical-standards | bss:subdomain/security-policy-risk | Advice used in bss:journey/policy-non-conformance stage 3; no row between Technical standards and Business Support for it |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-architecture-standards-1` | pt:journey/standards-exception (Product Team graph) stages the Technical Team's advice before the team asks Standards, with the Product engineer; the Technical graph description and both domain maps' decision make it advice to Standards on a request already made. Not resolved. |
| `tech-architecture-standards-1` | The Management graph (mgmt:journey/standard-non-conformance stage 2) and mgmt:catalog/contract/standards-exception-and-non-conformance-handling guarantee 4 use this capability for advice on shortfalls; the Technical graph description and both context maps name advice on requests only. Not resolved. |
| `tech-architecture-standards-1` | bss:journey/policy-non-conformance stage 3 uses this capability for a breach of a Business Support security or privacy policy; no context-map row and no description covers it. Not resolved; needs agreement from bss-data-management-security. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-ontology-1` | What follows when the review afterwards finds a missed link or a wrong impact report (a new report; who is told). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | What the impact report says of a part that cannot be read, and whether a partial report is issued. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether the rows 'accurate positioning' (to Marketing) and 'approved knowledge' (to Customer onboarding & education) also carry an impact report, or a new row is needed. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Who holds the Catalog steward role; whether the Product engineer, Site reliability engineer or Roadmap steward contribute to tracing. | ontologies/management/domain-models/domain-map.md |
| `pt-product-ontology-1` | The other eleven journeys that use Change impact tracing were not examined. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Which part of tracing is the deterministic secondary mode; no operation of its own was designed. | ontologies/product-team/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether the requesting team also receives the advice, or only Standards' decision. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | What the advice holds and by when; Standards waits for it without limit. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | How advice is kept for later revision of a standard; no register of granted exceptions (tech:journey/standards-exception-advice stage 4 gap). | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether the Technical Team advises on the technical effect when the standard embeds a security policy or a legal obligation, beside Business Support's security view. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Requests for exceptions from the Business Support Team or the Technical Team itself; for the latter, the Technical Team would advise on its own request. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Whether the Reference architect's assessment is needed for every request. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | The retirement side of the cross-domain contract (what a proposal holds, successor, how a team's ask reaches Technical standards) waits for tech:capability/standards-proposal-drafting. | ontologies/technical/domain-models/domain-map.md |
| `tech-architecture-standards-1` | No edge from Standards' receipt of the request to the advice: receipt and decision are one Management capability, so the edge would loop with the requires edge reported. | ontologies/management/domain-models/domain-map.md |
| `tech-architecture-standards-1` | Event alignment: the Management capability names no event for receiving tech:event/standards-exception-advice/exception-advice-given. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
