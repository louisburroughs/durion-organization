---
id: tech:domain-model/review/innovation-intake-and-experiment
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Investigating an innovation a Product Team discovered

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/innovation-intake-and-experiment` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-evolution-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-evolution-1` | Does a local innovation trial run on the live product (graph mode reason) or in a non-production sandbox (SRE's contributing role; stage 3 of pt:journey/local-innovation-sharing), and may it use customer data? | The outcome of pt:catalog/specification/local-innovation-trials (no scenario states where a trial runs) and whether Sandbox environment provisioning belongs in the trial stage. |
| `pt-product-evolution-1` | Must an innovation be trialled locally before it is shared? The Technical journey's trigger says 'discovered and trialled locally'; the Product Team journey puts trial before sharing; no rule makes it a condition. | Stage 1 of tech:journey/innovation-intake-and-experiment (trials would become a required step, a requires edge rather than precedes) and the outcome of the sharing specification. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-evolution-1` | pt:subdomain/sre | pt:subdomain/local-innovation | A non-production sandbox for a local innovation trial (graph contributing role of the Site reliability engineer; journey stage 3 of pt:journey/local-innovation-sharing). The row SRE to Product engineering carries sandboxes, not SRE to Local innovation. |
| `pt-product-evolution-1` | pt:subdomain/profit-participation-allocation | pt:subdomain/local-innovation | Committed R&D fund for trials (graph contributing role of the Profit participation steward). The R&D fund row runs to Product roadmap & improvement only. |
| `pt-product-evolution-1` | pt:subdomain/local-innovation | bss:subdomain/intellectual-property-support | Notice of a captured innovation that may be Durion IP (bss:journey/ip-recording stage 1, gap: no capability obliges teams to notify Legal; route not decided). |
| `pt-product-evolution-1` | pt:subdomain/domain-modeling-context-mapping | pt:subdomain/local-innovation | A model the team originated, identified as reusable (pt:journey/shared-model-contribution stage 1 uses Innovation capture). |
| `pt-product-evolution-1` | pt:subdomain/sre | pt:subdomain/local-innovation | Discoveries made while running the product (journey trigger: 'building or running'); only Product engineering has a 'discoveries' row. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-evolution-1` | What law bears on using customer data, or personal data of customers' people, in a trial of an innovation (live product or non-production sandbox). | US federal and the states involved (not listed); Canada federal and provincial differ; beyond US and Canada would change it again | Regulator guidance on privacy and data use in testing; Business Support's security and privacy policies |
| `pt-product-evolution-1` | Whether recording a member's discovery creates any right or duty regarding employee inventions before Durion records or assigns IP. | US federal and the states involved (state employee-invention statutes; not listed); Canada federal and provincial differ | Statutes and regulator or bar guidance on employee inventions and IP ownership |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-product-evolution-1` | Inside the Product Team graph: pt:capability/local-innovation-trials mode reason says a trial runs 'on the live product', while the Site reliability engineer's edge to it says 'non-production sandbox' and the domain map says SRE's sandboxes are where changes are tried first. Not resolved. |
| `pt-product-evolution-1` | Product Team graph edge from pt:role/profit-participation-steward to pt:capability/local-innovation-trials ('committed R&D fund for trials') assumes trials are R&D-funded, while the journey gap on stage 2 of pt:journey/local-innovation-sharing says the funding source is not decided and the context map sends the R&D fund to Product roadmap & improvement only. Not resolved. |
| `pt-product-evolution-1` | Technical journey trigger ('discovered and trialled locally') reads a local trial as done before sharing; Product Team sources make no trial a condition (pt:catalog/capability/innovation-sharing, open question 2). Files: ontologies/technical/domain-models/journey-map.md and ontologies/product-team/knowledge-catalog/capabilities/innovation-sharing.md. Would change stage 1 of tech:journey/innovation-intake-and-experiment. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-evolution-1` | What follows when the Innovation liaison's review afterwards finds a captured record wrong (correct, withdraw or keep). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether a captured innovation record or a trial result may name the discovering member or hold customer information (Proposed: no). Review by Data Management & Security. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether the Innovation liaison alone or the team by consensus reviews captures and chooses what is tried; what 'small scale' bounds. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Trial funding source (R&D share or operating budget): already an open question in pt:catalog/capability/r-d-fund-allocation (open question 3) and the gap on stage 2 of pt:journey/local-innovation-sharing. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What happens to an innovation whose trial shows no value. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | No cross-domain contract carries the row 'Product engineering / Local innovation / discoveries'; Product engineering owns what is exposed, so it is pt-product-development's to write. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What AI may read of the team's work to notice innovations, and whether that reads anything about a member. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Retention period for innovation and trial records (the retention schedule reaches them; no period set). | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-evolution-1` | Who holds the Innovation liaison role (role question). | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
