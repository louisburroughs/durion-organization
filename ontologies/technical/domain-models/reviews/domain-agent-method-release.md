---
id: tech:domain-model/review/domain-agent-method-release
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Releasing a domain agent method

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/domain-agent-method-release` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-ai-agent-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-ai-agent-engineering-1` | What counts as an ambiguous or conflicting term or rule that the method must catch (the graph names the Ontology methodologist's criteria, but none are written)? Options: (a) the Ontology methodologist writes criteria in Ontology engineering methods before the method is drafted; (b) the method itself states them, approved by the Agent methods engineer; (c) leave it to each Product Team. Recommended: (a), since the graph puts the criteria there. | a specification's outcome (which findings the first scenario covers) and the first precondition of the contract |
| `tech-ai-agent-engineering-1` | How is a domain agent method version tested before release, for missed ambiguities as well as for labelled proposals (stage 5 gap)? Options: (a) a capability in Domain agent methods; (b) Ontology quality & validation tooling; (c) only through use. Recommended: (a). | a journey's stages (stage 5 of tech:journey/domain-agent-method-release gains a capability) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-ai-agent-engineering-1` | Product Team (need for a new or revised domain agent method) | tech:subdomain/domain-agent-methods | A Product Team's need for a method (journey trigger and stage 1); no context-map row carries it into Domain agent methods |
| `tech-ai-agent-engineering-1` | tech:subdomain/domain-agent-methods | tech:subdomain/packaging-dissemination | The approved method for documentation and publication (journey stage 6); no row runs from Domain agent methods to Packaging & dissemination |
| `tech-ai-agent-engineering-1` | tech:subdomain/ontology-quality-validation-tooling | tech:subdomain/domain-agent-methods | A lesson from a rule found wrong, for aligning the ambiguity-detection and rule-proposal methods (tech:journey/wrong-rule-lesson-feedback stage 4) |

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
| `tech-ai-agent-engineering-1` | Whether the Ontology methodologist also approves a version, or the Agent methods engineer alone | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Whether open questions raised under an earlier version are re-checked when the method is revised | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Route of publication through Packaging & dissemination versus the direct 'domain agent methods' row | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The existing code tech.not-ready.knowledge-engineering-method-not-available is worded for the rule-proposal method; its meaning should be widened to any domain agent method version, or a sibling code added | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | The cross-domain contract domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods marks the ambiguity-detection method as open and lists only rule-proposal-for-stewards as a source capability; it can now name this contract (not edited here: another run's file) | ontologies/technical/domain-models/domain-map.md |
| `tech-ai-agent-engineering-1` | Who holds the Agent methods engineer role | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
