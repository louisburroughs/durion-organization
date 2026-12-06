---
id: pt:domain-model/review/rule-correctness-review
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Reviewing that approved rules are right in practice

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/rule-correctness-review` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-knowledge-engineering-1` | Which Technical Team method applies at stage 2 of pt:journey/catalog-error-correction: the rule correctness review method (as the domain-map decision says), the ontology rule correction method (as the journey has it), or both? | The journey's stage 2 capabilities and the receiving side of the method row (pt:journey/catalog-error-correction stages); already raised in ontologies/product-team/domain-models/reviews/catalog-error-correction.md |
| `tech-knowledge-engineering-1` | What selects a rule for a due review (risk, age, use), and does the method say so or the team decide? | Stage 1 of pt:journey/rule-correctness-review (its gap) and whether the method's specification gains a selection scenario |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-knowledge-engineering-1` | pt:subdomain/catalog-stewardship-change-control | tech:subdomain/ontology-quality-validation-tooling | A case of a rule found wrong that the method did not catch, shared by the team's choice (tech:journey/wrong-rule-lesson-feedback, stage 2); both rows between these subdomains run one way, Out to the team |
| `tech-knowledge-engineering-1` | tech:subdomain/ontology-quality-validation-tooling | tech:subdomain/domain-agent-methods | Keeping the review method consistent with how domain agents propose rules for stewards (graph contributing edge of tech:role/agent-methods-engineer); no context-map row between these subdomains carries it |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-knowledge-engineering-1` | Whether any law requires a business to check that rules its product applies are right in practice | US federal and state (states not listed); Canada federal and provincial | Regulator guidance or statute on automated decision rules and accuracy; none in the RAG |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-knowledge-engineering-1` | pt:journey/catalog-error-correction stage 2 pairs the Product Team's rule correctness review with tech:capability/ontology-rule-correction-method (Ontology engineering methods), while the Technical and Product Team domain maps' Decisions from review say the method for checking that a rule is right comes from Ontology quality & validation tooling (tech:capability/rule-correctness-review-method). Reported, not resolved; needs agreement from pt-product-ontology. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-knowledge-engineering-1` | Where a review outcome, especially a confirmation, is recorded (Catalog version history records only approved meaning) | ontologies/product-team/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | How a team learns that the rule correctness review method changed; no capability covers notice of any Knowledge Engineering method change | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | The method's content is a Proposed outline drawn from the Product Team's contract and the journey; it is not agreed | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Who holds the Ontology quality toolsmith role | ontologies/management/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Use of the capability in tech:journey/wrong-rule-lesson-feedback (stages 1 and 3) was read for stage names only; no operation covers it | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
