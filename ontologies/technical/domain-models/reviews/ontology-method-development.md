---
id: tech:domain-model/review/ontology-method-development
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Developing an ontology engineering method

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/ontology-method-development` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-ai-agent-engineering-1`, `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | How does a revised ontology engineering method reach Domain agent methods in stage 4 of tech:journey/ontology-method-development: a defined hand-off step (and capability) on the row 'knowledge-engineering method', or alignment left to stage 4's capabilities as they stand? Needs agreement from tech-knowledge-engineering. | the journey's stages (stage 4 gap; whether a hand-off capability is added) and the specification's outcome (precondition 4 and the undecided hand-off error) |
| `tech-knowledge-engineering-1` | May a Product Team's quality results and experience with the methods reach the Technical Team's practice assessment, on what route and with whose consent? | The specification's outcome (whether an assessment can rest on any product's own results) and stage 1 of tech:journey/ontology-practice-assessment; today no team's results are used |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | pt (any Product Team) | tech:subdomain/domain-agent-methods | A Product Team's need for a new or revised domain agent method (trigger of tech:journey/domain-agent-method-release); no context-map row carries it into Domain agent methods. |
| `tech-knowledge-engineering-1` | pt:subdomain/domain-modeling-context-mapping | tech:subdomain/ontology-engineering-methods | A Product Team's reports on how the methods work on its own product (graph relation of tech:capability/ontology-practice-assessment); the only row runs out to the team |
| `tech-knowledge-engineering-1` | pt:subdomain/catalog-stewardship-change-control | tech:subdomain/ontology-engineering-methods | A Product Team's coverage, freshness and consistency results, for practice assessment (gap, tech:journey/ontology-practice-assessment stage 1: sharing would be by consent, not a gate) |
| `tech-knowledge-engineering-1` | tech:subdomain/packaging-dissemination | tech:subdomain/ontology-engineering-methods | Stated tooling needs as input to practice assessment and method gap identification (tech:journey/ontology-method-development stage 1; tech:journey/ontology-practice-assessment stage 2) |
| `tech-knowledge-engineering-1` | tech:subdomain/ontology-engineering-methods | tech:subdomain/project-management | Method, tooling or guideline changes found by the assessment, to be put on the team's plan (tech:journey/ontology-practice-assessment stage 4) |
| `tech-knowledge-engineering-1` | tech:subdomain/ontology-engineering-methods | tech:subdomain/technology-research-experiments | Method gaps from the assessment as research agenda input (tech:journey/ontology-practice-assessment stage 4) and as candidate practices to experiment with (tech:journey/ontology-method-development stage 2) |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | Whether the Ontology methodologist also approves a version of the research method, or the Agent methods engineer alone. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | How a version of the research method is tested for keeping findings cited and apart from policy (same kind of gap as tech:journey/domain-agent-method-release, stage 5). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The graph mode reason says AI tests the method 'on real domains'; whether that means Technical Team sandboxes or a Product Team's domain, and on what consent. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether the research method covers evidence from practitioners (and so the practitioner research safeguards), or that stays wholly with Agent-conducted practitioner interviews. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether evidence gathered under an earlier version of the research method is re-checked when the method is revised. | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The cross-domain contract domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods lists the research method as Open in its Exposed table; it can now point to tech:catalog/contract/agent-led-domain-research (not edited by this run). | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | No cross-domain contract exists for the row 'Ontology engineering methods / Domain agent methods / knowledge-engineering method'; Knowledge Engineering owns the exposed side. | ontologies/technical/domain-models/context-map.md |
| `tech-ai-agent-engineering-1` | Who holds the Agent methods engineer role. | ontologies/management/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | When an assessment runs: the review point in the Technical Team's work plan has no interval or occasion. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether the root-cause analysis of a rule found wrong (tech:journey/wrong-rule-lesson-feedback stage 2 gap) is part of Ontology practice assessment or needs its own capability. | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether method lessons from coaching reach the assessment as an input, and what they may hold of a team's ontology (existing code tech.undecided.coaching-lessons-content-not-agreed). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | No capability covers retiring a superseded ontology method, which an assessment may find (tech:journey/ontology-method-development stage 8 gap). | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Who holds the Ontology methodologist role. | ontologies/management/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The graph's Product Team relation for this capability is Domain modeling & context mapping, while the quality results that would feed it are run in Catalog stewardship & change control; which Product Team subdomain the route would start from is not decided. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
