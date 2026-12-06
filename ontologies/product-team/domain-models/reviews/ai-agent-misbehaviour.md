---
id: pt:domain-model/review/ai-agent-misbehaviour
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Halting and correcting the product's AI agent

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/ai-agent-misbehaviour` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-ontology-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-ontology-1` | When an approved entry is corrected, is the Catalog steward's approval enough, or must the corrected meaning also go through Meaning approval (whose approver, Catalog steward alone or the team by consensus, is undecided)? | The specification's outcome (who must approve before a correction stands) and whether Meaning approval is a stage of pt:journey/ai-agent-misbehaviour, as it is of pt:journey/catalog-error-correction stage 5 |
| `pt-product-ontology-1` | In pt:journey/ai-agent-misbehaviour, is the rule's error confirmed against evidence (as in pt:journey/catalog-error-correction stage 2, with Rule correctness review) before it is corrected, or does finding the cause at stage 4 suffice; and should Catalog version history be a stage so the notice can say since when? | The journey's stages |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-ontology-1` | pt:subdomain/sre | pt:subdomain/catalog-stewardship-change-control | That the product's AI agent acted on a wrong catalog rule, with the evidence from its action trail (pt:journey/ai-agent-misbehaviour stages 1 to 4) |
| `pt-product-ontology-1` | pt:subdomain/catalog-stewardship-change-control | pt:subdomain/sre | The correction notice, so agent oversight and incident handling know the rule is corrected (graph edge 'handling of the product incident the wrong rule caused') |
| `pt-product-ontology-1` | pt:subdomain/catalog-stewardship-change-control | pt:subdomain/product-engineering | The correction notice, for correcting product behaviour built on the wrong entry (graph role edge of pt:role/product-engineer) |
| `pt-product-ontology-1` | pt:subdomain/customer-support | pt:subdomain/catalog-stewardship-change-control | A suspected wrong entry found from a support question (pt:journey/catalog-error-correction stage 1) |
| `pt-product-ontology-1` | pt:subdomain/catalog-stewardship-change-control | tech:subdomain/ontology-quality-validation-tooling | A rule found wrong that the method did not catch (tech:journey/wrong-rule-lesson-feedback hands_from Catalog error correction); only the method flows into the Product Team on the existing row |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-ontology-1` | Whether a business must correct, or disclose to customers, a wrong rule its product or its AI agent applied (consumer protection, unfair or deceptive practices, automated decisions). | US federal and the states where customers are (not listed); Canada federal and provincial | Regulator guidance (FTC; state attorneys general; Canadian Competition Bureau and privacy commissioners) or statute |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-ontology-1` | The cross-domain contracts to Customer support, Customer onboarding & education and Marketing expose only 'That the published language has changed'; whether the correction notice (what was wrong and since when) should be added to their Exposed tables. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Which moment a version is 'in force' from, and so what 'since when' means in a correction notice (same question as Catalog version history open question 2). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether and how customers given a wrong answer are told; when a catalog error counts as product risk to report to Enterprise risk (gaps on stages 7 and 8 of pt:journey/catalog-error-correction). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Who settles at stage 4 of pt:journey/ai-agent-misbehaviour that the cause is the rule rather than the tool exposure or the model. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether the evidence that an entry is wrong (agent action trail, customer question) holds personal data; personal-data flags not reviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-ontology-1` | The Catalog steward role is a candidate; who holds it is a role question. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
